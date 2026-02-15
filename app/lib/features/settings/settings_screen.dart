import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Codex Intro', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Use just demo-codex (or scripts/demo-codex.ps1) to walk through skills, agents, and commands included in this repo.'),
            SizedBox(height: 16),
            Text('Notifications are local reminders. Keep app permissions enabled to receive alerts.'),
          ],
        ),
      ),
    );
  }
}

