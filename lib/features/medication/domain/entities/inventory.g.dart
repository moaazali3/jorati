// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InventoryImpl _$$InventoryImplFromJson(Map<String, dynamic> json) =>
    _$InventoryImpl(
      medicationId: json['medicationId'] as String,
      currentQuantity: (json['currentQuantity'] as num).toDouble(),
      unit: json['unit'] as String,
      lowStockThreshold: (json['lowStockThreshold'] as num).toDouble(),
      refillReminderTime: json['refillReminderTime'] == null
          ? null
          : DateTime.parse(json['refillReminderTime'] as String),
      expiryDate: json['expiryDate'] == null
          ? null
          : DateTime.parse(json['expiryDate'] as String),
    );

Map<String, dynamic> _$$InventoryImplToJson(_$InventoryImpl instance) =>
    <String, dynamic>{
      'medicationId': instance.medicationId,
      'currentQuantity': instance.currentQuantity,
      'unit': instance.unit,
      'lowStockThreshold': instance.lowStockThreshold,
      'refillReminderTime': instance.refillReminderTime?.toIso8601String(),
      'expiryDate': instance.expiryDate?.toIso8601String(),
    };
