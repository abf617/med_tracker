import 'package:codex_med_tracker/domain/models/schedule_rule.dart';
import 'package:codex_med_tracker/domain/services/occurrence_generator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('generates fixed times for a day', () {
    final generator = OccurrenceGenerator();
    final rule = ScheduleRule(
      medicationId: 1,
      mode: ScheduleMode.fixedTimes,
      timesOfDay: const ['08:00', '20:00'],
      graceMinutes: 30,
    );

    final values = generator.forDay(day: DateTime(2026, 1, 1), rule: rule);

    expect(values.length, 2);
    expect(values.first.scheduledAt.hour, 8);
    expect(values.last.scheduledAt.hour, 20);
  });

  test('generates interval times for a day', () {
    final generator = OccurrenceGenerator();
    final rule = ScheduleRule(
      medicationId: 1,
      mode: ScheduleMode.intervalHours,
      intervalHours: 8,
      anchorTime: '06:00',
      graceMinutes: 30,
    );

    final values = generator.forDay(day: DateTime(2026, 1, 1), rule: rule);

    expect(values.length, 3);
    expect(values[0].scheduledAt.hour, 6);
    expect(values[1].scheduledAt.hour, 14);
    expect(values[2].scheduledAt.hour, 22);
  });
}

