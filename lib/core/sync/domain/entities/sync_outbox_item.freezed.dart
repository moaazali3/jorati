// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_outbox_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SyncOutboxItem _$SyncOutboxItemFromJson(Map<String, dynamic> json) {
  return _SyncOutboxItem.fromJson(json);
}

/// @nodoc
mixin _$SyncOutboxItem {
  String get id => throw _privateConstructorUsedError;
  String get entityType => throw _privateConstructorUsedError;
  String get entityId => throw _privateConstructorUsedError;
  String get operation =>
      throw _privateConstructorUsedError; // e.g., 'create', 'update', 'delete'
  String get payloadJson => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  int get attempts => throw _privateConstructorUsedError;
  String? get lastError => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SyncOutboxItemCopyWith<SyncOutboxItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SyncOutboxItemCopyWith<$Res> {
  factory $SyncOutboxItemCopyWith(
          SyncOutboxItem value, $Res Function(SyncOutboxItem) then) =
      _$SyncOutboxItemCopyWithImpl<$Res, SyncOutboxItem>;
  @useResult
  $Res call(
      {String id,
      String entityType,
      String entityId,
      String operation,
      String payloadJson,
      DateTime createdAt,
      int attempts,
      String? lastError});
}

/// @nodoc
class _$SyncOutboxItemCopyWithImpl<$Res, $Val extends SyncOutboxItem>
    implements $SyncOutboxItemCopyWith<$Res> {
  _$SyncOutboxItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? entityType = null,
    Object? entityId = null,
    Object? operation = null,
    Object? payloadJson = null,
    Object? createdAt = null,
    Object? attempts = null,
    Object? lastError = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      entityType: null == entityType
          ? _value.entityType
          : entityType // ignore: cast_nullable_to_non_nullable
              as String,
      entityId: null == entityId
          ? _value.entityId
          : entityId // ignore: cast_nullable_to_non_nullable
              as String,
      operation: null == operation
          ? _value.operation
          : operation // ignore: cast_nullable_to_non_nullable
              as String,
      payloadJson: null == payloadJson
          ? _value.payloadJson
          : payloadJson // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      attempts: null == attempts
          ? _value.attempts
          : attempts // ignore: cast_nullable_to_non_nullable
              as int,
      lastError: freezed == lastError
          ? _value.lastError
          : lastError // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SyncOutboxItemImplCopyWith<$Res>
    implements $SyncOutboxItemCopyWith<$Res> {
  factory _$$SyncOutboxItemImplCopyWith(_$SyncOutboxItemImpl value,
          $Res Function(_$SyncOutboxItemImpl) then) =
      __$$SyncOutboxItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String entityType,
      String entityId,
      String operation,
      String payloadJson,
      DateTime createdAt,
      int attempts,
      String? lastError});
}

/// @nodoc
class __$$SyncOutboxItemImplCopyWithImpl<$Res>
    extends _$SyncOutboxItemCopyWithImpl<$Res, _$SyncOutboxItemImpl>
    implements _$$SyncOutboxItemImplCopyWith<$Res> {
  __$$SyncOutboxItemImplCopyWithImpl(
      _$SyncOutboxItemImpl _value, $Res Function(_$SyncOutboxItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? entityType = null,
    Object? entityId = null,
    Object? operation = null,
    Object? payloadJson = null,
    Object? createdAt = null,
    Object? attempts = null,
    Object? lastError = freezed,
  }) {
    return _then(_$SyncOutboxItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      entityType: null == entityType
          ? _value.entityType
          : entityType // ignore: cast_nullable_to_non_nullable
              as String,
      entityId: null == entityId
          ? _value.entityId
          : entityId // ignore: cast_nullable_to_non_nullable
              as String,
      operation: null == operation
          ? _value.operation
          : operation // ignore: cast_nullable_to_non_nullable
              as String,
      payloadJson: null == payloadJson
          ? _value.payloadJson
          : payloadJson // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      attempts: null == attempts
          ? _value.attempts
          : attempts // ignore: cast_nullable_to_non_nullable
              as int,
      lastError: freezed == lastError
          ? _value.lastError
          : lastError // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SyncOutboxItemImpl implements _SyncOutboxItem {
  const _$SyncOutboxItemImpl(
      {required this.id,
      required this.entityType,
      required this.entityId,
      required this.operation,
      required this.payloadJson,
      required this.createdAt,
      this.attempts = 0,
      this.lastError});

  factory _$SyncOutboxItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$SyncOutboxItemImplFromJson(json);

  @override
  final String id;
  @override
  final String entityType;
  @override
  final String entityId;
  @override
  final String operation;
// e.g., 'create', 'update', 'delete'
  @override
  final String payloadJson;
  @override
  final DateTime createdAt;
  @override
  @JsonKey()
  final int attempts;
  @override
  final String? lastError;

  @override
  String toString() {
    return 'SyncOutboxItem(id: $id, entityType: $entityType, entityId: $entityId, operation: $operation, payloadJson: $payloadJson, createdAt: $createdAt, attempts: $attempts, lastError: $lastError)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SyncOutboxItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.operation, operation) ||
                other.operation == operation) &&
            (identical(other.payloadJson, payloadJson) ||
                other.payloadJson == payloadJson) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.attempts, attempts) ||
                other.attempts == attempts) &&
            (identical(other.lastError, lastError) ||
                other.lastError == lastError));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, entityType, entityId,
      operation, payloadJson, createdAt, attempts, lastError);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SyncOutboxItemImplCopyWith<_$SyncOutboxItemImpl> get copyWith =>
      __$$SyncOutboxItemImplCopyWithImpl<_$SyncOutboxItemImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SyncOutboxItemImplToJson(
      this,
    );
  }
}

abstract class _SyncOutboxItem implements SyncOutboxItem {
  const factory _SyncOutboxItem(
      {required final String id,
      required final String entityType,
      required final String entityId,
      required final String operation,
      required final String payloadJson,
      required final DateTime createdAt,
      final int attempts,
      final String? lastError}) = _$SyncOutboxItemImpl;

  factory _SyncOutboxItem.fromJson(Map<String, dynamic> json) =
      _$SyncOutboxItemImpl.fromJson;

  @override
  String get id;
  @override
  String get entityType;
  @override
  String get entityId;
  @override
  String get operation;
  @override // e.g., 'create', 'update', 'delete'
  String get payloadJson;
  @override
  DateTime get createdAt;
  @override
  int get attempts;
  @override
  String? get lastError;
  @override
  @JsonKey(ignore: true)
  _$$SyncOutboxItemImplCopyWith<_$SyncOutboxItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
