// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InventoryLog _$InventoryLogFromJson(Map<String, dynamic> json) {
  return _InventoryLog.fromJson(json);
}

/// @nodoc
mixin _$InventoryLog {
  String get id => throw _privateConstructorUsedError;
  String get medicationId => throw _privateConstructorUsedError;
  double get changedQuantity => throw _privateConstructorUsedError;
  String get type =>
      throw _privateConstructorUsedError; // e.g., 'refill', 'intake', 'adjustment'
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryLogCopyWith<InventoryLog> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryLogCopyWith<$Res> {
  factory $InventoryLogCopyWith(
          InventoryLog value, $Res Function(InventoryLog) then) =
      _$InventoryLogCopyWithImpl<$Res, InventoryLog>;
  @useResult
  $Res call(
      {String id,
      String medicationId,
      double changedQuantity,
      String type,
      DateTime createdAt});
}

/// @nodoc
class _$InventoryLogCopyWithImpl<$Res, $Val extends InventoryLog>
    implements $InventoryLogCopyWith<$Res> {
  _$InventoryLogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? changedQuantity = null,
    Object? type = null,
    Object? createdAt = null,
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
      changedQuantity: null == changedQuantity
          ? _value.changedQuantity
          : changedQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryLogImplCopyWith<$Res>
    implements $InventoryLogCopyWith<$Res> {
  factory _$$InventoryLogImplCopyWith(
          _$InventoryLogImpl value, $Res Function(_$InventoryLogImpl) then) =
      __$$InventoryLogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String medicationId,
      double changedQuantity,
      String type,
      DateTime createdAt});
}

/// @nodoc
class __$$InventoryLogImplCopyWithImpl<$Res>
    extends _$InventoryLogCopyWithImpl<$Res, _$InventoryLogImpl>
    implements _$$InventoryLogImplCopyWith<$Res> {
  __$$InventoryLogImplCopyWithImpl(
      _$InventoryLogImpl _value, $Res Function(_$InventoryLogImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? medicationId = null,
    Object? changedQuantity = null,
    Object? type = null,
    Object? createdAt = null,
  }) {
    return _then(_$InventoryLogImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      medicationId: null == medicationId
          ? _value.medicationId
          : medicationId // ignore: cast_nullable_to_non_nullable
              as String,
      changedQuantity: null == changedQuantity
          ? _value.changedQuantity
          : changedQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryLogImpl implements _InventoryLog {
  const _$InventoryLogImpl(
      {required this.id,
      required this.medicationId,
      required this.changedQuantity,
      required this.type,
      required this.createdAt});

  factory _$InventoryLogImpl.fromJson(Map<String, dynamic> json) =>
      _$$InventoryLogImplFromJson(json);

  @override
  final String id;
  @override
  final String medicationId;
  @override
  final double changedQuantity;
  @override
  final String type;
// e.g., 'refill', 'intake', 'adjustment'
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'InventoryLog(id: $id, medicationId: $medicationId, changedQuantity: $changedQuantity, type: $type, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryLogImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.medicationId, medicationId) ||
                other.medicationId == medicationId) &&
            (identical(other.changedQuantity, changedQuantity) ||
                other.changedQuantity == changedQuantity) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, medicationId, changedQuantity, type, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryLogImplCopyWith<_$InventoryLogImpl> get copyWith =>
      __$$InventoryLogImplCopyWithImpl<_$InventoryLogImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryLogImplToJson(
      this,
    );
  }
}

abstract class _InventoryLog implements InventoryLog {
  const factory _InventoryLog(
      {required final String id,
      required final String medicationId,
      required final double changedQuantity,
      required final String type,
      required final DateTime createdAt}) = _$InventoryLogImpl;

  factory _InventoryLog.fromJson(Map<String, dynamic> json) =
      _$InventoryLogImpl.fromJson;

  @override
  String get id;
  @override
  String get medicationId;
  @override
  double get changedQuantity;
  @override
  String get type;
  @override // e.g., 'refill', 'intake', 'adjustment'
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$InventoryLogImplCopyWith<_$InventoryLogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
