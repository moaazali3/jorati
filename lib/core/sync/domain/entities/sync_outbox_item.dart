import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_outbox_item.freezed.dart';
part 'sync_outbox_item.g.dart';

@freezed
class SyncOutboxItem with _$SyncOutboxItem {
  const factory SyncOutboxItem({
    required String id,
    required String entityType,
    required String entityId,
    required String operation, // e.g., 'create', 'update', 'delete'
    required String payloadJson,
    required DateTime createdAt,
    @Default(0) int attempts,
    String? lastError,
  }) = _SyncOutboxItem;

  factory SyncOutboxItem.fromJson(Map<String, dynamic> json) => _$SyncOutboxItemFromJson(json);
}
