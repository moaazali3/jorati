// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medication_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MedicationEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadMedications,
    required TResult Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)
        saveMedication,
    required TResult Function(String id) deleteMedication,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadMedications,
    TResult? Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)?
        saveMedication,
    TResult? Function(String id)? deleteMedication,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadMedications,
    TResult Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)?
        saveMedication,
    TResult Function(String id)? deleteMedication,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadMedications value) loadMedications,
    required TResult Function(_SaveMedication value) saveMedication,
    required TResult Function(_DeleteMedication value) deleteMedication,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadMedications value)? loadMedications,
    TResult? Function(_SaveMedication value)? saveMedication,
    TResult? Function(_DeleteMedication value)? deleteMedication,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadMedications value)? loadMedications,
    TResult Function(_SaveMedication value)? saveMedication,
    TResult Function(_DeleteMedication value)? deleteMedication,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MedicationEventCopyWith<$Res> {
  factory $MedicationEventCopyWith(
          MedicationEvent value, $Res Function(MedicationEvent) then) =
      _$MedicationEventCopyWithImpl<$Res, MedicationEvent>;
}

/// @nodoc
class _$MedicationEventCopyWithImpl<$Res, $Val extends MedicationEvent>
    implements $MedicationEventCopyWith<$Res> {
  _$MedicationEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LoadMedicationsImplCopyWith<$Res> {
  factory _$$LoadMedicationsImplCopyWith(_$LoadMedicationsImpl value,
          $Res Function(_$LoadMedicationsImpl) then) =
      __$$LoadMedicationsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadMedicationsImplCopyWithImpl<$Res>
    extends _$MedicationEventCopyWithImpl<$Res, _$LoadMedicationsImpl>
    implements _$$LoadMedicationsImplCopyWith<$Res> {
  __$$LoadMedicationsImplCopyWithImpl(
      _$LoadMedicationsImpl _value, $Res Function(_$LoadMedicationsImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadMedicationsImpl implements _LoadMedications {
  const _$LoadMedicationsImpl();

  @override
  String toString() {
    return 'MedicationEvent.loadMedications()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadMedicationsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadMedications,
    required TResult Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)
        saveMedication,
    required TResult Function(String id) deleteMedication,
  }) {
    return loadMedications();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadMedications,
    TResult? Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)?
        saveMedication,
    TResult? Function(String id)? deleteMedication,
  }) {
    return loadMedications?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadMedications,
    TResult Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)?
        saveMedication,
    TResult Function(String id)? deleteMedication,
    required TResult orElse(),
  }) {
    if (loadMedications != null) {
      return loadMedications();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadMedications value) loadMedications,
    required TResult Function(_SaveMedication value) saveMedication,
    required TResult Function(_DeleteMedication value) deleteMedication,
  }) {
    return loadMedications(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadMedications value)? loadMedications,
    TResult? Function(_SaveMedication value)? saveMedication,
    TResult? Function(_DeleteMedication value)? deleteMedication,
  }) {
    return loadMedications?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadMedications value)? loadMedications,
    TResult Function(_SaveMedication value)? saveMedication,
    TResult Function(_DeleteMedication value)? deleteMedication,
    required TResult orElse(),
  }) {
    if (loadMedications != null) {
      return loadMedications(this);
    }
    return orElse();
  }
}

abstract class _LoadMedications implements MedicationEvent {
  const factory _LoadMedications() = _$LoadMedicationsImpl;
}

/// @nodoc
abstract class _$$SaveMedicationImplCopyWith<$Res> {
  factory _$$SaveMedicationImplCopyWith(_$SaveMedicationImpl value,
          $Res Function(_$SaveMedicationImpl) then) =
      __$$SaveMedicationImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {Medication medication,
      DoseSchedule schedule,
      double? stockQuantity,
      double? lowStockThreshold});

  $MedicationCopyWith<$Res> get medication;
  $DoseScheduleCopyWith<$Res> get schedule;
}

/// @nodoc
class __$$SaveMedicationImplCopyWithImpl<$Res>
    extends _$MedicationEventCopyWithImpl<$Res, _$SaveMedicationImpl>
    implements _$$SaveMedicationImplCopyWith<$Res> {
  __$$SaveMedicationImplCopyWithImpl(
      _$SaveMedicationImpl _value, $Res Function(_$SaveMedicationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? medication = null,
    Object? schedule = null,
    Object? stockQuantity = freezed,
    Object? lowStockThreshold = freezed,
  }) {
    return _then(_$SaveMedicationImpl(
      medication: null == medication
          ? _value.medication
          : medication // ignore: cast_nullable_to_non_nullable
              as Medication,
      schedule: null == schedule
          ? _value.schedule
          : schedule // ignore: cast_nullable_to_non_nullable
              as DoseSchedule,
      stockQuantity: freezed == stockQuantity
          ? _value.stockQuantity
          : stockQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      lowStockThreshold: freezed == lowStockThreshold
          ? _value.lowStockThreshold
          : lowStockThreshold // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $MedicationCopyWith<$Res> get medication {
    return $MedicationCopyWith<$Res>(_value.medication, (value) {
      return _then(_value.copyWith(medication: value));
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $DoseScheduleCopyWith<$Res> get schedule {
    return $DoseScheduleCopyWith<$Res>(_value.schedule, (value) {
      return _then(_value.copyWith(schedule: value));
    });
  }
}

/// @nodoc

class _$SaveMedicationImpl implements _SaveMedication {
  const _$SaveMedicationImpl(
      {required this.medication,
      required this.schedule,
      this.stockQuantity,
      this.lowStockThreshold});

  @override
  final Medication medication;
  @override
  final DoseSchedule schedule;
  @override
  final double? stockQuantity;
  @override
  final double? lowStockThreshold;

  @override
  String toString() {
    return 'MedicationEvent.saveMedication(medication: $medication, schedule: $schedule, stockQuantity: $stockQuantity, lowStockThreshold: $lowStockThreshold)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaveMedicationImpl &&
            (identical(other.medication, medication) ||
                other.medication == medication) &&
            (identical(other.schedule, schedule) ||
                other.schedule == schedule) &&
            (identical(other.stockQuantity, stockQuantity) ||
                other.stockQuantity == stockQuantity) &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, medication, schedule, stockQuantity, lowStockThreshold);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaveMedicationImplCopyWith<_$SaveMedicationImpl> get copyWith =>
      __$$SaveMedicationImplCopyWithImpl<_$SaveMedicationImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadMedications,
    required TResult Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)
        saveMedication,
    required TResult Function(String id) deleteMedication,
  }) {
    return saveMedication(
        medication, schedule, stockQuantity, lowStockThreshold);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadMedications,
    TResult? Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)?
        saveMedication,
    TResult? Function(String id)? deleteMedication,
  }) {
    return saveMedication?.call(
        medication, schedule, stockQuantity, lowStockThreshold);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadMedications,
    TResult Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)?
        saveMedication,
    TResult Function(String id)? deleteMedication,
    required TResult orElse(),
  }) {
    if (saveMedication != null) {
      return saveMedication(
          medication, schedule, stockQuantity, lowStockThreshold);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadMedications value) loadMedications,
    required TResult Function(_SaveMedication value) saveMedication,
    required TResult Function(_DeleteMedication value) deleteMedication,
  }) {
    return saveMedication(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadMedications value)? loadMedications,
    TResult? Function(_SaveMedication value)? saveMedication,
    TResult? Function(_DeleteMedication value)? deleteMedication,
  }) {
    return saveMedication?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadMedications value)? loadMedications,
    TResult Function(_SaveMedication value)? saveMedication,
    TResult Function(_DeleteMedication value)? deleteMedication,
    required TResult orElse(),
  }) {
    if (saveMedication != null) {
      return saveMedication(this);
    }
    return orElse();
  }
}

abstract class _SaveMedication implements MedicationEvent {
  const factory _SaveMedication(
      {required final Medication medication,
      required final DoseSchedule schedule,
      final double? stockQuantity,
      final double? lowStockThreshold}) = _$SaveMedicationImpl;

  Medication get medication;
  DoseSchedule get schedule;
  double? get stockQuantity;
  double? get lowStockThreshold;
  @JsonKey(ignore: true)
  _$$SaveMedicationImplCopyWith<_$SaveMedicationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteMedicationImplCopyWith<$Res> {
  factory _$$DeleteMedicationImplCopyWith(_$DeleteMedicationImpl value,
          $Res Function(_$DeleteMedicationImpl) then) =
      __$$DeleteMedicationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$DeleteMedicationImplCopyWithImpl<$Res>
    extends _$MedicationEventCopyWithImpl<$Res, _$DeleteMedicationImpl>
    implements _$$DeleteMedicationImplCopyWith<$Res> {
  __$$DeleteMedicationImplCopyWithImpl(_$DeleteMedicationImpl _value,
      $Res Function(_$DeleteMedicationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$DeleteMedicationImpl(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$DeleteMedicationImpl implements _DeleteMedication {
  const _$DeleteMedicationImpl(this.id);

  @override
  final String id;

  @override
  String toString() {
    return 'MedicationEvent.deleteMedication(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteMedicationImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteMedicationImplCopyWith<_$DeleteMedicationImpl> get copyWith =>
      __$$DeleteMedicationImplCopyWithImpl<_$DeleteMedicationImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadMedications,
    required TResult Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)
        saveMedication,
    required TResult Function(String id) deleteMedication,
  }) {
    return deleteMedication(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadMedications,
    TResult? Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)?
        saveMedication,
    TResult? Function(String id)? deleteMedication,
  }) {
    return deleteMedication?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadMedications,
    TResult Function(Medication medication, DoseSchedule schedule,
            double? stockQuantity, double? lowStockThreshold)?
        saveMedication,
    TResult Function(String id)? deleteMedication,
    required TResult orElse(),
  }) {
    if (deleteMedication != null) {
      return deleteMedication(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadMedications value) loadMedications,
    required TResult Function(_SaveMedication value) saveMedication,
    required TResult Function(_DeleteMedication value) deleteMedication,
  }) {
    return deleteMedication(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadMedications value)? loadMedications,
    TResult? Function(_SaveMedication value)? saveMedication,
    TResult? Function(_DeleteMedication value)? deleteMedication,
  }) {
    return deleteMedication?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadMedications value)? loadMedications,
    TResult Function(_SaveMedication value)? saveMedication,
    TResult Function(_DeleteMedication value)? deleteMedication,
    required TResult orElse(),
  }) {
    if (deleteMedication != null) {
      return deleteMedication(this);
    }
    return orElse();
  }
}

abstract class _DeleteMedication implements MedicationEvent {
  const factory _DeleteMedication(final String id) = _$DeleteMedicationImpl;

  String get id;
  @JsonKey(ignore: true)
  _$$DeleteMedicationImplCopyWith<_$DeleteMedicationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$MedicationState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Medication> medications) loaded,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Medication> medications)? loaded,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Medication> medications)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MedicationStateCopyWith<$Res> {
  factory $MedicationStateCopyWith(
          MedicationState value, $Res Function(MedicationState) then) =
      _$MedicationStateCopyWithImpl<$Res, MedicationState>;
}

/// @nodoc
class _$MedicationStateCopyWithImpl<$Res, $Val extends MedicationState>
    implements $MedicationStateCopyWith<$Res> {
  _$MedicationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$MedicationStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'MedicationState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Medication> medications) loaded,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Medication> medications)? loaded,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Medication> medications)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements MedicationState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$MedicationStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'MedicationState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Medication> medications) loaded,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Medication> medications)? loaded,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Medication> medications)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements MedicationState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$LoadedImplCopyWith<$Res> {
  factory _$$LoadedImplCopyWith(
          _$LoadedImpl value, $Res Function(_$LoadedImpl) then) =
      __$$LoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<Medication> medications});
}

/// @nodoc
class __$$LoadedImplCopyWithImpl<$Res>
    extends _$MedicationStateCopyWithImpl<$Res, _$LoadedImpl>
    implements _$$LoadedImplCopyWith<$Res> {
  __$$LoadedImplCopyWithImpl(
      _$LoadedImpl _value, $Res Function(_$LoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? medications = null,
  }) {
    return _then(_$LoadedImpl(
      null == medications
          ? _value._medications
          : medications // ignore: cast_nullable_to_non_nullable
              as List<Medication>,
    ));
  }
}

/// @nodoc

class _$LoadedImpl implements _Loaded {
  const _$LoadedImpl(final List<Medication> medications)
      : _medications = medications;

  final List<Medication> _medications;
  @override
  List<Medication> get medications {
    if (_medications is EqualUnmodifiableListView) return _medications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_medications);
  }

  @override
  String toString() {
    return 'MedicationState.loaded(medications: $medications)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadedImpl &&
            const DeepCollectionEquality()
                .equals(other._medications, _medications));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_medications));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      __$$LoadedImplCopyWithImpl<_$LoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Medication> medications) loaded,
    required TResult Function(String message) error,
  }) {
    return loaded(medications);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Medication> medications)? loaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(medications);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Medication> medications)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(medications);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class _Loaded implements MedicationState {
  const factory _Loaded(final List<Medication> medications) = _$LoadedImpl;

  List<Medication> get medications;
  @JsonKey(ignore: true)
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$MedicationStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'MedicationState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Medication> medications) loaded,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Medication> medications)? loaded,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Medication> medications)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements MedicationState {
  const factory _Error(final String message) = _$ErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
