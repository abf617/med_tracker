import '../models/schedule_rule.dart';

abstract class ScheduleRepository {
  Future<void> upsertRule(ScheduleRule rule);
  Future<ScheduleRule?> getRuleByMedication(int medicationId);
  Future<List<ScheduleRule>> listRules();
}

