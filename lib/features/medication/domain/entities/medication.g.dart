// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MedicationImpl _$$MedicationImplFromJson(Map<String, dynamic> json) =>
    _$MedicationImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      form: json['form'] as String,
      strength: json['strength'] as String,
      doseAmount: (json['doseAmount'] as num).toDouble(),
      doseUnit: json['doseUnit'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      notes: json['notes'] as String?,
      instructions: json['instructions'] as String?,
      colorTag: json['colorTag'] as String?,
      photoPath: json['photoPath'] as String?,
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
      isCritical: json['isCritical'] as bool? ?? false,
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$$MedicationImplToJson(_$MedicationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'form': instance.form,
      'strength': instance.strength,
      'doseAmount': instance.doseAmount,
      'doseUnit': instance.doseUnit,
      'startDate': instance.startDate.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'notes': instance.notes,
      'instructions': instance.instructions,
      'colorTag': instance.colorTag,
      'photoPath': instance.photoPath,
      'endDate': instance.endDate?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
      'isCritical': instance.isCritical,
      'isActive': instance.isActive,
    };
