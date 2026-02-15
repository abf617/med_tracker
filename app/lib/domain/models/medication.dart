class Medication {
  Medication({
    this.id,
    required this.medicine,
    required this.dosageText,
    this.instructions,
    required this.startDate,
    required this.endDate,
    this.isActive = true,
  });

  final int? id;
  final String medicine;
  final String dosageText;
  final String? instructions;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;

  Medication copyWith({
    int? id,
    String? medicine,
    String? dosageText,
    String? instructions,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
  }) {
    return Medication(
      id: id ?? this.id,
      medicine: medicine ?? this.medicine,
      dosageText: dosageText ?? this.dosageText,
      instructions: instructions ?? this.instructions,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
    );
  }
}

