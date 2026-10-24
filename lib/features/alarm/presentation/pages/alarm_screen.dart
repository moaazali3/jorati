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
    final colors = Theme.of(context).colorScheme;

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
                builder: (context, constraints) => SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 40,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Icon(
                          Icons.alarm_rounded,
                          size: 76,
                          color: colors.primary,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          l10n.doseAlertTitle,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 18),
                        Text(
                          _medication!.name,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displaySmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${_medication!.doseAmount} ${_medication!.doseUnit}',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.doseAtTime(_event!.localWallClock),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                        ),
                        if (_error != null) ...[
                          const SizedBox(height: 16),
                          Text(
                            _error!,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: colors.error),
                          ),
                        ],
                        const SizedBox(height: 32),
                        FilledButton.icon(
                          onPressed: _working
                              ? null
                              : () => unawaited(
                                  _resolveDose(EventStatus.taken),
                                ),
                          icon: const Icon(Icons.check_circle_rounded),
                          label: Text(l10n.taken),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(68),
                            textStyle: const TextStyle(fontSize: 22),
                          ),
                        ),
                        const SizedBox(height: 14),
                        FilledButton.tonalIcon(
                          onPressed: _working
                              ? null
                              : () => unawaited(
                                  _resolveDose(EventStatus.snoozed),
                                ),
                          icon: const Icon(Icons.snooze_rounded),
                          label: Text(l10n.snooze),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(64),
                            textStyle: const TextStyle(fontSize: 20),
                          ),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          onPressed: _working
                              ? null
                              : () => unawaited(
                                  _resolveDose(EventStatus.skipped),
                                ),
                          icon: const Icon(Icons.close_rounded),
                          label: Text(l10n.skip),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(60),
                            textStyle: const TextStyle(fontSize: 19),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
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
              onPressed: () => context.go('/home'),
              child: Text(l10n.today),
            ),
          ],
        ),
      ),
    );
  }
}
