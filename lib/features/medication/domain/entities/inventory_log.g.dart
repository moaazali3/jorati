// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InventoryLogImpl _$$InventoryLogImplFromJson(Map<String, dynamic> json) =>
    _$InventoryLogImpl(
      id: json['id'] as String,
      medicationId: json['medicationId'] as String,
      changedQuantity: (json['changedQuantity'] as num).toDouble(),
      type: json['type'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$InventoryLogImplToJson(_$InventoryLogImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'medicationId': instance.medicationId,
      'changedQuantity': instance.changedQuantity,
      'type': instance.type,
      'createdAt': instance.createdAt.toIso8601String(),
    };
