import 'package:flutter/foundation.dart';

import '../domain/models/dose_log.dart';
import '../domain/models/medication.dart';
import '../domain/models/schedule_rule.dart';
import '../domain/repositories/dose_log_repository.dart';
import '../domain/repositories/medication_repository.dart';
import '../domain/repositories/schedule_repository.dart';
import '../domain/services/adherence_service.dart';
import '../domain/services/notification_scheduler.dart';

class TodayDoseItem {
  TodayDoseItem({
    required this.medication,
    required this.view,
  });

  final Medication medication;
  final DoseStateView view;
}

class TodayNotifier extends ChangeNotifier {
  TodayNotifier({
    required MedicationRepository medicationRepository,
    required ScheduleRepository scheduleRepository,
    required DoseLogRepository doseLogRepository,
    required AdherenceService adherenceService,
    required NotificationScheduler notificationScheduler,
  })  : _medicationRepository = medicationRepository,
        _scheduleRepository = scheduleRepository,
        _doseLogRepository = doseLogRepository,
        _adherenceService = adherenceService,
        _notificationScheduler = notificationScheduler;

  final MedicationRepository _medicationRepository;
  final ScheduleRepository _scheduleRepository;
  final DoseLogRepository _doseLogRepository;
  final AdherenceService _adherenceService;
  final NotificationScheduler _notificationScheduler;

  bool isLoading = false;
  List<TodayDoseItem> items = const [];
  String? errorMessage;

  Future<void> loadToday() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _notificationScheduler.initialize();
      final medications = await _medicationRepository.listActive();
      final medMap = {for (final med in medications) med.id: med};
      final rules = await _scheduleRepository.listRules();
      final now = DateTime.now();
      final start = DateTime(now.year, now.month, now.day);
      final end = start.add(const Duration(days: 1)).subtract(const Duration(milliseconds: 1));
      final logs = await _doseLogRepository.listByDateRange(start, end);

      final views = _adherenceService.buildDailyState(
        day: now,
        rules: rules.where((rule) => medMap.containsKey(rule.medicationId)).toList(),
        logs: logs,
        now: now,
      );

      items = views
          .where((view) => medMap[view.occurrence.medicationId] != null)
          .map((view) => TodayDoseItem(
                medication: medMap[view.occurrence.medicationId]!,
                view: view,
              ))
          .toList();
    } catch (error, stackTrace) {
      errorMessage = error.toString();
      debugPrintStack(stackTrace: stackTrace, label: 'TodayNotifier.loadToday failed');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> markTaken(TodayDoseItem item) async {
    await _doseLogRepository.markTaken(
      medicationId: item.medication.id!,
      scheduledAt: item.view.occurrence.scheduledAt,
    );
    await loadToday();
  }

  Future<void> markSkipped(TodayDoseItem item) async {
    await _doseLogRepository.markSkipped(
      medicationId: item.medication.id!,
      scheduledAt: item.view.occurrence.scheduledAt,
      note: 'Skipped by user',
    );
    await loadToday();
  }

  Future<void> undo(TodayDoseItem item) async {
    final log = item.view.log;
    if (log == null || log.takenAt == null) return;
    if (DateTime.now().difference(log.takenAt!).inMinutes > 5) return;

    await _doseLogRepository.undoTaken(
      medicationId: item.medication.id!,
      scheduledAt: item.view.occurrence.scheduledAt,
    );
    await loadToday();
  }
}

