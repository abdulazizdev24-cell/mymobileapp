import 'package:flutter/material.dart';

class SiteChecklistScreen extends StatefulWidget {
  const SiteChecklistScreen({super.key});

  @override
  State<SiteChecklistScreen> createState() => _SiteChecklistScreenState();
}

class _SiteChecklistScreenState extends State<SiteChecklistScreen> {
  bool safetyBriefing = false;
  bool ppeCompliant = false;
  bool materialsVerified = false;
  bool weatherLogged = false;
  final _laborController = TextEditingController();
  final _notesController = TextEditingController();
  String _status = 'Fill checklist and save report.';

  void _save() {
    final completed = [safetyBriefing, ppeCompliant, materialsVerified, weatherLogged]
        .where((x) => x)
        .length;

    setState(() {
      _status = 'Report saved (local stub):\n'
          '• Checks complete: $completed/4\n'
          '• Labor count: ${_laborController.text.trim().isEmpty ? 'N/A' : _laborController.text.trim()}\n'
          '• Notes length: ${_notesController.text.trim().length} chars';
    });
  }

  @override
  void dispose() {
    _laborController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Site Checklist')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CheckboxListTile(
            value: safetyBriefing,
            onChanged: (v) => setState(() => safetyBriefing = v ?? false),
            title: const Text('Safety briefing completed'),
          ),
          CheckboxListTile(
            value: ppeCompliant,
            onChanged: (v) => setState(() => ppeCompliant = v ?? false),
            title: const Text('PPE compliance checked'),
          ),
          CheckboxListTile(
            value: materialsVerified,
            onChanged: (v) => setState(() => materialsVerified = v ?? false),
            title: const Text('Materials verified on arrival'),
          ),
          CheckboxListTile(
            value: weatherLogged,
            onChanged: (v) => setState(() => weatherLogged = v ?? false),
            title: const Text('Weather conditions logged'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _laborController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Labor count',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notesController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Site notes',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.save),
            label: const Text('Save report'),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(_status),
            ),
          ),
        ],
      ),
    );
  }
}
