import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/models/dose_log.dart';
import '../../state/history_notifier.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HistoryNotifier>(
      builder: (context, notifier, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('History'),
            actions: [
              IconButton(icon: const Icon(Icons.refresh), onPressed: () => notifier.load()),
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
                              'Could not load history.\n${notifier.errorMessage}',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () => notifier.load(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    )
              : ListView.builder(
                  itemCount: notifier.logs.length,
                  itemBuilder: (context, index) {
                    final log = notifier.logs[index];
                    return ListTile(
                      leading: Icon(log.status == DoseStatus.taken ? Icons.check : Icons.remove_circle_outline),
                      title: Text('Medication #${log.medicationId} • ${log.status.name}'),
                      subtitle: Text('Scheduled ${log.scheduledAt.toLocal()}'),
                    );
                  },
                ),
        );
      },
    );
  }
}

