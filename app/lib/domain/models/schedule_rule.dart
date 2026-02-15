enum ScheduleMode { fixedTimes, intervalHours }

class ScheduleRule {
  ScheduleRule({
    this.id,
    required this.medicationId,
    required this.mode,
    this.timesOfDay = const [],
    this.intervalHours,
    this.anchorTime,
    this.graceMinutes = 30,
  });

  final int? id;
  final int medicationId;
  final ScheduleMode mode;
  final List<String> timesOfDay;
  final int? intervalHours;
  final String? anchorTime;
  final int graceMinutes;
}

