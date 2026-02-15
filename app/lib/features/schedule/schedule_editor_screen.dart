import 'package:flutter/material.dart';

import '../../domain/models/schedule_rule.dart';

class ScheduleEditorScreen extends StatefulWidget {
  const ScheduleEditorScreen({super.key, required this.initialRule});

  final ScheduleRule initialRule;

  @override
  State<ScheduleEditorScreen> createState() => _ScheduleEditorScreenState();
}

class _ScheduleEditorScreenState extends State<ScheduleEditorScreen> {
  late ScheduleMode _mode;
  late final TextEditingController _timesController;
  late final TextEditingController _intervalController;
  late final TextEditingController _anchorController;
  late final TextEditingController _graceController;

  @override
  void initState() {
    super.initState();
    _mode = widget.initialRule.mode;
    _timesController = TextEditingController(text: widget.initialRule.timesOfDay.join(','));
    _intervalController = TextEditingController(text: '${widget.initialRule.intervalHours ?? 8}');
    _anchorController = TextEditingController(text: widget.initialRule.anchorTime ?? '08:00');
    _graceController = TextEditingController(text: '${widget.initialRule.graceMinutes}');
  }

  @override
  void dispose() {
    _timesController.dispose();
    _intervalController.dispose();
    _anchorController.dispose();
    _graceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Schedule Editor')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SegmentedButton<ScheduleMode>(
              segments: const [
                ButtonSegment(value: ScheduleMode.fixedTimes, label: Text('Fixed Times')),
                ButtonSegment(value: ScheduleMode.intervalHours, label: Text('Interval')),
              ],
              selected: {_mode},
              onSelectionChanged: (values) => setState(() => _mode = values.first),
            ),
            const SizedBox(height: 16),
            if (_mode == ScheduleMode.fixedTimes)
              TextField(
                controller: _timesController,
                decoration: const InputDecoration(
                  labelText: 'Times (comma-separated HH:mm)',
                  hintText: '08:00,20:00',
                ),
              ),
            if (_mode == ScheduleMode.intervalHours) ...[
              TextField(
                controller: _intervalController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Interval Hours'),
              ),
              TextField(
                controller: _anchorController,
                decoration: const InputDecoration(labelText: 'Anchor Time (HH:mm)'),
              ),
            ],
            TextField(
              controller: _graceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Grace Minutes'),
            ),
            const Spacer(),
            FilledButton(
              onPressed: () {
                final times = _timesController.text
                    .split(',')
                    .map((e) => e.trim())
                    .where((e) => e.isNotEmpty)
                    .toList();
                final rule = ScheduleRule(
                  medicationId: widget.initialRule.medicationId,
                  mode: _mode,
                  timesOfDay: times,
                  intervalHours: int.tryParse(_intervalController.text.trim()),
                  anchorTime: _anchorController.text.trim(),
                  graceMinutes: int.tryParse(_graceController.text.trim()) ?? 30,
                );
                Navigator.of(context).pop(rule);
              },
              child: const Text('Save Schedule'),
            ),
          ],
        ),
      ),
    );
  }
}

