import 'package:flutter/material.dart';

import '../services/conversion_service.dart';

class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen> {
  String _category = 'Length';
  String _fromUnit = 'm';
  String _toUnit = 'ft';
  final _inputController = TextEditingController(text: '1');
  String _output = '0';

  List<String> get _units => ConversionService.factors[_category]!.keys.toList();

  void _syncUnitsForCategory() {
    final units = _units;
    _fromUnit = units.first;
    _toUnit = units.length > 1 ? units[1] : units.first;
  }

  void _convert() {
    final value = double.tryParse(_inputController.text.trim());
    if (value == null) {
      setState(() => _output = 'Invalid input');
      return;
    }

    final result = ConversionService.convert(
      category: _category,
      from: _fromUnit,
      to: _toUnit,
      value: value,
    );
    setState(() => _output = result.toStringAsFixed(4));
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ConversionService.factors.keys.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Civil Unit Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _category = value;
                  _syncUnitsForCategory();
                });
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _fromUnit,
                    decoration: const InputDecoration(labelText: 'From'),
                    items: _units
                        .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _fromUnit = value);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _toUnit,
                    decoration: const InputDecoration(labelText: 'To'),
                    items: _units
                        .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _toUnit = value);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _inputController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Value',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _convert,
              child: const Text('Convert'),
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                title: const Text('Result'),
                subtitle: Text('$_output $_toUnit'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
