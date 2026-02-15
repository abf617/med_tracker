enum DoseStatus { taken, skipped }

class DoseLog {
  DoseLog({
    this.id,
    required this.medicationId,
    required this.scheduledAt,
    this.takenAt,
    required this.status,
    this.note,
  });

  final int? id;
  final int medicationId;
  final DateTime scheduledAt;
  final DateTime? takenAt;
  final DoseStatus status;
  final String? note;
}

