import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/services/adherence_service.dart';
import '../../state/today_notifier.dart';

class TodayDosesScreen extends StatelessWidget {
  const TodayDosesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TodayNotifier>(
      builder: (context, notifier, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Today Doses'),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: notifier.loadToday,
              ),
            ],
          ),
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
                              'Could not load today doses.\n${notifier.errorMessage}',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: notifier.loadToday,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    )
              : ListView.builder(
                  itemCount: notifier.items.length,
                  itemBuilder: (context, index) {
                    final item = notifier.items[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        title: Text('${item.medication.medicine} (${item.medication.dosageText})'),
                        subtitle: Text('Scheduled ${item.view.occurrence.scheduledAt.toLocal().toString().substring(11, 16)}'),
                        leading: _stateChip(item.view.state),
                        trailing: Wrap(
                          spacing: 4,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.check_circle, color: Colors.green),
                              onPressed: () => notifier.markTaken(item),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.orange),
                              onPressed: () => notifier.markSkipped(item),
                            ),
                            IconButton(
                              icon: const Icon(Icons.undo),
                              onPressed: () => notifier.undo(item),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }

  Widget _stateChip(DoseState state) {
    switch (state) {
      case DoseState.completed:
        return const Chip(label: Text('Taken'), backgroundColor: Color(0xFFC8E6C9));
      case DoseState.skipped:
        return const Chip(label: Text('Skipped'), backgroundColor: Color(0xFFFFE0B2));
      case DoseState.overdue:
        return const Chip(label: Text('Overdue'), backgroundColor: Color(0xFFFFCDD2));
      case DoseState.due:
        return const Chip(label: Text('Due'), backgroundColor: Color(0xFFBBDEFB));
    }
  }
}

