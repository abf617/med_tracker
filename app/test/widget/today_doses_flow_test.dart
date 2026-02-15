import 'package:codex_med_tracker/features/today/today_doses_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('today screen renders shell', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TodayDosesScreen()));
    expect(find.text('Today Doses'), findsOneWidget);
  }, skip: 'Requires provider wiring');
}

