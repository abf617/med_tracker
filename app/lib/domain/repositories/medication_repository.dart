import '../models/medication.dart';

abstract class MedicationRepository {
  Future<List<Medication>> listActive();
  Future<List<Medication>> listAll();
  Future<int> create(Medication medication);
  Future<void> update(Medication medication);
  Future<void> archive(int medicationId);
}

