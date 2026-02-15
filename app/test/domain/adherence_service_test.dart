import 'package:codex_med_tracker/domain/models/dose_log.dart';
import 'package:codex_med_tracker/domain/models/schedule_rule.dart';
import 'package:codex_med_tracker/domain/services/adherence_service.dart';
import 'package:codex_med_tracker/domain/services/occurrence_generator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('classifies taken doses as completed', () {
    final service = AdherenceService(OccurrenceGenerator());
    final day = DateTime(2026, 1, 1, 10);
    final rule = ScheduleRule(
      medicationId: 42,
      mode: ScheduleMode.fixedTimes,
      timesOfDay: const ['08:00'],
      graceMinutes: 30,
    );

    final log = DoseLog(
      medicationId: 42,
      scheduledAt: DateTime(2026, 1, 1, 8),
      takenAt: DateTime(2026, 1, 1, 8, 5),
      status: DoseStatus.taken,
    );

    final output = service.buildDailyState(day: day, rules: [rule], logs: [log], now: day);

    expect(output.length, 1);
    expect(output.first.state, DoseState.completed);
  });
}

