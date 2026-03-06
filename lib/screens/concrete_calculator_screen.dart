import 'package:flutter/material.dart';

class ConcreteCalculatorScreen extends StatefulWidget {
  const ConcreteCalculatorScreen({super.key});

  @override
  State<ConcreteCalculatorScreen> createState() => _ConcreteCalculatorScreenState();
}

class _ConcreteCalculatorScreenState extends State<ConcreteCalculatorScreen> {
  final _volumeController = TextEditingController(text: '1.0');
  String _selectedGrade = 'M20';
  String _result = 'Enter values and calculate.';

  static const Map<String, List<int>> _nominalMixRatios = {
    'M15': [1, 2, 4],
    'M20': [1, 1, 2],
    'M25': [1, 1, 1],
  };

  void _calculate() {
    final volume = double.tryParse(_volumeController.text.trim());
    if (volume == null || volume <= 0) {
      setState(() => _result = 'Please enter a valid concrete volume in m³.');
      return;
    }

    final ratio = _nominalMixRatios[_selectedGrade]!;
    final totalParts = ratio.reduce((a, b) => a + b);
    const dryVolumeFactor = 1.54;

    final dryVolume = volume * dryVolumeFactor;
    final cementM3 = dryVolume * (ratio[0] / totalParts);
    final sandM3 = dryVolume * (ratio[1] / totalParts);
    final aggM3 = dryVolume * (ratio[2] / totalParts);

    final cementBags = cementM3 / 0.035;
    final waterLiters = cementBags * 25; // Approx for w/c near 0.5 at 50kg bag.

    setState(() {
      _result = 'For ${volume.toStringAsFixed(2)} m³ ($_selectedGrade):\n'
          '• Cement: ${cementBags.toStringAsFixed(1)} bags\n'
          '• Sand: ${sandM3.toStringAsFixed(2)} m³\n'
          '• Aggregate: ${aggM3.toStringAsFixed(2)} m³\n'
          '• Water: ${waterLiters.toStringAsFixed(0)} liters';
    });
  }

  @override
  void dispose() {
    _volumeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Concrete Mix Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownButtonFormField<String>(
              value: _selectedGrade,
              decoration: const InputDecoration(labelText: 'Concrete Grade'),
              items: _nominalMixRatios.keys
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedGrade = value);
                }
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _volumeController,
              decoration: const InputDecoration(
                labelText: 'Concrete volume (m³)',
                border: OutlineInputBorder(),
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _calculate,
              icon: const Icon(Icons.calculate),
              label: const Text('Calculate'),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(_result),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Note: preliminary estimation only; verify with project specifications.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
