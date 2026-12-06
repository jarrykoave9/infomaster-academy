import 'package:flutter/material.dart';

import 'assistant_screen.dart';
import 'courses_screen.dart';
import 'exams_screen.dart';
import 'home_screen.dart';
import 'practice_screen.dart';
import 'profile_screen.dart';
import 'stats_screen.dart';

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _index = 0;

  static const _titles = ['Accueil', 'Formations', 'Assistant IA', 'Mes statistiques', 'Mon profil'];

  void goTo(int i) => setState(() => _index = i);

  void _push(Widget page) {
    Navigator.of(context).pop(); // ferme le tiroir
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(goTo: goTo),
      const CoursesScreen(),
      const AssistantScreen(),
      const StatsScreen(),
      const ProfileScreen(),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(children: [
            const ListTile(
              leading: Icon(Icons.school_rounded),
              title: Text('InfoMaster Academy', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.edit_note),
              title: const Text('Exercices'),
              onTap: () => _push(const PracticeScreen()),
            ),
            ListTile(
              leading: const Icon(Icons.fact_check_outlined),
              title: const Text('Examens'),
              onTap: () => _push(const ExamsScreen()),
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Paramètres'),
              onTap: () => _push(const SettingsScreen()),
            ),
          ]),
        ),
      ),
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: goTo,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Formations'),
          NavigationDestination(icon: Icon(Icons.smart_toy_outlined), selectedIcon: Icon(Icons.smart_toy), label: 'Assistant'),
          NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights), label: 'Stats'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
