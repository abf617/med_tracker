import 'package:flutter/foundation.dart';

import '../domain/models/medication.dart';
import '../domain/models/schedule_rule.dart';
import '../domain/repositories/medication_repository.dart';
import '../domain/repositories/schedule_repository.dart';
import '../domain/services/notification_scheduler.dart';

class MedicationNotifier extends ChangeNotifier {
  MedicationNotifier({
    required MedicationRepository medicationRepository,
    required ScheduleRepository scheduleRepository,
    required NotificationScheduler notificationScheduler,
  })  : _medicationRepository = medicationRepository,
        _scheduleRepository = scheduleRepository,
        _notificationScheduler = notificationScheduler;

  final MedicationRepository _medicationRepository;
  final ScheduleRepository _scheduleRepository;
  final NotificationScheduler _notificationScheduler;

  List<Medication> medications = const [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> load() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      medications = await _medicationRepository.listAll();
    } catch (error, stackTrace) {
      errorMessage = error.toString();
      debugPrintStack(stackTrace: stackTrace, label: 'MedicationNotifier.load failed');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> saveMedication(Medication medication, ScheduleRule rule) async {
    if (medication.id == null) {
      final id = await _medicationRepository.create(medication);
      final createdRule = ScheduleRule(
        medicationId: id,
        mode: rule.mode,
        timesOfDay: rule.timesOfDay,
        intervalHours: rule.intervalHours,
        anchorTime: rule.anchorTime,
        graceMinutes: rule.graceMinutes,
      );
      await _scheduleRepository.upsertRule(createdRule);
      await _notificationScheduler.rescheduleForMedication(medication.copyWith(id: id), createdRule);
    } else {
      await _medicationRepository.update(medication);
      await _scheduleRepository.upsertRule(rule);
      await _notificationScheduler.rescheduleForMedication(medication, rule);
    }

    await load();
  }

  Future<void> archiveMedication(Medication medication) async {
    if (medication.id == null) return;
    await _medicationRepository.archive(medication.id!);
    await _notificationScheduler.cancelForMedication(medication.id!);
    await load();
  }
}

