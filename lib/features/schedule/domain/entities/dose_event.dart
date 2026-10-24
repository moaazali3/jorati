import 'package:freezed_annotation/freezed_annotation.dart';

part 'dose_event.freezed.dart';
part 'dose_event.g.dart';

enum EventStatus { pending, taken, skipped, missed, snoozed }

@freezed
class DoseEvent with _$DoseEvent {
  const factory DoseEvent({
    required String id,
    required String medicationId,
    required DateTime scheduledAt,
    required String localWallClock, // e.g., "08:00"
    required String timezoneId,
    @Default(EventStatus.pending) EventStatus status,
    int? notificationId,
    DateTime? resolvedAt,
    String? resolvedBy,
  }) = _DoseEvent;

  factory DoseEvent.fromJson(Map<String, dynamic> json) => _$DoseEventFromJson(json);
}
