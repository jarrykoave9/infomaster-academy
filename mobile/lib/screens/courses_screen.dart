import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api.dart';
import '../widgets/async_view.dart';
import 'lesson_screen.dart';

String levelLabel(dynamic l) => switch (l) {
      'intermediate' => 'Intermédiaire',
      'advanced' => 'Avancé',
      _ => 'Débutant',
    };

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key, this.initialQuery});
  final String? initialQuery;
  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  late final TextEditingController _q = TextEditingController(text: widget.initialQuery ?? '');
  String? _level;
  int _version = 0;

  @override
  Widget build(BuildContext context) {
    final api = context.read<Api>();
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: SearchBar(
          controller: _q,
          hintText: 'Rechercher une formation',
          leading: const Icon(Icons.search),
          onSubmitted: (_) => setState(() => _version++),
        ),
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(children: [
          for (final e in {null: 'Tous', 'beginner': 'Débutant', 'intermediate': 'Intermédiaire', 'advanced': 'Avancé'}.entries)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(e.value),
                selected: _level == e.key,
                onSelected: (_) => setState(() {
                  _level = e.key;
                  _version++;
                }),
              ),
            ),
        ]),
      ),
      Expanded(
        child: AsyncView<List<dynamic>>(
          key: ValueKey(_version),
          load: () async => await api.get('/courses', query: {
            if (_q.text.trim().isNotEmpty) 'q': _q.text.trim(),
            if (_level != null) 'level': _level,
          }) as List<dynamic>,
          builder: (context, courses, reload) {
            if (courses.isEmpty) {
              return const Center(child: Text('Aucune formation disponible pour le moment.'));
            }
            return RefreshIndicator(
              onRefresh: reload,
              child: ListView(padding: const EdgeInsets.all(16), children: [
                for (final c in courses) _CourseCard(course: Map<String, dynamic>.from(c as Map), onChanged: reload),
              ]),
            );
          },
        ),
      ),
    ]);
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({required this.course, required this.onChanged});
  final Map<String, dynamic> course;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context) {
    final total = (course['lessons_total'] as num).toInt();
    final done = (course['lessons_done'] as num).toInt();
    final fav = course['is_favorite'] == true;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => CourseDetailScreen(courseId: '${course['id']}')))
            .then((_) => onChanged()),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text('${course['title']}', style: Theme.of(context).textTheme.titleMedium)),
              IconButton(
                tooltip: fav ? 'Retirer des favoris' : 'Ajouter aux favoris',
                icon: Icon(fav ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () async {
                  final api = context.read<Api>();
                  try {
                    fav
                        ? await api.delete('/favorites/${course['id']}')
                        : await api.put('/favorites/${course['id']}');
                    await onChanged();
                  } on ApiException catch (e) {
                    if (context.mounted) showMessage(context, e.message);
                  }
                },
              ),
            ]),
            Text('${course['description']}'),
            const SizedBox(height: 8),
            Text('${levelLabel(course['level'])} · $total chapitre(s)', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 6),
            LinearProgressIndicator(value: total == 0 ? 0 : done / total),
          ]),
        ),
      ),
    );
  }
}

class CourseDetailScreen extends StatelessWidget {
  const CourseDetailScreen({super.key, required this.courseId});
  final String courseId;

  @override
  Widget build(BuildContext context) {
    final api = context.read<Api>();
    return Scaffold(
      appBar: AppBar(title: const Text('Formation')),
      body: AsyncView<Map<String, dynamic>>(
        load: () async => Map<String, dynamic>.from(await api.get('/courses/$courseId') as Map),
        builder: (context, course, reload) {
          final modules = List<Map<String, dynamic>>.from(course['modules'] as List);
          return ListView(padding: const EdgeInsets.all(16), children: [
            Text('${course['title']}', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text('${course['description']}'),
            const SizedBox(height: 12),
            for (final m in modules)
              Card(
                child: ExpansionTile(
                  initiallyExpanded: true,
                  title: Text('${m['title']}'),
                  children: [
                    if ((m['lessons'] as List).isEmpty)
                      const ListTile(title: Text('Chapitres en cours de rédaction.')),
                    for (final l in m['lessons'] as List)
                      ListTile(
                        leading: Icon(l['status'] == 'completed'
                            ? Icons.check_circle
                            : l['status'] == 'in_progress'
                                ? Icons.timelapse
                                : Icons.radio_button_unchecked),
                        title: Text('${l['title']}'),
                        subtitle: Text('${l['estimated_minutes']} min'),
                        onTap: () => Navigator.of(context)
                            .push(MaterialPageRoute(builder: (_) => LessonScreen(lessonId: '${l['id']}')))
                            .then((_) => reload()),
                      ),
                  ],
                ),
              ),
          ]);
        },
      ),
    );
  }
}
