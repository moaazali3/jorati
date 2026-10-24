import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/database/database.dart';
import 'package:medication_reminder/core/notifications/alarm_audio.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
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
      backgroundColor: isDark ? colors.surface : const Color(0xFFFAF8FF),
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
                      vertical: 16,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 580),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // 1. Floating Ambient Sound & Vibration Indicators
                            _buildSoundVibrateIndicators(colors, isDark, l10n),
                            const SizedBox(height: 14),

                            // 2. Hero Header & Time Banner
                            _buildHeroTimeBanner(context, colors, isDark, l10n),
                            const SizedBox(height: 16),

                            // 3. Primary Medicine Card (Tactile, High-Contrast)
                            _buildPrimaryMedicineCard(
                              context,
                              colors,
                              isDark,
                              l10n,
                              medication,
                              instruction,
                            ),
                            const SizedBox(height: 20),

                            // 4. Bottom Interactive Touch Zone (68dp+ Touch Targets)
                            _buildActionButtons(context, colors, isDark, l10n),
                            const SizedBox(height: 16),

                            // 5. Automatic Caregiver Escalation Notice
                            _buildCaregiverEscalationBanner(colors, isDark, l10n),
                            const SizedBox(height: 12),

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

  Widget _buildSoundVibrateIndicators(
    ColorScheme colors,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: isDark
                ? colors.surfaceContainerHighest
                : const Color(0xFFE2E7FF),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.volume_up_rounded,
                color: Color(0xFF005F49),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.alarmSoundActive,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF131B2E),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: isDark
                ? colors.surfaceContainerHighest
                : const Color(0xFFE2E7FF).withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.vibration_rounded,
                color: colors.onSurfaceVariant,
                size: 19,
              ),
              const SizedBox(width: 6),
              Text(
                l10n.alarmVibrateActive,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroTimeBanner(
    BuildContext context,
    ColorScheme colors,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final time = _event!.localWallClock;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainerHigh : const Color(0xFFF8FAF9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark
              ? colors.outlineVariant.withValues(alpha: 0.3)
              : const Color(0xFFE2E8F0),
        ),
      ),
      child: Column(
        children: [
          // Live urgent pulsing pill badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF0D7A5F),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0D7A5F).withValues(alpha: 0.25),
                  blurRadius: 8,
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
                    color: Color(0xFF6FFBBE),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.alarmDueNow,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Prominent Time Display
          Text(
            time,
            style: const TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.w900,
              color: Color(0xFF131B2E),
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.doseAlertTitle,
            style: TextStyle(
              fontSize: 15,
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
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainer : Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isDark
              ? colors.outlineVariant.withValues(alpha: 0.3)
              : const Color(0xFFEAEDFF),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Visual Pill Graphic representation
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              decoration: BoxDecoration(
                color: isDark
                    ? colors.surfaceContainerHighest
                    : const Color(0xFFF8FAF9),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF006C49), Color(0xFF1971A9)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF006C49).withValues(alpha: 0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Container(
                        width: 2,
                        height: 38,
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? colors.surfaceContainerHigh
                          : const Color(0xFFE2EFFF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          size: 14,
                          color: Color(0xFF005F49),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          medication.form.isNotEmpty
                              ? medication.form
                              : l10n.alarmPillShapeBadge,
                          style: TextStyle(
                            fontSize: 12,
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
          const SizedBox(height: 18),

          // Medicine Name
          Text(
            medication.name,
            textAlign: TextAlign.start,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: Color(0xFF131B2E),
              height: 1.2,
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
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF005F49),
                ),
              ),
              if (medication.strength.isNotEmpty) ...[
                const Text(
                  '•',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF6E7A74),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  medication.strength,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF131B2E),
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
                  : const Color(0xFFEAEDFF).withValues(alpha: 0.6),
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
                    color: Color(0xFF005F49),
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
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF131B2E),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.waterGuidance,
                        style: TextStyle(
                          fontSize: 13,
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
                    : const Color(0xFFF8FAF9),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    color: Color(0xFF1971A9),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.homeLocationGuidance,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF005888),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          medication.notes!.trim(),
                          style: TextStyle(
                            fontSize: 13,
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
        // 1. Primary Giant Confirmation Action (68dp min height)
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _working ? null : () => unawaited(_onTakeDoseWithDelight()),
            borderRadius: BorderRadius.circular(36),
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF005F49),
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF005F49).withValues(alpha: 0.35),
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
                    decoration: const BoxDecoration(
                      color: Color(0xFF6FFBBE),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: Color(0xFF002113),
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
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          l10n.alarmRecordAndStop,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Color(0xFFA8FFDF),
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // 2. Snooze Button (60dp min height)
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _working
                ? null
                : () => unawaited(_resolveDose(EventStatus.snoozed)),
            borderRadius: BorderRadius.circular(30),
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isDark ? colors.surfaceContainerHigh : Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isDark
                      ? colors.outlineVariant
                      : const Color(0xFFE2E8F0),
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
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.snooze_rounded,
                      color: Color(0xFFF59E0B),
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
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : const Color(0xFF131B2E),
                          ),
                        ),
                        Text(
                          l10n.alarmSnoozeSub,
                          style: TextStyle(
                            fontSize: 12,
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
        const SizedBox(height: 10),

        // 3. Skip Action Button
        TextButton(
          onPressed: _working
              ? null
              : () => unawaited(_resolveDose(EventStatus.skipped)),
          style: TextButton.styleFrom(
            minimumSize: const Size.fromHeight(44),
            foregroundColor: const Color(0xFF991B1B),
          ),
          child: Text(
            l10n.skipDose,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCaregiverEscalationBanner(
    ColorScheme colors,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark
            ? colors.surfaceContainerLow
            : const Color(0xFFF2F3FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: Color(0xFF005888),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.shield_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.alarmCaregiverEscalationTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF131B2E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.alarmCaregiverReassurance,
                  style: TextStyle(
                    fontSize: 12,
                    color: colors.onSurfaceVariant,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onTakeDoseWithDelight() async {
    final l10n = AppLocalizations.of(context)!;

    // Show instant delightful feedback dialog
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: Color(0xFF6FFBBE),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFF005F49),
                size: 40,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.alarmDelightTakenTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF131B2E),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.alarmDelightTakenBody,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF3E4944),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogCtx).pop();
              },
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF005F49),
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: Text(
                l10n.alarmDelightDone,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
