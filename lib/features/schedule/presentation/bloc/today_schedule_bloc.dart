import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';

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
    final currentState = state;
    if (currentState is _Loaded) {
      for (final doseEvent in currentState.events) {
        if (doseEvent.id == event.eventId) {
          eventToResolve = doseEvent;
          break;
        }
      }
    }

    final result = await _repository.updateEventStatus(
      event.eventId,
      event.status,
      resolvedAt: DateTime.now(),
      resolvedBy: 'User',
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
      } on Exception catch (error) {
        emit(
          TodayScheduleState.error(
            'Dose status was saved, but its reminder could not be cancelled: $error',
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
}
