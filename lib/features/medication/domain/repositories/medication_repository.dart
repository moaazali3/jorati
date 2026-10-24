import 'package:fpdart/fpdart.dart';
import 'package:medication_reminder/core/error/failures.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_schedule.dart';

abstract class MedicationRepository {
  Future<Either<Failure, List<Medication>>> getMedications();
  Future<Either<Failure, Medication>> getMedication(String id);
  Future<Either<Failure, Unit>> saveMedication(
    Medication medication,
    DoseSchedule schedule, {
    double? stockQuantity,
    double? lowStockThreshold,
  });
  Future<Either<Failure, Unit>> updateMedication(Medication medication);
  Future<Either<Failure, Unit>> deleteMedication(String id);
  Future<Either<Failure, DoseSchedule?>> getScheduleForMedication(String id);
  Future<Either<Failure, Map<String, dynamic>?>> getInventoryForMedication(
    String id,
  );
  Future<Either<Failure, Unit>> updateInventoryStock(
    String medicationId,
    double newQuantity,
    double lowStockThreshold,
  );
  Future<Either<Failure, List<Map<String, dynamic>>>> getAllInventories();
}
