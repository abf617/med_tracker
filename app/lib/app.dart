import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/db/app_database.dart';
import 'data/repositories/dose_log_repository_impl.dart';
import 'data/repositories/medication_repository_impl.dart';
import 'data/repositories/schedule_repository_impl.dart';
import 'domain/services/adherence_service.dart';
import 'domain/services/notification_scheduler.dart';
import 'domain/services/occurrence_generator.dart';
import 'features/history/history_screen.dart';
import 'features/medications/medication_list_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/today/today_doses_screen.dart';
import 'state/history_notifier.dart';
import 'state/medication_notifier.dart';
import 'state/today_notifier.dart';

class MedicationApp extends StatelessWidget {
  const MedicationApp({super.key});

  @override
  Widget build(BuildContext context) {
    final db = AppDatabase();
    final medsRepo = MedicationRepositoryImpl(db);
    final rulesRepo = ScheduleRepositoryImpl(db);
    final logsRepo = DoseLogRepositoryImpl(db);
    final occurrenceGenerator = OccurrenceGenerator();
    final adherenceService = AdherenceService(occurrenceGenerator);
    final notifications = NotificationScheduler();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => MedicationNotifier(
            medicationRepository: medsRepo,
            scheduleRepository: rulesRepo,
            notificationScheduler: notifications,
          )..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => TodayNotifier(
            medicationRepository: medsRepo,
            scheduleRepository: rulesRepo,
            doseLogRepository: logsRepo,
            adherenceService: adherenceService,
            notificationScheduler: notifications,
          )..loadToday(),
        ),
        ChangeNotifierProvider(
          create: (_) => HistoryNotifier(doseLogRepository: logsRepo)..load(),
        ),
      ],
      child: MaterialApp(
        title: 'Medication Tracker',
        theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
        home: const _HomeShell(),
      ),
    );
  }
}

class _HomeShell extends StatefulWidget {
  const _HomeShell();

  @override
  State<_HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<_HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    const screens = [
      TodayDosesScreen(),
      MedicationListScreen(),
      HistoryScreen(),
      SettingsScreen(),
    ];

    return Scaffold(
      body: screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.today), label: 'Today'),
          NavigationDestination(icon: Icon(Icons.medication), label: 'Meds'),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
        onDestinationSelected: (value) => setState(() => _index = value),
      ),
    );
  }
}

