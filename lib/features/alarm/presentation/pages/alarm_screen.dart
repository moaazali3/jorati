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
            Localizations.localeOf(context).languageCode,
          ),
          body: await medicationReminderBody(
            medication.doseAmount,
            medication.doseUnit,
            Localizations.localeOf(context).languageCode,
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

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.doseAlertTitle),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _event == null || _medication == null
            ? _buildUnavailable(l10n)
            : LayoutBuilder(
                builder: (context, constraints) {
                  final colors = Theme.of(context).colorScheme;
                  final isWide = constraints.maxWidth >= 760;
                  final medication = _medication!;
                  final instruction = medication.instructions?.trim();

                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: isWide ? 32 : 18,
                      vertical: 20,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1040),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: _buildTimePanel(
                                      context,
                                      colors,
                                      compact: !isWide,
                                    ),
                                  ),
                                  SizedBox(width: isWide ? 20 : 12),
                                  Expanded(
                                    flex: 6,
                                    child: _buildMedicationPanel(
                                      context,
                                      colors,
                                      medication,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            if (isWide)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 6,
                                    child:
                                        instruction == null ||
                                            instruction.isEmpty
                                        ? const SizedBox.shrink()
                                        : _buildInstructionPanel(
                                            context,
                                            colors,
                                            instruction,
                                          ),
                                  ),
                                  const SizedBox(width: 20),
                                  Expanded(
                                    flex: 4,
                                    child: _buildActions(context, l10n, colors),
                                  ),
                                ],
                              )
                            else ...[
                              if (instruction != null &&
                                  instruction.isNotEmpty) ...[
                                _buildInstructionPanel(
                                  context,
                                  colors,
                                  instruction,
                                ),
                                const SizedBox(height: 18),
                              ],
                              _buildActions(context, l10n, colors),
                            ],
                            if (_error != null) ...[
                              const SizedBox(height: 16),
                              Text(
                                _error!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: colors.error,
                                  fontWeight: FontWeight.w600,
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

  Widget _buildTimePanel(
    BuildContext context,
    ColorScheme colors, {
    required bool compact,
  }) {
    final time = _event!.localWallClock;
    return Container(
      constraints: const BoxConstraints(minHeight: 148),
      padding: EdgeInsets.all(compact ? 12 : 22),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.alarm_rounded,
            size: compact ? 24 : 30,
            color: colors.onPrimary,
          ),
          SizedBox(height: compact ? 8 : 14),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              time,
              maxLines: 1,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: compact ? 26 : 40,
                fontWeight: FontWeight.w800,
                color: colors.onPrimary,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            AppLocalizations.of(context)!.doseAlertTitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colors.onPrimary.withValues(alpha: 0.9),
              fontSize: compact ? 13 : 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationPanel(
    BuildContext context,
    ColorScheme colors,
    Medication medication,
  ) {
    return Container(
      constraints: const BoxConstraints(minHeight: 148),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: colors.tertiaryContainer,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              Icons.medication_outlined,
              color: colors.onTertiaryContainer,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medication.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${medication.doseAmount} ${medication.doseUnit} · ${medication.strength}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                if (medication.form.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    medication.form,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionPanel(
    BuildContext context,
    ColorScheme colors,
    String instruction,
  ) {
    return Container(
      constraints: const BoxConstraints(minHeight: 68),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(Icons.restaurant_outlined, color: colors.onSecondaryContainer),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              instruction,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: colors.onSecondaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme colors,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: _working
              ? null
              : () => unawaited(_resolveDose(EventStatus.taken)),
          icon: const Icon(Icons.check_circle_rounded),
          label: Text(l10n.taken),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(64),
            textStyle: const TextStyle(fontSize: 20),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: FilledButton.tonalIcon(
                onPressed: _working
                    ? null
                    : () => unawaited(_resolveDose(EventStatus.snoozed)),
                icon: const Icon(Icons.snooze_rounded),
                label: Text(l10n.snooze),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _working
                    ? null
                    : () => unawaited(_resolveDose(EventStatus.skipped)),
                icon: const Icon(Icons.close_rounded),
                label: Text(l10n.skip),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  foregroundColor: colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ],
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
              onPressed: () => context.go('/home'),
              child: Text(l10n.today),
            ),
          ],
        ),
      ),
    );
  }
}
