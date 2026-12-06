import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api.dart';
import '../state/app_state.dart';
import '../widgets/async_view.dart';
import 'courses_screen.dart';
import 'lesson_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.goTo});
  final void Function(int) goTo;

  @override
  Widget build(BuildContext context) {
    final api = context.read<Api>();
    final user = context.watch<AuthState>().user;
    return AsyncView<List<dynamic>>(
      load: () async => Future.wait([
        api.get('/stats/overview'),
        api.get('/progress/resume'),
        api.get('/courses'),
      ]),
      builder: (context, data, reload) {
        final stats = Map<String, dynamic>.from(data[0] as Map);
        final resume = List<Map<String, dynamic>>.from(data[1] as List);
        final courses = List<Map<String, dynamic>>.from(data[2] as List);
        final done = (stats['lessons_completed'] as num).toInt();
        final total = (stats['lessons_total'] as num).toInt();
        final recommended = courses.where((c) => (c['lessons_done'] as num) == 0 && (c['lessons_total'] as num) > 0).take(3).toList();

        return RefreshIndicator(
          onRefresh: reload,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            Text('Bienvenue sur InfoMaster Academy,',
                style: Theme.of(context).textTheme.bodyLarge),
            Text('${user?['display_name'] ?? ''}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SearchBar(
              hintText: 'Rechercher une formation',
              leading: const Icon(Icons.search),
              onSubmitted: (q) => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => Scaffold(
                  appBar: AppBar(title: const Text('Recherche')),
                  body: CoursesScreen(initialQuery: q),
                )),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Progression générale', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: total == 0 ? 0 : done / total, minHeight: 8),
                  const SizedBox(height: 6),
                  Text('$done chapitre(s) terminé(s) sur $total disponible(s) · ${stats['points']} points · niveau ${_level(stats['level'])}'),
                ]),
              ),
            ),
            const SizedBox(height: 8),
            Text('Reprendre', style: Theme.of(context).textTheme.titleMedium),
            if (resume.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text('Vous n\'avez pas encore commencé de chapitre.'),
              ),
            for (final r in resume)
              Card(
                child: ListTile(
                  leading: Icon(r['status'] == 'completed' ? Icons.check_circle : Icons.play_circle_outline),
                  title: Text('${r['title']}'),
                  subtitle: Text('${r['course_title']}'),
                  onTap: () => Navigator.of(context)
                      .push(MaterialPageRoute(builder: (_) => LessonScreen(lessonId: '${r['lesson_id']}')))
                      .then((_) => reload()),
                ),
              ),
            const SizedBox(height: 8),
            Text('Catégories', style: Theme.of(context).textTheme.titleMedium),
            Wrap(spacing: 8, children: [
              for (final c in courses)
                ActionChip(
                  label: Text('${c['title']}'),
                  onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => CourseDetailScreen(courseId: '${c['id']}'))),
                ),
            ]),
            if (recommended.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Recommandé pour vous', style: Theme.of(context).textTheme.titleMedium),
              for (final c in recommended)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.lightbulb_outline),
                    title: Text('${c['title']}'),
                    subtitle: Text('${c['description']}'),
                    onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => CourseDetailScreen(courseId: '${c['id']}'))),
                  ),
                ),
            ],
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => goTo(2),
              icon: const Icon(Icons.smart_toy),
              label: const Text('Contacter Mon professeur informatique'),
            ),
          ]),
        );
      },
    );
  }
}

String _level(dynamic l) => switch (l) {
      'intermediate' => 'intermédiaire',
      'advanced' => 'avancé',
      _ => 'débutant',
    };
