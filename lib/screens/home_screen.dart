import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = [
      const _FeatureCard(
        title: 'Concrete Mix Calculator',
        subtitle: 'Estimate cement, sand, aggregate and water from grade + volume.',
        icon: Icons.calculate,
      ),
      const _FeatureCard(
        title: 'Unit Converter',
        subtitle: 'Convert between civil units like MPa, kN, m³ and ft³.',
        icon: Icons.swap_horiz,
      ),
      const _FeatureCard(
        title: 'Site Checklist',
        subtitle: 'Capture weather, labor, safety and material checks.',
        icon: Icons.fact_check,
      ),
      const _FeatureCard(
        title: 'AI Assistant',
        subtitle: 'Ask method, estimation and site process questions.',
        icon: Icons.smart_toy,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Civil Engineering Assistant')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Starter Dashboard',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Use the bottom tabs to access MVP modules.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          ...cards,
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _FeatureCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}
