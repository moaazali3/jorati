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
  /// Updates the status of a dose event.
  ///
  /// A dose that was already marked as taken may be changed to another
  /// status only within a short window after it was resolved (see the
  /// implementation); reverting it restores any stock that was deducted
  /// when the dose was recorded as taken. Reverting a skipped dose
  /// simply clears its resolution.
  Future<Either<Failure, Unit>> updateEventStatus(
    String id,
    EventStatus status, {
    DateTime? resolvedAt,
    String? resolvedBy,
  });

  /// Marks every still-pending dose whose scheduled time is past the
  /// grace period of its medication's schedule as missed, and returns
  /// the events that were newly marked missed (so callers can cancel
  /// their reminders). Events in any other status are left untouched.
  Future<Either<Failure, List<DoseEvent>>> markOverdueEventsMissed({
    DateTime? now,
  });
}
