// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dose_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DoseEvent _$DoseEventFromJson(Map<String, dynamic> json) {
  return _DoseEvent.fromJson(json);
}

/// @nodoc
mixin _$DoseEvent {
  String get id => throw _privateConstructorUsedError;
  String get medicationId => throw _privateConstructorUsedError;
  DateTime get scheduledAt => throw _privateConstructorUsedError;
  String get localWallClock =>
      throw _privateConstructorUsedError; // e.g., "08:00"
  String get timezoneId => throw _privateConstructorUsedError;
  EventStatus get status => throw _privateConstructorUsedError;
  int? get notificationId => throw _privateConstructorUsedError;
  DateTime? get resolvedAt => throw _privateConstructorUsedError;
  String? get resolvedBy => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DoseEventCopyWith<DoseEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DoseEventCopyWith<$Res> {
  factory $DoseEventCopyWith(DoseEvent value, $Res Function(DoseEvent) then) =
      _$DoseEventCopyWithImpl<$Res, DoseEvent>;
  @useResult
  $Res call(
      {String id,
      String medicationId,
      DateTime scheduledAt,
      String localWallClock,
      String timezoneId,
      EventStatus status,
      int? notificationId,
      DateTime? resolvedAt,
      String? resolvedBy});
}

/// @nodoc
class _$DoseEventCopyWithImpl<$Res, $Val extends DoseEvent>
    implements $DoseEventCopyWith<$Res> {
  _$DoseEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? scheduledAt = null,
    Object? localWallClock = null,
    Object? timezoneId = null,
    Object? status = null,
    Object? notificationId = freezed,
    Object? resolvedAt = freezed,
    Object? resolvedBy = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      medicationId: null == medicationId
          ? _value.medicationId
          : medicationId // ignore: cast_nullable_to_non_nullable
              as String,
      scheduledAt: null == scheduledAt
          ? _value.scheduledAt
          : scheduledAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      localWallClock: null == localWallClock
          ? _value.localWallClock
          : localWallClock // ignore: cast_nullable_to_non_nullable
              as String,
      timezoneId: null == timezoneId
          ? _value.timezoneId
          : timezoneId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as EventStatus,
      notificationId: freezed == notificationId
          ? _value.notificationId
          : notificationId // ignore: cast_nullable_to_non_nullable
              as int?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolvedBy: freezed == resolvedBy
          ? _value.resolvedBy
          : resolvedBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DoseEventImplCopyWith<$Res>
    implements $DoseEventCopyWith<$Res> {
  factory _$$DoseEventImplCopyWith(
          _$DoseEventImpl value, $Res Function(_$DoseEventImpl) then) =
      __$$DoseEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String medicationId,
      DateTime scheduledAt,
      String localWallClock,
      String timezoneId,
      EventStatus status,
      int? notificationId,
      DateTime? resolvedAt,
      String? resolvedBy});
}

/// @nodoc
class __$$DoseEventImplCopyWithImpl<$Res>
    extends _$DoseEventCopyWithImpl<$Res, _$DoseEventImpl>
    implements _$$DoseEventImplCopyWith<$Res> {
  __$$DoseEventImplCopyWithImpl(
      _$DoseEventImpl _value, $Res Function(_$DoseEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? scheduledAt = null,
    Object? localWallClock = null,
    Object? timezoneId = null,
    Object? status = null,
    Object? notificationId = freezed,
    Object? resolvedAt = freezed,
    Object? resolvedBy = freezed,
  }) {
    return _then(_$DoseEventImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      medicationId: null == medicationId
          ? _value.medicationId
          : medicationId // ignore: cast_nullable_to_non_nullable
              as String,
      scheduledAt: null == scheduledAt
          ? _value.scheduledAt
          : scheduledAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      localWallClock: null == localWallClock
          ? _value.localWallClock
          : localWallClock // ignore: cast_nullable_to_non_nullable
              as String,
      timezoneId: null == timezoneId
          ? _value.timezoneId
          : timezoneId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as EventStatus,
      notificationId: freezed == notificationId
          ? _value.notificationId
          : notificationId // ignore: cast_nullable_to_non_nullable
              as int?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolvedBy: freezed == resolvedBy
          ? _value.resolvedBy
          : resolvedBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DoseEventImpl implements _DoseEvent {
  const _$DoseEventImpl(
      {required this.id,
      required this.medicationId,
      required this.scheduledAt,
      required this.localWallClock,
      required this.timezoneId,
      this.status = EventStatus.pending,
      this.notificationId,
      this.resolvedAt,
      this.resolvedBy});

  factory _$DoseEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$DoseEventImplFromJson(json);

  @override
  final String id;
  @override
  final String medicationId;
  @override
  final DateTime scheduledAt;
  @override
  final String localWallClock;
// e.g., "08:00"
  @override
  final String timezoneId;
  @override
  @JsonKey()
  final EventStatus status;
  @override
  final int? notificationId;
  @override
  final DateTime? resolvedAt;
  @override
  final String? resolvedBy;

  @override
  String toString() {
    return 'DoseEvent(id: $id, medicationId: $medicationId, scheduledAt: $scheduledAt, localWallClock: $localWallClock, timezoneId: $timezoneId, status: $status, notificationId: $notificationId, resolvedAt: $resolvedAt, resolvedBy: $resolvedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DoseEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.medicationId, medicationId) ||
                other.medicationId == medicationId) &&
            (identical(other.scheduledAt, scheduledAt) ||
                other.scheduledAt == scheduledAt) &&
            (identical(other.localWallClock, localWallClock) ||
                other.localWallClock == localWallClock) &&
            (identical(other.timezoneId, timezoneId) ||
                other.timezoneId == timezoneId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notificationId, notificationId) ||
                other.notificationId == notificationId) &&
            (identical(other.resolvedAt, resolvedAt) ||
                other.resolvedAt == resolvedAt) &&
            (identical(other.resolvedBy, resolvedBy) ||
                other.resolvedBy == resolvedBy));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      medicationId,
      scheduledAt,
      localWallClock,
      timezoneId,
      status,
      notificationId,
      resolvedAt,
      resolvedBy);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DoseEventImplCopyWith<_$DoseEventImpl> get copyWith =>
      __$$DoseEventImplCopyWithImpl<_$DoseEventImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DoseEventImplToJson(
      this,
    );
  }
}

abstract class _DoseEvent implements DoseEvent {
  const factory _DoseEvent(
      {required final String id,
      required final String medicationId,
      required final DateTime scheduledAt,
      required final String localWallClock,
      required final String timezoneId,
      final EventStatus status,
      final int? notificationId,
      final DateTime? resolvedAt,
      final String? resolvedBy}) = _$DoseEventImpl;

  factory _DoseEvent.fromJson(Map<String, dynamic> json) =
      _$DoseEventImpl.fromJson;

  @override
  String get id;
  @override
  String get medicationId;
  @override
  DateTime get scheduledAt;
  @override
  String get localWallClock;
  @override // e.g., "08:00"
  String get timezoneId;
  @override
  EventStatus get status;
  @override
  int? get notificationId;
  @override
  DateTime? get resolvedAt;
  @override
  String? get resolvedBy;
  @override
  @JsonKey(ignore: true)
  _$$DoseEventImplCopyWith<_$DoseEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
