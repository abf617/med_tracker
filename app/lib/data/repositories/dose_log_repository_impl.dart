import '../../domain/models/dose_log.dart';
import '../../domain/repositories/dose_log_repository.dart';
import '../db/app_database.dart';
import '../db/tables/dose_logs_table.dart';

class DoseLogRepositoryImpl implements DoseLogRepository {
  DoseLogRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<DoseLog?> getForOccurrence({required int medicationId, required DateTime scheduledAt}) async {
    final db = await _database.database;
    final rows = await db.query(
      DoseLogsTable.name,
      where: '${DoseLogsTable.medicationId} = ? AND ${DoseLogsTable.scheduledAt} = ?',
      whereArgs: [medicationId, scheduledAt.toIso8601String()],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return _map(rows.first);
  }

  @override
  Future<List<DoseLog>> listByDateRange(DateTime from, DateTime to) async {
    final db = await _database.database;
    final rows = await db.query(
      DoseLogsTable.name,
      where: '${DoseLogsTable.scheduledAt} BETWEEN ? AND ?',
      whereArgs: [from.toIso8601String(), to.toIso8601String()],
      orderBy: '${DoseLogsTable.scheduledAt} DESC',
    );
    return rows.map(_map).toList();
  }

  @override
  Future<void> markSkipped({required int medicationId, required DateTime scheduledAt, String? note}) async {
    final db = await _database.database;
    final existing = await getForOccurrence(medicationId: medicationId, scheduledAt: scheduledAt);
    final payload = {
      DoseLogsTable.medicationId: medicationId,
      DoseLogsTable.scheduledAt: scheduledAt.toIso8601String(),
      DoseLogsTable.takenAt: null,
      DoseLogsTable.status: DoseStatus.skipped.name,
      DoseLogsTable.note: note,
    };

    if (existing == null) {
      await db.insert(DoseLogsTable.name, payload);
      return;
    }

    await db.update(
      DoseLogsTable.name,
      payload,
      where: '${DoseLogsTable.id} = ?',
      whereArgs: [existing.id],
    );
  }

  @override
  Future<void> markTaken({required int medicationId, required DateTime scheduledAt, DateTime? takenAt}) async {
    final db = await _database.database;
    final existing = await getForOccurrence(medicationId: medicationId, scheduledAt: scheduledAt);
    final payload = {
      DoseLogsTable.medicationId: medicationId,
      DoseLogsTable.scheduledAt: scheduledAt.toIso8601String(),
      DoseLogsTable.takenAt: (takenAt ?? DateTime.now()).toIso8601String(),
      DoseLogsTable.status: DoseStatus.taken.name,
      DoseLogsTable.note: null,
    };

    if (existing == null) {
      await db.insert(DoseLogsTable.name, payload);
      return;
    }

    await db.update(
      DoseLogsTable.name,
      payload,
      where: '${DoseLogsTable.id} = ?',
      whereArgs: [existing.id],
    );
  }

  @override
  Future<void> undoTaken({required int medicationId, required DateTime scheduledAt}) async {
    final db = await _database.database;
    await db.delete(
      DoseLogsTable.name,
      where: '${DoseLogsTable.medicationId} = ? AND ${DoseLogsTable.scheduledAt} = ?',
      whereArgs: [medicationId, scheduledAt.toIso8601String()],
    );
  }

  DoseLog _map(Map<String, Object?> row) {
    return DoseLog(
      id: row[DoseLogsTable.id] as int,
      medicationId: row[DoseLogsTable.medicationId] as int,
      scheduledAt: DateTime.parse(row[DoseLogsTable.scheduledAt] as String),
      takenAt: row[DoseLogsTable.takenAt] == null ? null : DateTime.parse(row[DoseLogsTable.takenAt] as String),
      status: DoseStatus.values.firstWhere((v) => v.name == row[DoseLogsTable.status]),
      note: row[DoseLogsTable.note] as String?,
    );
  }
}

