import '../../domain/models/schedule_rule.dart';
import '../../domain/repositories/schedule_repository.dart';
import '../db/app_database.dart';
import '../db/tables/schedule_rules_table.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  ScheduleRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<ScheduleRule?> getRuleByMedication(int medicationId) async {
    final db = await _database.database;
    final rows = await db.query(
      ScheduleRulesTable.name,
      where: '${ScheduleRulesTable.medicationId} = ?',
      whereArgs: [medicationId],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return _mapRule(rows.first);
  }

  @override
  Future<List<ScheduleRule>> listRules() async {
    final db = await _database.database;
    final rows = await db.query(ScheduleRulesTable.name);
    return rows.map(_mapRule).toList();
  }

  @override
  Future<void> upsertRule(ScheduleRule rule) async {
    final db = await _database.database;
    final existing = await getRuleByMedication(rule.medicationId);
    final payload = {
      ScheduleRulesTable.medicationId: rule.medicationId,
      ScheduleRulesTable.mode: rule.mode.name,
      ScheduleRulesTable.timesOfDay: rule.timesOfDay.join(','),
      ScheduleRulesTable.intervalHours: rule.intervalHours,
      ScheduleRulesTable.anchorTime: rule.anchorTime,
      ScheduleRulesTable.graceMinutes: rule.graceMinutes,
    };

    if (existing == null) {
      await db.insert(ScheduleRulesTable.name, payload);
      return;
    }

    await db.update(
      ScheduleRulesTable.name,
      payload,
      where: '${ScheduleRulesTable.medicationId} = ?',
      whereArgs: [rule.medicationId],
    );
  }

  ScheduleRule _mapRule(Map<String, Object?> row) {
    final rawTimes = (row[ScheduleRulesTable.timesOfDay] as String?) ?? '';
    return ScheduleRule(
      id: row[ScheduleRulesTable.id] as int,
      medicationId: row[ScheduleRulesTable.medicationId] as int,
      mode: ScheduleMode.values.firstWhere((v) => v.name == row[ScheduleRulesTable.mode]),
      timesOfDay: rawTimes.isEmpty ? const [] : rawTimes.split(','),
      intervalHours: row[ScheduleRulesTable.intervalHours] as int?,
      anchorTime: row[ScheduleRulesTable.anchorTime] as String?,
      graceMinutes: row[ScheduleRulesTable.graceMinutes] as int? ?? 30,
    );
  }
}

