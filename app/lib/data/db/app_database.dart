import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'tables/dose_logs_table.dart';
import 'tables/medications_table.dart';
import 'tables/schedule_rules_table.dart';

class AppDatabase {
  static Database? _db;
  static bool _factoryConfigured = false;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _configureDatabaseFactory();
    final path = join(await getDatabasesPath(), 'medication_tracker.db');
    _db = await openDatabase(path, version: 1, onCreate: _onCreate);
    return _db!;
  }

  void _configureDatabaseFactory() {
    if (_factoryConfigured || kIsWeb) return;
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }
    _factoryConfigured = true;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE ${MedicationsTable.name}(
        ${MedicationsTable.id} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${MedicationsTable.medicine} TEXT NOT NULL,
        ${MedicationsTable.dosageText} TEXT NOT NULL,
        ${MedicationsTable.instructions} TEXT,
        ${MedicationsTable.startDate} TEXT NOT NULL,
        ${MedicationsTable.endDate} TEXT NOT NULL,
        ${MedicationsTable.isActive} INTEGER NOT NULL DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE TABLE ${ScheduleRulesTable.name}(
        ${ScheduleRulesTable.id} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${ScheduleRulesTable.medicationId} INTEGER NOT NULL,
        ${ScheduleRulesTable.mode} TEXT NOT NULL,
        ${ScheduleRulesTable.timesOfDay} TEXT,
        ${ScheduleRulesTable.intervalHours} INTEGER,
        ${ScheduleRulesTable.anchorTime} TEXT,
        ${ScheduleRulesTable.graceMinutes} INTEGER NOT NULL DEFAULT 30,
        FOREIGN KEY(${ScheduleRulesTable.medicationId}) REFERENCES ${MedicationsTable.name}(${MedicationsTable.id})
      )
    ''');

    await db.execute('''
      CREATE TABLE ${DoseLogsTable.name}(
        ${DoseLogsTable.id} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${DoseLogsTable.medicationId} INTEGER NOT NULL,
        ${DoseLogsTable.scheduledAt} TEXT NOT NULL,
        ${DoseLogsTable.takenAt} TEXT,
        ${DoseLogsTable.status} TEXT NOT NULL,
        ${DoseLogsTable.note} TEXT,
        FOREIGN KEY(${DoseLogsTable.medicationId}) REFERENCES ${MedicationsTable.name}(${MedicationsTable.id})
      )
    ''');
  }
}
