import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/models/medication.dart';
import '../../domain/models/schedule_rule.dart';
import '../../state/medication_notifier.dart';
import '../schedule/schedule_editor_screen.dart';

class MedicationFormScreen extends StatefulWidget {
  const MedicationFormScreen({super.key, this.initialMedication});

  final Medication? initialMedication;

  @override
  State<MedicationFormScreen> createState() => _MedicationFormScreenState();
}

class _MedicationFormScreenState extends State<MedicationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _medicineController;
  late final TextEditingController _dosageController;
  late final TextEditingController _instructionsController;
  late DateTime _startDate;
  late DateTime _endDate;
  ScheduleRule _rule = ScheduleRule(medicationId: -1, mode: ScheduleMode.fixedTimes, timesOfDay: const ['08:00']);

  @override
  void initState() {
    super.initState();
    _medicineController = TextEditingController(text: widget.initialMedication?.medicine ?? '');
    _dosageController = TextEditingController(text: widget.initialMedication?.dosageText ?? '');
    _instructionsController = TextEditingController(text: widget.initialMedication?.instructions ?? '');
    _startDate = widget.initialMedication?.startDate ?? DateTime.now();
    _endDate = widget.initialMedication?.endDate ?? DateTime.now().add(const Duration(days: 30));
  }

  @override
  void dispose() {
    _medicineController.dispose();
    _dosageController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initialMedication != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Medication' : 'New Medication')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _medicineController,
                decoration: const InputDecoration(labelText: 'Medicine'),
                validator: (value) => (value == null || value.trim().isEmpty) ? 'Medicine is required' : null,
              ),
              TextFormField(
                controller: _dosageController,
                decoration: const InputDecoration(labelText: 'Dosage'),
                validator: (value) => (value == null || value.trim().isEmpty) ? 'Dosage is required' : null,
              ),
              TextFormField(
                controller: _instructionsController,
                decoration: const InputDecoration(labelText: 'Instructions (optional)'),
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Start date'),
                subtitle: Text(_startDate.toIso8601String().split('T').first),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                    initialDate: _startDate,
                  );
                  if (picked != null) setState(() => _startDate = picked);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('End date'),
                subtitle: Text(_endDate.toIso8601String().split('T').first),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                    initialDate: _endDate,
                  );
                  if (picked != null) setState(() => _endDate = picked);
                },
              ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Schedule'),
                subtitle: Text(_describeRule(_rule)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  final result = await Navigator.of(context).push<ScheduleRule>(
                    MaterialPageRoute(builder: (_) => ScheduleEditorScreen(initialRule: _rule)),
                  );
                  if (result != null) {
                    setState(() => _rule = result);
                  }
                },
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  if (_endDate.isBefore(_startDate)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('End date must be after start date')),
                    );
                    return;
                  }

                  final medication = Medication(
                    id: widget.initialMedication?.id,
                    medicine: _medicineController.text.trim(),
                    dosageText: _dosageController.text.trim(),
                    instructions: _instructionsController.text.trim().isEmpty ? null : _instructionsController.text.trim(),
                    startDate: _startDate,
                    endDate: _endDate,
                    isActive: true,
                  );

                  final medId = medication.id ?? -1;
                  final rule = ScheduleRule(
                    medicationId: medId,
                    mode: _rule.mode,
                    timesOfDay: _rule.timesOfDay,
                    intervalHours: _rule.intervalHours,
                    anchorTime: _rule.anchorTime,
                    graceMinutes: _rule.graceMinutes,
                  );

                  await context.read<MedicationNotifier>().saveMedication(medication, rule);
                  if (!context.mounted) return;
                  Navigator.of(context).pop();
                },
                child: const Text('Save Medication'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _describeRule(ScheduleRule rule) {
    if (rule.mode == ScheduleMode.fixedTimes) {
      return 'Fixed times: ${rule.timesOfDay.join(', ')}';
    }
    return 'Interval: every ${rule.intervalHours ?? 0}h from ${rule.anchorTime ?? '--:--'}';
  }
}

