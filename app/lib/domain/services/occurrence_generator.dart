import '../models/dose_occurrence.dart';
import '../models/schedule_rule.dart';

class OccurrenceGenerator {
  List<DoseOccurrence> forDay({required DateTime day, required ScheduleRule rule}) {
    final start = DateTime(day.year, day.month, day.day);
    final end = start.add(const Duration(days: 1));

    switch (rule.mode) {
      case ScheduleMode.fixedTimes:
        return rule.timesOfDay.map((time) {
          final parts = time.split(':');
          final hour = int.parse(parts[0]);
          final minute = int.parse(parts[1]);
          final scheduledAt = DateTime(day.year, day.month, day.day, hour, minute);
          return DoseOccurrence(
            medicationId: rule.medicationId,
            scheduledAt: scheduledAt,
            windowStart: scheduledAt.subtract(Duration(minutes: rule.graceMinutes)),
            windowEnd: scheduledAt.add(Duration(minutes: rule.graceMinutes)),
          );
        }).toList()
          ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
      case ScheduleMode.intervalHours:
        final occurrences = <DoseOccurrence>[];
        if (rule.intervalHours == null || rule.anchorTime == null) return occurrences;
        final timeParts = rule.anchorTime!.split(':');
        var cursor = DateTime(day.year, day.month, day.day, int.parse(timeParts[0]), int.parse(timeParts[1]));
        while (cursor.isBefore(start)) {
          cursor = cursor.add(Duration(hours: rule.intervalHours!));
        }
        while (cursor.isBefore(end)) {
          occurrences.add(
            DoseOccurrence(
              medicationId: rule.medicationId,
              scheduledAt: cursor,
              windowStart: cursor.subtract(Duration(minutes: rule.graceMinutes)),
              windowEnd: cursor.add(Duration(minutes: rule.graceMinutes)),
            ),
          );
          cursor = cursor.add(Duration(hours: rule.intervalHours!));
        }
        return occurrences;
    }
  }
}

