// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intake_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IntakeRecordImpl _$$IntakeRecordImplFromJson(Map<String, dynamic> json) =>
    _$IntakeRecordImpl(
      id: json['id'] as String,
      doseEventId: json['doseEventId'] as String,
      takenAt: DateTime.parse(json['takenAt'] as String),
      amountTaken: (json['amountTaken'] as num).toDouble(),
      source: json['source'] as String,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$$IntakeRecordImplToJson(_$IntakeRecordImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'doseEventId': instance.doseEventId,
      'takenAt': instance.takenAt.toIso8601String(),
      'amountTaken': instance.amountTaken,
      'source': instance.source,
      'note': instance.note,
    };
