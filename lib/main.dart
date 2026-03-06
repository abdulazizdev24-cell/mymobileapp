import 'package:flutter/material.dart';

import 'screens/ai_assistant_screen.dart';
import 'screens/concrete_calculator_screen.dart';
import 'screens/home_screen.dart';
import 'screens/site_checklist_screen.dart';
import 'screens/unit_converter_screen.dart';

void main() {
  runApp(const CivilEngineeringAssistantApp());
}

class CivilEngineeringAssistantApp extends StatelessWidget {
  const CivilEngineeringAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Civil Engineering Assistant',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const MainNavigationShell(),
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _index = 0;

  static final List<Widget> _screens = [
    const HomeScreen(),
    const ConcreteCalculatorScreen(),
    const UnitConverterScreen(),
    const SiteChecklistScreen(),
    const AiAssistantScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (idx) => setState(() => _index = idx),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.calculate_outlined), label: 'Mix'),
          NavigationDestination(icon: Icon(Icons.swap_horiz), label: 'Convert'),
          NavigationDestination(icon: Icon(Icons.fact_check_outlined), label: 'Site'),
          NavigationDestination(icon: Icon(Icons.smart_toy_outlined), label: 'AI'),
        ],
      ),
    );
  }
}
