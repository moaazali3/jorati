import 'package:freezed_annotation/freezed_annotation.dart';

part 'medication.freezed.dart';
part 'medication.g.dart';

@freezed
class Medication with _$Medication {
  const factory Medication({
    required String id,
    required String name,
    required String form, // e.g., Pill, Liquid, Injection
    required String strength, // e.g., 500mg
    required double doseAmount,
    required String doseUnit, // e.g., mg, ml, pills
    required DateTime startDate,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? notes,
    String? instructions, // e.g., Take with food
    String? colorTag,
    String? photoPath,
    DateTime? endDate,
    DateTime? deletedAt,
    @Default(false) bool isCritical,
    @Default(true) bool isActive,
  }) = _Medication;

  factory Medication.fromJson(Map<String, dynamic> json) => _$MedicationFromJson(json);
}
