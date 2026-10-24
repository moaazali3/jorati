import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory.freezed.dart';
part 'inventory.g.dart';

@freezed
class Inventory with _$Inventory {
  const factory Inventory({
    required String medicationId,
    required double currentQuantity,
    required String unit,
    required double lowStockThreshold,
    DateTime? refillReminderTime,
    DateTime? expiryDate,
  }) = _Inventory;

  factory Inventory.fromJson(Map<String, dynamic> json) => _$InventoryFromJson(json);
}
