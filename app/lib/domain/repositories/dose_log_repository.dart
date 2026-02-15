import '../models/dose_log.dart';

abstract class DoseLogRepository {
  Future<void> markTaken({required int medicationId, required DateTime scheduledAt, DateTime? takenAt});
  Future<void> undoTaken({required int medicationId, required DateTime scheduledAt});
  Future<void> markSkipped({required int medicationId, required DateTime scheduledAt, String? note});
  Future<List<DoseLog>> listByDateRange(DateTime from, DateTime to);
  Future<DoseLog?> getForOccurrence({required int medicationId, required DateTime scheduledAt});
}

