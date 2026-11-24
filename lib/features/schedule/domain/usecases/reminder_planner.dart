import 'dart:developer';

import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/occurrence_generator.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
class ReminderPlanner {
  ReminderPlanner(
    this._notificationService,
    this._medicationRepository,
    this._doseEventRepository,
    this._generator,
  );

  final NotificationService _notificationService;
  final MedicationRepository _medicationRepository;
  final DoseEventRepository _doseEventRepository;
  final DoseOccurrenceGenerator _generator;

  Future<void> plan(
    DateTime now, {
    int limit = 100,
    Duration window = const Duration(days: 60),
  }) async {
    final preferences = await SharedPreferences.getInstance();
    final languageCode = preferences.getString('app_language_code') ?? 'en';
    final medicationsEither = await _medicationRepository.getMedications();
    final medications = medicationsEither.fold(
      (failure) => throw Exception('Failed to fetch medications: $failure'),
      (value) => value,
    );
    final windowStart = DateTime(now.year, now.month, now.day);
    final windowEnd = windowStart.add(window);
    final existingResult = await _doseEventRepository.getEventsForDateRange(
      windowStart,
      windowEnd,
    );
    final existingEvents = existingResult.fold(
      (failure) => throw Exception('Failed to fetch scheduled doses: $failure'),
      (value) => value,
    );
    final existingById = {for (final event in existingEvents) event.id: event};
    final expectedEventIds = <String>{};
    final newEvents = <DoseEvent>[];

    for (final medication in medications) {
      if (!medication.isActive) continue;

      final scheduleEither = await _medicationRepository
          .getScheduleForMedication(medication.id);
      final schedule = scheduleEither.fold(
        (failure) => throw Exception(
          'Failed to fetch schedule for ${medication.id}: $failure',
        ),
        (value) => value,
      );
      if (schedule == null) {
        log('No schedule found for ${medication.id}');
        continue;
      }

      final occurrences = _generator.generate(schedule, windowStart, windowEnd);
      for (final occurrence in occurrences.take(limit)) {
        final eventId = '${medication.id}_${occurrence.toIso8601String()}';
        expectedEventIds.add(eventId);
        final existingEvent = existingById[eventId];
        if (existingEvent != null &&
            existingEvent.status != EventStatus.pending) {
          continue;
        }

        final notificationId =
            existingEvent?.notificationId ?? eventId.hashCode.abs();
        if (existingEvent == null) {
          newEvents.add(
            DoseEvent(
              id: eventId,
              medicationId: medication.id,
              scheduledAt: occurrence,
              localWallClock: DateFormat('HH:mm').format(occurrence),
              timezoneId: schedule.timezoneId,
              notificationId: notificationId,
            ),
          );
        }

        if (occurrence.isAfter(now)) {
          await _notificationService.scheduleDoseNotification(
            id: notificationId,
            title: medicationReminderTitle(medication.name, languageCode),
            body: await medicationReminderBody(
              medication.doseAmount,
              medication.doseUnit,
              languageCode,
              occurrence,
            ),
            scheduledDate: occurrence,
            channelId: medication.isCritical
                ? 'meds_critical_v1'
                : 'meds_normal_v1',
            payload: eventId,
          );
        }
      }
    }

    for (final event in existingEvents) {
      if (event.status != EventStatus.pending ||
          expectedEventIds.contains(event.id)) {
        continue;
      }
      final notificationId = event.notificationId;
      if (notificationId != null) {
        await _notificationService.cancelNotification(notificationId);
      }
      final deleteResult = await _doseEventRepository.deleteEvent(event.id);
      deleteResult.fold(
        (failure) => throw Exception(
          'Failed to remove outdated dose ${event.id}: $failure',
        ),
        (_) {},
      );
    }

    if (newEvents.isNotEmpty) {
      final saveResult = await _doseEventRepository.saveEvents(newEvents);
      saveResult.fold(
        (failure) =>
            throw Exception('Failed to save scheduled doses: $failure'),
        (_) {},
      );
    }
  }

  Future<void> reconcile() async {
    final pendingRequests = await _notificationService
        .getPendingNotificationRequests();
    final pendingIds = pendingRequests.map((r) => r.id).toSet();

    log('Pending scheduled notifications count: ${pendingIds.length}');
  }
}
