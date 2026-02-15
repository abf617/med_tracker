import 'package:codex_med_tracker/features/medications/medication_form_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('medication form renders required fields', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: MedicationFormScreen()));

    expect(find.text('Medicine'), findsOneWidget);
    expect(find.text('Dosage'), findsOneWidget);
    expect(find.text('Save Medication'), findsOneWidget);
  });
}

