// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_outbox_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SyncOutboxItemImpl _$$SyncOutboxItemImplFromJson(Map<String, dynamic> json) =>
    _$SyncOutboxItemImpl(
      id: json['id'] as String,
      entityType: json['entityType'] as String,
      entityId: json['entityId'] as String,
      operation: json['operation'] as String,
      payloadJson: json['payloadJson'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      attempts: (json['attempts'] as num?)?.toInt() ?? 0,
      lastError: json['lastError'] as String?,
    );

Map<String, dynamic> _$$SyncOutboxItemImplToJson(
        _$SyncOutboxItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'entityType': instance.entityType,
      'entityId': instance.entityId,
      'operation': instance.operation,
      'payloadJson': instance.payloadJson,
      'createdAt': instance.createdAt.toIso8601String(),
      'attempts': instance.attempts,
      'lastError': instance.lastError,
    };
