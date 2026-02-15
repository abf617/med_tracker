import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/models/medication.dart';
import '../../state/medication_notifier.dart';
import '../../state/today_notifier.dart';
import 'medication_form_screen.dart';

class MedicationListScreen extends StatelessWidget {
  const MedicationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MedicationNotifier>(
      builder: (context, notifier, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Medications')),
          body: notifier.isLoading
              ? const Center(child: CircularProgressIndicator())
              : notifier.errorMessage != null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Could not load medications.\n${notifier.errorMessage}',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: notifier.load,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    )
              : ListView.builder(
                  itemCount: notifier.medications.length,
                  itemBuilder: (context, index) {
                    final medication = notifier.medications[index];
                    return ListTile(
                      title: Text(medication.medicine),
                      subtitle: Text('${medication.dosageText} • ${medication.startDate.toLocal().toString().split(' ').first} to ${medication.endDate.toLocal().toString().split(' ').first}'),
                      trailing: medication.isActive
                          ? IconButton(
                              icon: const Icon(Icons.archive_outlined),
                              onPressed: () async {
                                await notifier.archiveMedication(medication);
                                if (!context.mounted) return;
                                await context.read<TodayNotifier>().loadToday();
                              },
                            )
                          : const Icon(Icons.archive),
                    );
                  },
                ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () async {
              await Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const MedicationFormScreen(),
              ));
              if (!context.mounted) return;
              await context.read<MedicationNotifier>().load();
              await context.read<TodayNotifier>().loadToday();
            },
            icon: const Icon(Icons.add),
            label: const Text('Add'),
          ),
        );
      },
    );
  }
}

