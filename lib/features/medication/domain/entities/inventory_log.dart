import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_log.freezed.dart';
part 'inventory_log.g.dart';

@freezed
class InventoryLog with _$InventoryLog {
  const factory InventoryLog({
    required String id,
    required String medicationId,
    required double changedQuantity,
    required String type, // e.g., 'refill', 'intake', 'adjustment'
    required DateTime createdAt,
  }) = _InventoryLog;

  factory InventoryLog.fromJson(Map<String, dynamic> json) => _$InventoryLogFromJson(json);
}
