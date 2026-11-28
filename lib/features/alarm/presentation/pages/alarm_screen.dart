import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/design_tokens.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/database/database.dart';
import 'package:medication_reminder/core/notifications/alarm_audio.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/core/utils/time_formatter.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AlarmScreen extends StatefulWidget {
  const AlarmScreen({required this.eventId, super.key});

  final String eventId;

  @override
  State<AlarmScreen> createState() => _AlarmScreenState();
}

class _AlarmScreenState extends State<AlarmScreen> {
  DoseEvent? _event;
  Medication? _medication;
  bool _loading = true;
  bool _working = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_loadDose());
  }

  Future<void> _loadDose() async {
    try {
      final database = getIt<AppDatabase>();
      final row = await (database.select(
        database.doseEventsTable,
      )..where((dose) => dose.id.equals(widget.eventId))).getSingleOrNull();
      if (row == null) throw StateError('Dose event was not found');

      final medicationResult = await getIt<MedicationRepository>()
          .getMedication(row.medicationId);
      Medication? medication;
      medicationResult.fold((_) {}, (value) => medication = value);
      if (medication == null) throw StateError('Medication was not found');

      if (!mounted) return;
      setState(() {
        _event = DoseEvent(
          id: row.id,
          medicationId: row.medicationId,
          scheduledAt: row.scheduledAt,
          localWallClock: row.localWallClock,
          timezoneId: row.timezoneId,
          status: EventStatus.values.firstWhere(
            (status) => status.name == row.status,
            orElse: () => EventStatus.pending,
          ),
          notificationId: row.notificationId,
          resolvedAt: row.resolvedAt,
          resolvedBy: row.resolvedBy,
        );
        _medication = medication;
        _loading = false;
      });
      final preferences = await SharedPreferences.getInstance();
      unawaited(
        AlarmAudio.play(soundUri: preferences.getString('alarm_sound_uri')),
      );
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = AppLocalizations.of(context)!.alarmDoseUnavailable;
        });
      }
    }
  }

  Future<void> _resolveDose(EventStatus status) async {
    final event = _event;
    final medication = _medication;
    if (event == null || medication == null || _working) return;

    final langCode = Localizations.localeOf(context).languageCode;
    setState(() {
      _working = true;
      _error = null;
    });
    try {
      final now = DateTime.now();
      final result = await getIt<DoseEventRepository>().updateEventStatus(
        event.id,
        status,
        resolvedAt: now,
        resolvedBy: 'alarm_screen',
      );
      if (!result.isRight()) throw StateError('Could not update dose status');

      final notifications = getIt<NotificationService>();
      final notificationId = event.notificationId;
      if (notificationId != null) {
        await notifications.cancelNotification(notificationId);
      }

      if (status == EventStatus.snoozed && notificationId != null) {
        final scheduleResult = await getIt<MedicationRepository>()
            .getScheduleForMedication(medication.id);
        final snoozeMinutes = scheduleResult.fold(
          (_) => 10,
          (schedule) => schedule?.snoozeMinutes ?? 10,
        );
        await notifications.scheduleDoseNotification(
          id: notificationId,
          title: medicationReminderTitle(
            medication.name,
            langCode,
          ),
          body: await medicationReminderBody(
            medication.doseAmount,
            medication.doseUnit,
            langCode,
            now.add(Duration(minutes: snoozeMinutes)),
          ),
          scheduledDate: now.add(Duration(minutes: snoozeMinutes)),
          channelId: medication.isCritical
              ? 'meds_critical_v1'
              : 'meds_normal_v1',
          payload: event.id,
        );
      }

      await AlarmAudio.stop();
      if (mounted) context.go('/home');
    } catch (_) {
      if (mounted) {
        setState(() {
          _working = false;
          _error = AppLocalizations.of(context)!.alarmActionFailed;
        });
      }
    }
  }

  @override
  void dispose() {
    unawaited(AlarmAudio.stop());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? colors.surface : AppDesignTokens.surface,
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _event == null || _medication == null
            ? _buildUnavailable(l10n)
            : LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 760;
                  final medication = _medication!;
                  final instruction = medication.instructions?.trim();

                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: isWide ? 32 : 16,
                      vertical: 12,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 580),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // 1. Hero Header & Time Banner
                            _buildHeroTimeBanner(context, colors, isDark, l10n),
                            const SizedBox(height: 12),

                            // 2. Primary Medicine Card (Tactile, High-Contrast)
                            _buildPrimaryMedicineCard(
                              context,
                              colors,
                              isDark,
                              l10n,
                              medication,
                              instruction,
                            ),
                            const SizedBox(height: 14),

                            // 3. Bottom Interactive Touch Zone
                            _buildActionButtons(context, colors, isDark, l10n),

                            if (_error != null) ...[
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: colors.errorContainer,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  _error!,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: colors.onErrorContainer,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  Widget _buildHeroTimeBanner(
    BuildContext context,
    ColorScheme colors,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final time = formatWallClock12h(context, _event!.localWallClock);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainerHigh : AppDesignTokens.surfaceCream,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? colors.outlineVariant.withValues(alpha: 0.3)
              : AppDesignTokens.borderSubtle,
        ),
      ),
      child: Column(
        children: [
          // Live urgent pulsing pill badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color: AppDesignTokens.primaryContainer,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppDesignTokens.primaryContainer.withValues(alpha: 0.25),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppDesignTokens.secondaryFixed,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.alarmDueNow,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppDesignTokens.onPrimary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Prominent Time Display
          Text(
            time,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontWeight: FontWeight.w900,
              color: colors.onSurface,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            l10n.doseAlertTitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryMedicineCard(
    BuildContext context,
    ColorScheme colors,
    bool isDark,
    AppLocalizations l10n,
    Medication medication,
    String? instruction,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainer : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(
          color: isDark
              ? colors.outlineVariant.withValues(alpha: 0.3)
              : AppDesignTokens.surfaceContainer,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Visual Pill Graphic representation
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isDark
                    ? colors.surfaceContainerHighest
                    : AppDesignTokens.surfaceCream,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Container(
                    width: 96,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppDesignTokens.secondary, AppDesignTokens.tertiaryContainer],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppDesignTokens.secondary.withValues(alpha: 0.22),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Container(
                        width: 2,
                        height: 28,
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? colors.surfaceContainerHigh
                          : AppDesignTokens.onTertiaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          size: 13,
                          color: AppDesignTokens.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          medication.form.isNotEmpty
                              ? medication.form
                              : l10n.alarmPillShapeBadge,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colors.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Medicine Name
          Text(
            medication.name,
            textAlign: TextAlign.start,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 8),

          // Strength & Practical Dosage
          Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                '${medication.doseAmount} ${medication.doseUnit}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.primary,
                ),
              ),
              if (medication.strength.isNotEmpty) ...[
                Text(
                  '•',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: colors.outline,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  medication.strength,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),

          // Dietary / Consumption Rule Banner
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark
                  ? colors.surfaceContainerHighest
                  : AppDesignTokens.surfaceContainer.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.restaurant_rounded,
                    color: AppDesignTokens.primary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        instruction != null && instruction.isNotEmpty
                            ? instruction
                            : l10n.instructionMealAfter,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.waterGuidance,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Home location / Notes if present
          if (medication.notes != null &&
              medication.notes!.trim().isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark
                    ? colors.surfaceContainerHigh
                    : AppDesignTokens.surfaceCream,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: colors.tertiary,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.homeLocationGuidance,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.tertiary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          medication.notes!.trim(),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    ColorScheme colors,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Primary Giant Confirmation Action (≥ 56dp height, pill shape)
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _working ? null : () => unawaited(_onTakeDoseWithDelight()),
            borderRadius: BorderRadius.circular(AppDesignTokens.radiusPill),
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppDesignTokens.radiusPill),
                boxShadow: [
                  BoxShadow(
                    color: colors.primary.withValues(alpha: 0.35),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: colors.secondaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check_rounded,
                      color: colors.onSecondaryContainer,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.takeDoseNow,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: colors.onPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          l10n.alarmRecordAndStop,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onPrimary.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: colors.onPrimaryContainer,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppDesignTokens.space18),

        // 2. Snooze Button (≥ 56dp height, pill shape, secondary hierarchy)
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _working
                ? null
                : () => unawaited(_resolveDose(EventStatus.snoozed)),
            borderRadius: BorderRadius.circular(AppDesignTokens.radiusPill),
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: isDark ? colors.surfaceContainerHigh : AppDesignTokens.surfaceWhite,
                borderRadius: BorderRadius.circular(AppDesignTokens.radiusPill),
                border: Border.all(
                  color: isDark
                      ? colors.outlineVariant
                      : AppDesignTokens.borderSubtle,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppDesignTokens.warningAmber.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.snooze_rounded,
                      color: AppDesignTokens.warningAmber,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.snoozeMinutes,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.onSurface,
                          ),
                        ),
                        Text(
                          l10n.alarmSnoozeSub,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.update_rounded,
                    color: colors.outline,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppDesignTokens.space18),

        // 3. Skip Action Button (≥ 56dp height, pill shape, tactile secondary)
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _working
                ? null
                : () => unawaited(_resolveDose(EventStatus.skipped)),
            borderRadius: BorderRadius.circular(AppDesignTokens.radiusPill),
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: isDark
                    ? colors.surfaceContainerLow
                    : AppDesignTokens.surfaceCream,
                borderRadius: BorderRadius.circular(AppDesignTokens.radiusPill),
                border: Border.all(
                  color: colors.outlineVariant,
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.close_rounded,
                    color: colors.error,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l10n.skipDose,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.error,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _onTakeDoseWithDelight() async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

    // Show instant delightful feedback dialog
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: AppDesignTokens.heroCardRadius),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: colors.secondaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle_rounded,
                color: colors.onSecondaryContainer,
                size: 40,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.alarmDelightTakenTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.alarmDelightTakenBody,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogCtx).pop();
              },
              style: FilledButton.styleFrom(
                minimumSize: Size.fromHeight(AppDesignTokens.minTouchTargetSize),
                shape: RoundedRectangleBorder(
                  borderRadius: AppDesignTokens.pillRadius,
                ),
              ),
              child: Text(
                l10n.alarmDelightDone,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: colors.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    await _resolveDose(EventStatus.taken);
  }

  Widget _buildUnavailable(AppLocalizations l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 56),
            const SizedBox(height: 16),
            Text(
              _error ?? l10n.alarmDoseUnavailable,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => context.go('/home'),
              child: Text(l10n.today),
            ),
          ],
        ),
      ),
    );
  }
}
