import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api.dart';
import '../state/app_state.dart';
import '../widgets/async_view.dart';
import 'courses_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthState>();
    final api = context.read<Api>();
    final user = auth.user!;
    return AsyncView<List<dynamic>>(
      load: () async => await api.get('/favorites') as List<dynamic>,
      builder: (context, favorites, reload) => ListView(padding: const EdgeInsets.all(16), children: [
        Center(
          child: CircleAvatar(
            radius: 36,
            child: Text(('${user['display_name']}'.isNotEmpty ? '${user['display_name']}'[0] : '?').toUpperCase(),
                style: const TextStyle(fontSize: 28)),
          ),
        ),
        const SizedBox(height: 8),
        Center(child: Text('${user['display_name']}', style: Theme.of(context).textTheme.titleLarge)),
        Center(child: Text('${user['email']}')),
        const SizedBox(height: 8),
        Center(child: Chip(label: Text('Niveau ${levelLabel(user['level']).toLowerCase()} · ${user['points']} points'))),
        const SizedBox(height: 16),
        Text('Mes favoris', style: Theme.of(context).textTheme.titleMedium),
        if (favorites.isEmpty) const Padding(padding: EdgeInsets.all(8), child: Text('Aucun favori pour le moment.')),
        for (final f in favorites)
          Card(
            child: ListTile(
              leading: const Icon(Icons.bookmark),
              title: Text('${f['title']}'),
              subtitle: Text(levelLabel(f['level'])),
              onTap: () => Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => CourseDetailScreen(courseId: '${f['id']}')))
                  .then((_) => reload()),
            ),
          ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          icon: const Icon(Icons.logout),
          label: const Text('Se déconnecter'),
          onPressed: auth.logout,
        ),
      ]),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text('Apparence', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<ThemeMode>(
          segments: const [
            ButtonSegment(value: ThemeMode.light, label: Text('Clair'), icon: Icon(Icons.light_mode)),
            ButtonSegment(value: ThemeMode.dark, label: Text('Sombre'), icon: Icon(Icons.dark_mode)),
            ButtonSegment(value: ThemeMode.system, label: Text('Auto'), icon: Icon(Icons.brightness_auto)),
          ],
          selected: {theme.mode},
          onSelectionChanged: (s) => theme.set(s.first),
        ),
      ]),
    );
  }
}
