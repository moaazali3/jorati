import 'package:fpdart/fpdart.dart';
import 'package:medication_reminder/core/error/failures.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';

abstract class DoseEventRepository {
  Future<Either<Failure, List<DoseEvent>>> getEventsForDateRange(
    DateTime start,
    DateTime end,
  );
  Future<Either<Failure, Unit>> saveEvent(DoseEvent event);
  Future<Either<Failure, Unit>> saveEvents(List<DoseEvent> events);
  Future<Either<Failure, Unit>> deleteEvent(String id);
  Future<Either<Failure, Unit>> updateEventStatus(
    String id,
    EventStatus status, {
    DateTime? resolvedAt,
    String? resolvedBy,
  });
}
