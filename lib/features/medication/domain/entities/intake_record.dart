import 'package:freezed_annotation/freezed_annotation.dart';

part 'intake_record.freezed.dart';
part 'intake_record.g.dart';

@freezed
class IntakeRecord with _$IntakeRecord {
  const factory IntakeRecord({
    required String id,
    required String doseEventId,
    required DateTime takenAt,
    required double amountTaken,
    required String source,
    String? note,
  }) = _IntakeRecord;

  factory IntakeRecord.fromJson(Map<String, dynamic> json) => _$IntakeRecordFromJson(json);
}
