import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_schedule.dart';

part 'medication_bloc.freezed.dart';

@freezed
class MedicationEvent with _$MedicationEvent {
  const factory MedicationEvent.loadMedications() = _LoadMedications;
  const factory MedicationEvent.saveMedication({
    required Medication medication,
    required DoseSchedule schedule,
    double? stockQuantity,
    double? lowStockThreshold,
  }) = _SaveMedication;
  const factory MedicationEvent.deleteMedication(String id) = _DeleteMedication;
}

@freezed
class MedicationState with _$MedicationState {
  const factory MedicationState.initial() = _Initial;
  const factory MedicationState.loading() = _Loading;
  const factory MedicationState.loaded(List<Medication> medications) = _Loaded;
  const factory MedicationState.error(String message) = _Error;
}

@injectable
class MedicationBloc extends Bloc<MedicationEvent, MedicationState> {
  MedicationBloc(this._repository) : super(const MedicationState.initial()) {
    on<_LoadMedications>(_onLoadMedications);
    on<_SaveMedication>(_onSaveMedication);
    on<_DeleteMedication>(_onDeleteMedication);
  }

  final MedicationRepository _repository;

  Future<void> _onLoadMedications(
    _LoadMedications event,
    Emitter<MedicationState> emit,
  ) async {
    emit(const MedicationState.loading());
    final result = await _repository.getMedications();
    result.fold(
      (failure) => emit(MedicationState.error(failure.message)),
      (medications) => emit(MedicationState.loaded(medications)),
    );
  }

  Future<void> _onSaveMedication(
    _SaveMedication event,
    Emitter<MedicationState> emit,
  ) async {
    emit(const MedicationState.loading());
    final result = await _repository.saveMedication(
      event.medication,
      event.schedule,
      stockQuantity: event.stockQuantity,
      lowStockThreshold: event.lowStockThreshold,
    );
    result.fold(
      (failure) => emit(MedicationState.error(failure.message)),
      (_) => add(const MedicationEvent.loadMedications()),
    );
  }

  Future<void> _onDeleteMedication(
    _DeleteMedication event,
    Emitter<MedicationState> emit,
  ) async {
    final result = await _repository.deleteMedication(event.id);
    result.fold(
      (failure) => emit(MedicationState.error(failure.message)),
      (_) => add(const MedicationEvent.loadMedications()),
    );
  }
}
