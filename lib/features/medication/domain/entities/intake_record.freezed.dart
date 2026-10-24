// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intake_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IntakeRecord _$IntakeRecordFromJson(Map<String, dynamic> json) {
  return _IntakeRecord.fromJson(json);
}

/// @nodoc
mixin _$IntakeRecord {
  String get id => throw _privateConstructorUsedError;
  String get doseEventId => throw _privateConstructorUsedError;
  DateTime get takenAt => throw _privateConstructorUsedError;
  double get amountTaken => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IntakeRecordCopyWith<IntakeRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IntakeRecordCopyWith<$Res> {
  factory $IntakeRecordCopyWith(
          IntakeRecord value, $Res Function(IntakeRecord) then) =
      _$IntakeRecordCopyWithImpl<$Res, IntakeRecord>;
  @useResult
  $Res call(
      {String id,
      String doseEventId,
      DateTime takenAt,
      double amountTaken,
      String source,
      String? note});
}

/// @nodoc
class _$IntakeRecordCopyWithImpl<$Res, $Val extends IntakeRecord>
    implements $IntakeRecordCopyWith<$Res> {
  _$IntakeRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? doseEventId = null,
    Object? takenAt = null,
    Object? amountTaken = null,
    Object? source = null,
    Object? note = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      doseEventId: null == doseEventId
          ? _value.doseEventId
          : doseEventId // ignore: cast_nullable_to_non_nullable
              as String,
      takenAt: null == takenAt
          ? _value.takenAt
          : takenAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      amountTaken: null == amountTaken
          ? _value.amountTaken
          : amountTaken // ignore: cast_nullable_to_non_nullable
              as double,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IntakeRecordImplCopyWith<$Res>
    implements $IntakeRecordCopyWith<$Res> {
  factory _$$IntakeRecordImplCopyWith(
          _$IntakeRecordImpl value, $Res Function(_$IntakeRecordImpl) then) =
      __$$IntakeRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String doseEventId,
      DateTime takenAt,
      double amountTaken,
      String source,
      String? note});
}

/// @nodoc
class __$$IntakeRecordImplCopyWithImpl<$Res>
    extends _$IntakeRecordCopyWithImpl<$Res, _$IntakeRecordImpl>
    implements _$$IntakeRecordImplCopyWith<$Res> {
  __$$IntakeRecordImplCopyWithImpl(
      _$IntakeRecordImpl _value, $Res Function(_$IntakeRecordImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? doseEventId = null,
    Object? takenAt = null,
    Object? amountTaken = null,
    Object? source = null,
    Object? note = freezed,
  }) {
    return _then(_$IntakeRecordImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      doseEventId: null == doseEventId
          ? _value.doseEventId
          : doseEventId // ignore: cast_nullable_to_non_nullable
              as String,
      takenAt: null == takenAt
          ? _value.takenAt
          : takenAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      amountTaken: null == amountTaken
          ? _value.amountTaken
          : amountTaken // ignore: cast_nullable_to_non_nullable
              as double,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IntakeRecordImpl implements _IntakeRecord {
  const _$IntakeRecordImpl(
      {required this.id,
      required this.doseEventId,
      required this.takenAt,
      required this.amountTaken,
      required this.source,
      this.note});

  factory _$IntakeRecordImpl.fromJson(Map<String, dynamic> json) =>
      _$$IntakeRecordImplFromJson(json);

  @override
  final String id;
  @override
  final String doseEventId;
  @override
  final DateTime takenAt;
  @override
  final double amountTaken;
  @override
  final String source;
  @override
  final String? note;

  @override
  String toString() {
    return 'IntakeRecord(id: $id, doseEventId: $doseEventId, takenAt: $takenAt, amountTaken: $amountTaken, source: $source, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IntakeRecordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.doseEventId, doseEventId) ||
                other.doseEventId == doseEventId) &&
            (identical(other.takenAt, takenAt) || other.takenAt == takenAt) &&
            (identical(other.amountTaken, amountTaken) ||
                other.amountTaken == amountTaken) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, doseEventId, takenAt, amountTaken, source, note);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IntakeRecordImplCopyWith<_$IntakeRecordImpl> get copyWith =>
      __$$IntakeRecordImplCopyWithImpl<_$IntakeRecordImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IntakeRecordImplToJson(
      this,
    );
  }
}

abstract class _IntakeRecord implements IntakeRecord {
  const factory _IntakeRecord(
      {required final String id,
      required final String doseEventId,
      required final DateTime takenAt,
      required final double amountTaken,
      required final String source,
      final String? note}) = _$IntakeRecordImpl;

  factory _IntakeRecord.fromJson(Map<String, dynamic> json) =
      _$IntakeRecordImpl.fromJson;

  @override
  String get id;
  @override
  String get doseEventId;
  @override
  DateTime get takenAt;
  @override
  double get amountTaken;
  @override
  String get source;
  @override
  String? get note;
  @override
  @JsonKey(ignore: true)
  _$$IntakeRecordImplCopyWith<_$IntakeRecordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
