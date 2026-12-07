import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'today_schedule_bloc.freezed.dart';

@freezed
class TodayScheduleEvent with _$TodayScheduleEvent {
  const factory TodayScheduleEvent.loadTodayEvents(DateTime date) =
      _LoadTodayEvents;
  const factory TodayScheduleEvent.updateStatus({
    required String eventId,
    required EventStatus status,
  }) = _UpdateStatus;
}

@freezed
class TodayScheduleState with _$TodayScheduleState {
  const factory TodayScheduleState.initial() = _Initial;
  const factory TodayScheduleState.loading() = _Loading;
  const factory TodayScheduleState.loaded({
    required List<DoseEvent> events,
    required Map<String, Medication> medications,
    required DateTime selectedDate,
  }) = _Loaded;
  const factory TodayScheduleState.error(String message) = _Error;
}

@injectable
class TodayScheduleBloc extends Bloc<TodayScheduleEvent, TodayScheduleState> {
  TodayScheduleBloc(
    this._repository,
    this._medicationRepository,
    this._notificationService,
  ) : super(const TodayScheduleState.initial()) {
    on<_LoadTodayEvents>(_onLoadTodayEvents);
    on<_UpdateStatus>(_onUpdateStatus);
  }

  final DoseEventRepository _repository;
  final MedicationRepository _medicationRepository;
  final NotificationService _notificationService;

  Future<void> _onLoadTodayEvents(
    _LoadTodayEvents event,
    Emitter<TodayScheduleState> emit,
  ) async {
    emit(const TodayScheduleState.loading());
    final start = DateTime(
      event.date.year,
      event.date.month,
      event.date.day,
    );
    final end = DateTime(
      event.date.year,
      event.date.month,
      event.date.day,
      23,
      59,
      59,
    );

    final result = await _repository.getEventsForDateRange(start, end);
    if (result.isLeft()) {
      result.fold(
        (failure) => emit(TodayScheduleState.error(failure.message)),
        (_) {},
      );
      return;
    }
    final events = result.fold((_) => <DoseEvent>[], (value) => value);
    final medicationsResult = await _medicationRepository.getMedications();
    medicationsResult.fold(
      (failure) => emit(TodayScheduleState.error(failure.message)),
      (medications) => emit(
        TodayScheduleState.loaded(
          events: events,
          medications: {
            for (final medication in medications) medication.id: medication,
          },
          selectedDate: event.date,
        ),
      ),
    );
  }

  Future<void> _onUpdateStatus(
    _UpdateStatus event,
    Emitter<TodayScheduleState> emit,
  ) async {
    DoseEvent? eventToResolve;
    Medication? medication;
    final currentState = state;
    if (currentState is _Loaded) {
      for (final doseEvent in currentState.events) {
        if (doseEvent.id == event.eventId) {
          eventToResolve = doseEvent;
          medication = currentState.medications[doseEvent.medicationId];
          break;
        }
      }
    }

    final now = DateTime.now();
    // Undoing back to pending clears the resolution instead of stamping
    // a new one; every other transition records when it happened.
    final isUndoToPending = event.status == EventStatus.pending;
    final result = await _repository.updateEventStatus(
      event.eventId,
      event.status,
      resolvedAt: isUndoToPending ? null : now,
      resolvedBy: isUndoToPending ? null : 'User',
    );

    if (result.isLeft()) {
      result.fold(
        (failure) => emit(TodayScheduleState.error(failure.message)),
        (_) {},
      );
      return;
    }

    final notificationId = eventToResolve?.notificationId;
    if (notificationId != null) {
      try {
        await _notificationService.cancelNotification(notificationId);
        if (medication != null && eventToResolve != null) {
          if (event.status == EventStatus.snoozed) {
            // Snoozing only cancels the old reminder unless a new one
            // is scheduled; reuse the medication's snooze interval,
            // exactly like the alarm screen does.
            final scheduleResult = await _medicationRepository
                .getScheduleForMedication(medication.id);
            final snoozeMinutes = scheduleResult.fold(
              (_) => 10,
              (schedule) => schedule?.snoozeMinutes ?? 10,
            );
            await _scheduleReminder(
              event: eventToResolve,
              medication: medication,
              scheduledAt: now.add(Duration(minutes: snoozeMinutes)),
            );
          } else if (isUndoToPending &&
              eventToResolve.scheduledAt.isAfter(now)) {
            // Undoing a taken/skipped dose restores its reminder for
            // the original time, when that time is still ahead.
            await _scheduleReminder(
              event: eventToResolve,
              medication: medication,
              scheduledAt: eventToResolve.scheduledAt,
            );
          }
        }
      } on Exception catch (error) {
        emit(
          TodayScheduleState.error(
            'Dose status was saved, but its reminder could not be updated: $error',
          ),
        );
        return;
      }
    }

    final updatedState = state;
    if (updatedState is _Loaded) {
      add(TodayScheduleEvent.loadTodayEvents(updatedState.selectedDate));
    }
  }

  /// Schedules (or re-schedules) the reminder for a dose event, using
  /// the same title, body and channel rules as the alarm screen and
  /// the notification-action handler.
  Future<void> _scheduleReminder({
    required DoseEvent event,
    required Medication medication,
    required DateTime scheduledAt,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    final languageCode = preferences.getString('app_language_code') ?? 'en';
    await _notificationService.scheduleDoseNotification(
      id: event.notificationId!,
      title: medicationReminderTitle(medication.name, languageCode),
      body: await medicationReminderBody(
        medication.doseAmount,
        medication.doseUnit,
        languageCode,
        scheduledAt,
      ),
      scheduledDate: scheduledAt,
      channelId: medication.isCritical
          ? 'meds_critical_v1'
          : 'meds_normal_v1',
      payload: event.id,
    );
  }
}
