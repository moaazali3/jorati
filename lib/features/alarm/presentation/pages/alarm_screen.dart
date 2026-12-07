import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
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

  /// True when the dose was already recorded before this screen opened
  /// (e.g. taken from the notification) — then there is nothing to act on.
  bool _alreadyResolved = false;

  /// The medication's real snooze interval, used by the snooze label so
  /// it never claims a duration that is not true.
  int _snoozeMinutes = 10;

  /// Which of today's doses for this medication this one is (1-based),
  /// and how many doses there are today. Only shown when there is more
  /// than one dose today.
  int? _doseOfToday;
  int _dosesTodayTotal = 0;

  /// Remaining stock, when the medication has an inventory row.
  double? _remainingStock;
  String? _stockUnit;
  bool _lowStock = false;

  /// Human-readable scheduled date, only when the dose is not today.
  String? _scheduledDateLabel;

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
      // A fresh non-nullable local: `medication` is assigned inside a
      // closure above, so it cannot be promoted by the null check.
      final med = medication;

      final status = EventStatus.values.firstWhere(
        (status) => status.name == row.status,
        orElse: () => EventStatus.pending,
      );
      final event = DoseEvent(
        id: row.id,
        medicationId: row.medicationId,
        scheduledAt: row.scheduledAt,
        localWallClock: row.localWallClock,
        timezoneId: row.timezoneId,
        status: status,
        notificationId: row.notificationId,
        resolvedAt: row.resolvedAt,
        resolvedBy: row.resolvedBy,
      );

      // The medication's real snooze interval — the snooze label must
      // show this value, never a hardcoded one.
      final scheduleResult = await getIt<MedicationRepository>()
          .getScheduleForMedication(med.id);
      final snoozeMinutes = scheduleResult.fold(
        (_) => 10,
        (schedule) => schedule?.snoozeMinutes ?? 10,
      );

      // Which of today's doses for this medication this one is.
      final dayStart = DateTime(
        row.scheduledAt.year,
        row.scheduledAt.month,
        row.scheduledAt.day,
      );
      final dayEnd = dayStart.add(const Duration(days: 1));
      final todaysRows = await (database.select(
        database.doseEventsTable,
      )..where((dose) => dose.medicationId.equals(row.medicationId))).get();
      final todaysSorted = todaysRows
          .where(
            (dose) =>
                !dose.scheduledAt.isBefore(dayStart) &&
                dose.scheduledAt.isBefore(dayEnd),
          )
          .toList()
        ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
      final doseIndex = todaysSorted.indexWhere(
        (dose) => dose.id == row.id,
      );

      // Remaining stock for this medication, when it is tracked.
      final inventoryRow = await (database.select(
        database.inventoriesTable,
      )..where((inv) => inv.medicationId.equals(med.id)))
          .getSingleOrNull();

      // The scheduled date is only shown when this dose is not today
      // (e.g. the alarm fired late).
      String? scheduledDateLabel;
      if (!mounted) return;
      final now = DateTime.now();
      final isToday =
          row.scheduledAt.year == now.year &&
          row.scheduledAt.month == now.month &&
          row.scheduledAt.day == now.day;
      if (!isToday) {
        final languageCode = Localizations.localeOf(context).languageCode;
        await initializeDateFormatting(languageCode);
        final locale = Localizations.localeOf(context).toString();
        scheduledDateLabel = DateFormat(
          languageCode == 'ar' ? 'EEEE، d MMMM' : 'EEEE, MMM d',
          locale,
        ).format(row.scheduledAt);
      }

      if (!mounted) return;
      setState(() {
        _event = event;
        _medication = medication;
        _alreadyResolved = status != EventStatus.pending;
        _snoozeMinutes = snoozeMinutes;
        _doseOfToday = doseIndex >= 0 ? doseIndex + 1 : null;
        _dosesTodayTotal = todaysSorted.length;
        _remainingStock = inventoryRow?.currentQuantity;
        _stockUnit = inventoryRow?.unit;
        _lowStock =
            inventoryRow != null &&
            inventoryRow.currentQuantity <= inventoryRow.lowStockThreshold;
        _scheduledDateLabel = scheduledDateLabel;
        _loading = false;
      });
      // Only ring when there is still something to decide. A dose that
      // was already recorded (e.g. from the notification) stays silent.
      if (status == EventStatus.pending) {
        final preferences = await SharedPreferences.getInstance();
        unawaited(
          AlarmAudio.play(soundUri: preferences.getString('alarm_sound_uri')),
        );
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = AppLocalizations.of(context)!.alarmDoseUnavailable;
        });
      }
    }
  }

  /// Records the dose resolution in the database and updates its
  /// reminder. Returns true on success. Does not navigate; callers
  /// decide what to show next.
  ///
  /// A snooze that cannot be re-scheduled (no notification id) is NOT
  /// recorded at all — the caller surfaces an error instead of silently
  /// losing the reminder.
  Future<bool> _recordDose(EventStatus status) async {
    final event = _event;
    final medication = _medication;
    if (event == null || medication == null) return false;

    final now = DateTime.now();
    if (status == EventStatus.snoozed && event.notificationId == null) {
      return false;
    }

    try {
      final result = await getIt<DoseEventRepository>().updateEventStatus(
        event.id,
        status,
        resolvedAt: now,
        resolvedBy: 'alarm_screen',
      );
      if (!result.isRight()) return false;

      final notifications = getIt<NotificationService>();
      final notificationId = event.notificationId;
      if (notificationId != null) {
        await notifications.cancelNotification(notificationId);
      }

      if (status == EventStatus.snoozed && notificationId != null) {
        final langCode = Localizations.localeOf(context).languageCode;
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
            now.add(Duration(minutes: _snoozeMinutes)),
          ),
          scheduledDate: now.add(Duration(minutes: _snoozeMinutes)),
          channelId: medication.isCritical
              ? 'meds_critical_v1'
              : 'meds_normal_v1',
          payload: event.id,
          snoozeMinutes: _snoozeMinutes,
        );
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _resolveDose(EventStatus status) async {
    final event = _event;
    final medication = _medication;
    if (event == null || medication == null || _working) return;

    setState(() {
      _working = true;
      _error = null;
    });
    final recorded = await _recordDose(status);
    if (!mounted) return;
    if (recorded) {
      await AlarmAudio.stop();
      if (mounted) context.go('/home');
    } else {
      setState(() {
        _working = false;
        _error = AppLocalizations.of(context)!.alarmActionFailed;
      });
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

    // Leaving without choosing is only free when there is nothing left
    // to decide (already recorded, or nothing loaded). Otherwise the
    // user is asked first — the dose stays unrecorded if they leave.
    final canLeaveFreely = _alreadyResolved || _event == null;
    return PopScope(
      canPop: canLeaveFreely,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || !mounted) return;
        final leave = await _confirmLeaveWithoutAction();
        if (leave == true && mounted) {
          context.go('/home');
        }
      },
      child: Scaffold(
        backgroundColor: isDark ? colors.surface : AppDesignTokens.surface,
        body: SafeArea(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : _event == null || _medication == null
              ? _buildUnavailable(l10n)
              : _alreadyResolved
              ? _buildAlreadyResolved(l10n)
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
                              _buildHeroTimeBanner(
                                context,
                                colors,
                                isDark,
                                l10n,
                              ),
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

                              // 2b. Dose facts row — only facts we actually
                              // have (date, dose number, stock, critical).
                              if (_hasDoseInfo) ...[
                                const SizedBox(height: 14),
                                _buildDoseInfoRow(
                                  context,
                                  colors,
                                  l10n,
                                  medication,
                                ),
                              ],
                              const SizedBox(height: 14),

                              // 3. Bottom Interactive Touch Zone
                              _buildActionButtons(
                                context,
                                colors,
                                isDark,
                                l10n,
                              ),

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
      ),
    );
  }

  bool get _hasDoseInfo =>
      _scheduledDateLabel != null ||
      _dosesTodayTotal > 1 ||
      _remainingStock != null ||
      (_medication?.isCritical ?? false);

  /// Asks before leaving the alarm without choosing an action, so a
  /// stray back-press never silently drops the dose.
  Future<bool?> _confirmLeaveWithoutAction() async {
    final l10n = AppLocalizations.of(context)!;
    return showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(l10n.alarmLeaveTitle),
        content: Text(l10n.alarmLeaveBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: Text(l10n.leave),
          ),
        ],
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
          // Urgent pill badge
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
          // Visual form icon: the icon matches the medication form
          // (tablet, syrup, drops, inhaler, injection, cream) — never
          // a made-up shape when the form is unknown or empty.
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
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _formIcon(medication.form),
                      color: colors.primary,
                      size: 36,
                    ),
                  ),
                  if (medication.form.isNotEmpty) ...[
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
                          Icon(
                            Icons.check_circle_rounded,
                            size: 13,
                            color: colors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            medication.form,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: colors.onSurface,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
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
          // Instructions banner — only the instructions the user
          // actually entered. Nothing is invented when there are none:
          // no default "after meal", no water guidance for drops,
          // sprays or creams.
          if (instruction != null && instruction.isNotEmpty) ...[
            const SizedBox(height: 16),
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
                    child: Text(
                      instruction,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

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

  /// Small facts row under the medicine card. Every chip shows only
  /// data that actually exists: the date (only when not today), the
  /// dose number (only when there is more than one dose today), the
  /// remaining stock (only when tracked), and a critical badge.
  Widget _buildDoseInfoRow(
    BuildContext context,
    ColorScheme colors,
    AppLocalizations l10n,
    Medication medication,
  ) {
    final chips = <Widget>[];
    if (_scheduledDateLabel != null) {
      chips.add(
        _infoChip(
          context,
          colors,
          Icons.calendar_today_rounded,
          _scheduledDateLabel!,
        ),
      );
    }
    if (_dosesTodayTotal > 1 && _doseOfToday != null) {
      chips.add(
        _infoChip(
          context,
          colors,
          Icons.format_list_numbered_rounded,
          l10n.doseOfToday(_doseOfToday!, _dosesTodayTotal),
        ),
      );
    }
    if (_remainingStock != null) {
      chips.add(
        _infoChip(
          context,
          colors,
          Icons.inventory_2_rounded,
          l10n.stockRemaining(
            _formatQuantity(_remainingStock!),
            _stockUnit ?? medication.doseUnit,
          ),
          isWarning: _lowStock,
        ),
      );
      if (_lowStock) {
        chips.add(
          _infoChip(
            context,
            colors,
            Icons.warning_amber_rounded,
            l10n.dashboardLowStockTitle,
            isWarning: true,
          ),
        );
      }
    }
    if (medication.isCritical) {
      chips.add(
        _infoChip(
          context,
          colors,
          Icons.warning_amber_rounded,
          l10n.criticalMedication,
          isWarning: true,
        ),
      );
    }
    return Wrap(spacing: 8, runSpacing: 8, children: chips);
  }

  Widget _infoChip(
    BuildContext context,
    ColorScheme colors,
    IconData icon,
    String text, {
    bool isWarning = false,
  }) {
    final color = isWarning ? colors.error : colors.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isWarning
            ? colors.errorContainer
            : colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 5),
          Text(
            text,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  String _formatQuantity(double value) {
    if (value == value.truncateToDouble()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  /// Icon matching the medication form. Unknown or empty forms get a
  /// generic medication icon — never an invented shape.
  IconData _formIcon(String form) {
    final normalized = form.trim().toLowerCase();
    if (normalized.contains('syrup') ||
        normalized.contains('liquid') ||
        normalized.contains('شراب')) {
      return Icons.medication_liquid_rounded;
    }
    if (normalized.contains('drop') ||
        normalized.contains('قطرة') ||
        normalized.contains('نقط')) {
      return Icons.water_drop_rounded;
    }
    if (normalized.contains('inhaler') ||
        normalized.contains('puff') ||
        normalized.contains('بخاخ')) {
      return Icons.air_rounded;
    }
    if (normalized.contains('injection') ||
        normalized.contains('حقن') ||
        normalized.contains('إبرة')) {
      return Icons.vaccines_rounded;
    }
    if (normalized.contains('cream') ||
        normalized.contains('ointment') ||
        normalized.contains('كريم') ||
        normalized.contains('مرهم')) {
      return Icons.healing_rounded;
    }
    return Icons.medication_rounded;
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
                    Icons.check_rounded,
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
                          l10n.snoozeMinutes(_snoozeMinutes),
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.onSurface,
                          ),
                        ),
                        Text(
                          l10n.alarmSnoozeSub(_snoozeMinutes),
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
        // Skipping asks first: one tap must never silently drop a dose.
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _working ? null : () => unawaited(_onSkipPressed()),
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
    if (_event == null || _medication == null || _working) return;

    // Stop the sound first, record the dose, and only then celebrate —
    // the dialog must describe what already happened, not what might.
    setState(() => _working = true);
    await AlarmAudio.stop();
    final recorded = await _recordDose(EventStatus.taken);
    if (!mounted) return;
    if (!recorded) {
      setState(() {
        _working = false;
        _error = AppLocalizations.of(context)!.alarmActionFailed;
      });
      return;
    }
    await _showTakenCelebration();
    if (!mounted) return;
    context.go('/home');
  }

  Future<void> _showTakenCelebration() async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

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
  }

  /// Skipping asks first: one tap must never silently drop a dose.
  Future<void> _onSkipPressed() async {
    if (_working) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(l10n.skipDoseConfirmTitle),
        content: Text(l10n.skipDoseConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: Text(l10n.skip),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _resolveDose(EventStatus.skipped);
    }
  }

  /// Shown when the dose was already recorded before this screen
  /// opened (e.g. taken from the notification): no buttons, no sound.
  Widget _buildAlreadyResolved(AppLocalizations l10n) {
    final status = _event!.status;
    final String statusLabel;
    switch (status) {
      case EventStatus.taken:
        statusLabel = l10n.taken;
      case EventStatus.skipped:
        statusLabel = l10n.skip;
      case EventStatus.missed:
        statusLabel = l10n.missed;
      case EventStatus.snoozed:
        statusLabel = l10n.snooze;
      case EventStatus.pending:
        statusLabel = l10n.pending;
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_rounded,
              size: 56,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.doseAlreadyRecorded,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              statusLabel,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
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
              onPressed: _retryLoad,
              child: Text(l10n.retry),
            ),
            const SizedBox(height: 12),
            FilledButton.tonal(
              onPressed: () => context.go('/home'),
              child: Text(l10n.today),
            ),
          ],
        ),
      ),
    );
  }

  void _retryLoad() {
    setState(() {
      _loading = true;
      _error = null;
      _event = null;
      _medication = null;
      _alreadyResolved = false;
    });
    unawaited(_loadDose());
  }
}
