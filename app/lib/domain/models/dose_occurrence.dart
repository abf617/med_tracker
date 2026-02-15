class DoseOccurrence {
  DoseOccurrence({
    required this.medicationId,
    required this.scheduledAt,
    required this.windowStart,
    required this.windowEnd,
  });

  final int medicationId;
  final DateTime scheduledAt;
  final DateTime windowStart;
  final DateTime windowEnd;
}

