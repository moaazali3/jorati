// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dose_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DoseEventImpl _$$DoseEventImplFromJson(Map<String, dynamic> json) =>
    _$DoseEventImpl(
      id: json['id'] as String,
      medicationId: json['medicationId'] as String,
      scheduledAt: DateTime.parse(json['scheduledAt'] as String),
      localWallClock: json['localWallClock'] as String,
      timezoneId: json['timezoneId'] as String,
      status: $enumDecodeNullable(_$EventStatusEnumMap, json['status']) ??
          EventStatus.pending,
      notificationId: (json['notificationId'] as num?)?.toInt(),
      resolvedAt: json['resolvedAt'] == null
          ? null
          : DateTime.parse(json['resolvedAt'] as String),
      resolvedBy: json['resolvedBy'] as String?,
    );

Map<String, dynamic> _$$DoseEventImplToJson(_$DoseEventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'medicationId': instance.medicationId,
      'scheduledAt': instance.scheduledAt.toIso8601String(),
      'localWallClock': instance.localWallClock,
      'timezoneId': instance.timezoneId,
      'status': _$EventStatusEnumMap[instance.status]!,
      'notificationId': instance.notificationId,
      'resolvedAt': instance.resolvedAt?.toIso8601String(),
      'resolvedBy': instance.resolvedBy,
    };

const _$EventStatusEnumMap = {
  EventStatus.pending: 'pending',
  EventStatus.taken: 'taken',
  EventStatus.skipped: 'skipped',
  EventStatus.missed: 'missed',
  EventStatus.snoozed: 'snoozed',
};
