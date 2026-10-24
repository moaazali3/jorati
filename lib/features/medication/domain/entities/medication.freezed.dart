// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medication.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Medication _$MedicationFromJson(Map<String, dynamic> json) {
  return _Medication.fromJson(json);
}

/// @nodoc
mixin _$Medication {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get form =>
      throw _privateConstructorUsedError; // e.g., Pill, Liquid, Injection
  String get strength => throw _privateConstructorUsedError; // e.g., 500mg
  double get doseAmount => throw _privateConstructorUsedError;
  String get doseUnit =>
      throw _privateConstructorUsedError; // e.g., mg, ml, pills
  DateTime get startDate => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get instructions =>
      throw _privateConstructorUsedError; // e.g., Take with food
  String? get colorTag => throw _privateConstructorUsedError;
  String? get photoPath => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;
  bool get isCritical => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MedicationCopyWith<Medication> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MedicationCopyWith<$Res> {
  factory $MedicationCopyWith(
          Medication value, $Res Function(Medication) then) =
      _$MedicationCopyWithImpl<$Res, Medication>;
  @useResult
  $Res call(
      {String id,
      String name,
      String form,
      String strength,
      double doseAmount,
      String doseUnit,
      DateTime startDate,
      DateTime createdAt,
      DateTime updatedAt,
      String? notes,
      String? instructions,
      String? colorTag,
      String? photoPath,
      DateTime? endDate,
      DateTime? deletedAt,
      bool isCritical,
      bool isActive});
}

/// @nodoc
class _$MedicationCopyWithImpl<$Res, $Val extends Medication>
    implements $MedicationCopyWith<$Res> {
  _$MedicationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? form = null,
    Object? strength = null,
    Object? doseAmount = null,
    Object? doseUnit = null,
    Object? startDate = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? notes = freezed,
    Object? instructions = freezed,
    Object? colorTag = freezed,
    Object? photoPath = freezed,
    Object? endDate = freezed,
    Object? deletedAt = freezed,
    Object? isCritical = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      form: null == form
          ? _value.form
          : form // ignore: cast_nullable_to_non_nullable
              as String,
      strength: null == strength
          ? _value.strength
          : strength // ignore: cast_nullable_to_non_nullable
              as String,
      doseAmount: null == doseAmount
          ? _value.doseAmount
          : doseAmount // ignore: cast_nullable_to_non_nullable
              as double,
      doseUnit: null == doseUnit
          ? _value.doseUnit
          : doseUnit // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      instructions: freezed == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as String?,
      colorTag: freezed == colorTag
          ? _value.colorTag
          : colorTag // ignore: cast_nullable_to_non_nullable
              as String?,
      photoPath: freezed == photoPath
          ? _value.photoPath
          : photoPath // ignore: cast_nullable_to_non_nullable
              as String?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isCritical: null == isCritical
          ? _value.isCritical
          : isCritical // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MedicationImplCopyWith<$Res>
    implements $MedicationCopyWith<$Res> {
  factory _$$MedicationImplCopyWith(
          _$MedicationImpl value, $Res Function(_$MedicationImpl) then) =
      __$$MedicationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String form,
      String strength,
      double doseAmount,
      String doseUnit,
      DateTime startDate,
      DateTime createdAt,
      DateTime updatedAt,
      String? notes,
      String? instructions,
      String? colorTag,
      String? photoPath,
      DateTime? endDate,
      DateTime? deletedAt,
      bool isCritical,
      bool isActive});
}

/// @nodoc
class __$$MedicationImplCopyWithImpl<$Res>
    extends _$MedicationCopyWithImpl<$Res, _$MedicationImpl>
    implements _$$MedicationImplCopyWith<$Res> {
  __$$MedicationImplCopyWithImpl(
      _$MedicationImpl _value, $Res Function(_$MedicationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? form = null,
    Object? strength = null,
    Object? doseAmount = null,
    Object? doseUnit = null,
    Object? startDate = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? notes = freezed,
    Object? instructions = freezed,
    Object? colorTag = freezed,
    Object? photoPath = freezed,
    Object? endDate = freezed,
    Object? deletedAt = freezed,
    Object? isCritical = null,
    Object? isActive = null,
  }) {
    return _then(_$MedicationImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      form: null == form
          ? _value.form
          : form // ignore: cast_nullable_to_non_nullable
              as String,
      strength: null == strength
          ? _value.strength
          : strength // ignore: cast_nullable_to_non_nullable
              as String,
      doseAmount: null == doseAmount
          ? _value.doseAmount
          : doseAmount // ignore: cast_nullable_to_non_nullable
              as double,
      doseUnit: null == doseUnit
          ? _value.doseUnit
          : doseUnit // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      instructions: freezed == instructions
          ? _value.instructions
          : instructions // ignore: cast_nullable_to_non_nullable
              as String?,
      colorTag: freezed == colorTag
          ? _value.colorTag
          : colorTag // ignore: cast_nullable_to_non_nullable
              as String?,
      photoPath: freezed == photoPath
          ? _value.photoPath
          : photoPath // ignore: cast_nullable_to_non_nullable
              as String?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isCritical: null == isCritical
          ? _value.isCritical
          : isCritical // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MedicationImpl implements _Medication {
  const _$MedicationImpl(
      {required this.id,
      required this.name,
      required this.form,
      required this.strength,
      required this.doseAmount,
      required this.doseUnit,
      required this.startDate,
      required this.createdAt,
      required this.updatedAt,
      this.notes,
      this.instructions,
      this.colorTag,
      this.photoPath,
      this.endDate,
      this.deletedAt,
      this.isCritical = false,
      this.isActive = true});

  factory _$MedicationImpl.fromJson(Map<String, dynamic> json) =>
      _$$MedicationImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String form;
// e.g., Pill, Liquid, Injection
  @override
  final String strength;
// e.g., 500mg
  @override
  final double doseAmount;
  @override
  final String doseUnit;
// e.g., mg, ml, pills
  @override
  final DateTime startDate;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String? notes;
  @override
  final String? instructions;
// e.g., Take with food
  @override
  final String? colorTag;
  @override
  final String? photoPath;
  @override
  final DateTime? endDate;
  @override
  final DateTime? deletedAt;
  @override
  @JsonKey()
  final bool isCritical;
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'Medication(id: $id, name: $name, form: $form, strength: $strength, doseAmount: $doseAmount, doseUnit: $doseUnit, startDate: $startDate, createdAt: $createdAt, updatedAt: $updatedAt, notes: $notes, instructions: $instructions, colorTag: $colorTag, photoPath: $photoPath, endDate: $endDate, deletedAt: $deletedAt, isCritical: $isCritical, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MedicationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.form, form) || other.form == form) &&
            (identical(other.strength, strength) ||
                other.strength == strength) &&
            (identical(other.doseAmount, doseAmount) ||
                other.doseAmount == doseAmount) &&
            (identical(other.doseUnit, doseUnit) ||
                other.doseUnit == doseUnit) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.instructions, instructions) ||
                other.instructions == instructions) &&
            (identical(other.colorTag, colorTag) ||
                other.colorTag == colorTag) &&
            (identical(other.photoPath, photoPath) ||
                other.photoPath == photoPath) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.isCritical, isCritical) ||
                other.isCritical == isCritical) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      form,
      strength,
      doseAmount,
      doseUnit,
      startDate,
      createdAt,
      updatedAt,
      notes,
      instructions,
      colorTag,
      photoPath,
      endDate,
      deletedAt,
      isCritical,
      isActive);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MedicationImplCopyWith<_$MedicationImpl> get copyWith =>
      __$$MedicationImplCopyWithImpl<_$MedicationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MedicationImplToJson(
      this,
    );
  }
}

abstract class _Medication implements Medication {
  const factory _Medication(
      {required final String id,
      required final String name,
      required final String form,
      required final String strength,
      required final double doseAmount,
      required final String doseUnit,
      required final DateTime startDate,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      final String? notes,
      final String? instructions,
      final String? colorTag,
      final String? photoPath,
      final DateTime? endDate,
      final DateTime? deletedAt,
      final bool isCritical,
      final bool isActive}) = _$MedicationImpl;

  factory _Medication.fromJson(Map<String, dynamic> json) =
      _$MedicationImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get form;
  @override // e.g., Pill, Liquid, Injection
  String get strength;
  @override // e.g., 500mg
  double get doseAmount;
  @override
  String get doseUnit;
  @override // e.g., mg, ml, pills
  DateTime get startDate;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  String? get notes;
  @override
  String? get instructions;
  @override // e.g., Take with food
  String? get colorTag;
  @override
  String? get photoPath;
  @override
  DateTime? get endDate;
  @override
  DateTime? get deletedAt;
  @override
  bool get isCritical;
  @override
  bool get isActive;
  @override
  @JsonKey(ignore: true)
  _$$MedicationImplCopyWith<_$MedicationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
