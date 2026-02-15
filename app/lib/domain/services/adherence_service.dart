import '../models/dose_log.dart';
import '../models/dose_occurrence.dart';
import '../models/schedule_rule.dart';
import 'occurrence_generator.dart';

enum DoseState { due, overdue, completed, skipped }

class DoseStateView {
  DoseStateView({required this.occurrence, required this.state, this.log});

  final DoseOccurrence occurrence;
  final DoseState state;
  final DoseLog? log;
}

class AdherenceService {
  AdherenceService(this._generator);

  final OccurrenceGenerator _generator;

  List<DoseStateView> buildDailyState({
    required DateTime day,
    required List<ScheduleRule> rules,
    required List<DoseLog> logs,
    required DateTime now,
  }) {
    final byKey = {
      for (final log in logs) '${log.medicationId}:${log.scheduledAt.toIso8601String()}': log,
    };
    final output = <DoseStateView>[];

    for (final rule in rules) {
      final occurrences = _generator.forDay(day: day, rule: rule);
      for (final occurrence in occurrences) {
        final key = '${occurrence.medicationId}:${occurrence.scheduledAt.toIso8601String()}';
        final log = byKey[key];
        if (log != null) {
          output.add(DoseStateView(
            occurrence: occurrence,
            state: log.status == DoseStatus.taken ? DoseState.completed : DoseState.skipped,
            log: log,
          ));
          continue;
        }

        final state = now.isAfter(occurrence.windowEnd) ? DoseState.overdue : DoseState.due;
        output.add(DoseStateView(occurrence: occurrence, state: state));
      }
    }

    output.sort((a, b) => a.occurrence.scheduledAt.compareTo(b.occurrence.scheduledAt));
    return output;
  }
}

