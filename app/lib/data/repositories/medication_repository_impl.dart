import '../../domain/models/medication.dart';
import '../../domain/repositories/medication_repository.dart';
import '../db/app_database.dart';
import '../db/tables/medications_table.dart';

class MedicationRepositoryImpl implements MedicationRepository {
  MedicationRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<int> create(Medication medication) async {
    final db = await _database.database;
    return db.insert(MedicationsTable.name, {
      MedicationsTable.medicine: medication.medicine,
      MedicationsTable.dosageText: medication.dosageText,
      MedicationsTable.instructions: medication.instructions,
      MedicationsTable.startDate: medication.startDate.toIso8601String(),
      MedicationsTable.endDate: medication.endDate.toIso8601String(),
      MedicationsTable.isActive: medication.isActive ? 1 : 0,
    });
  }

  @override
  Future<void> archive(int medicationId) async {
    final db = await _database.database;
    await db.update(
      MedicationsTable.name,
      {MedicationsTable.isActive: 0},
      where: '${MedicationsTable.id} = ?',
      whereArgs: [medicationId],
    );
  }

  @override
  Future<List<Medication>> listActive() async {
    final db = await _database.database;
    final rows = await db.query(
      MedicationsTable.name,
      where: '${MedicationsTable.isActive} = 1',
      orderBy: '${MedicationsTable.medicine} ASC',
    );
    return rows.map(_mapMedication).toList();
  }

  @override
  Future<List<Medication>> listAll() async {
    final db = await _database.database;
    final rows = await db.query(MedicationsTable.name, orderBy: '${MedicationsTable.medicine} ASC');
    return rows.map(_mapMedication).toList();
  }

  @override
  Future<void> update(Medication medication) async {
    final db = await _database.database;
    await db.update(
      MedicationsTable.name,
      {
        MedicationsTable.medicine: medication.medicine,
        MedicationsTable.dosageText: medication.dosageText,
        MedicationsTable.instructions: medication.instructions,
        MedicationsTable.startDate: medication.startDate.toIso8601String(),
        MedicationsTable.endDate: medication.endDate.toIso8601String(),
        MedicationsTable.isActive: medication.isActive ? 1 : 0,
      },
      where: '${MedicationsTable.id} = ?',
      whereArgs: [medication.id],
    );
  }

  Medication _mapMedication(Map<String, Object?> row) {
    return Medication(
      id: row[MedicationsTable.id] as int,
      medicine: row[MedicationsTable.medicine] as String,
      dosageText: row[MedicationsTable.dosageText] as String,
      instructions: row[MedicationsTable.instructions] as String?,
      startDate: DateTime.parse(row[MedicationsTable.startDate] as String),
      endDate: DateTime.parse(row[MedicationsTable.endDate] as String),
      isActive: (row[MedicationsTable.isActive] as int) == 1,
    );
  }
}

