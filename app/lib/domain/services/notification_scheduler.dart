import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../models/medication.dart';
import '../models/schedule_rule.dart';

class NotificationScheduler {
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidSettings);
    try {
      await _plugin.initialize(settings);
      _initialized = true;
    } catch (_) {
      _initialized = false;
    }
  }

  Future<void> rescheduleForMedication(Medication medication, ScheduleRule? rule) async {
    await initialize();
    if (!_initialized || rule == null) return;

    if (rule.mode == ScheduleMode.fixedTimes) {
      var idSeed = medication.id ?? 0;
      for (final time in rule.timesOfDay) {
        idSeed += 1;
        await _plugin.show(
          idSeed,
          'Medication reminder',
          '${medication.medicine} ${medication.dosageText} at $time',
          const NotificationDetails(
            android: AndroidNotificationDetails('meds', 'Medication Reminders'),
          ),
        );
      }
    }
  }

  Future<void> cancelForMedication(int medicationId) async {
    await initialize();
    if (!_initialized) return;
    await _plugin.cancel(medicationId);
  }
}

