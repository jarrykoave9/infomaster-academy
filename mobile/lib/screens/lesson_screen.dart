import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';

import '../core/api.dart';
import '../state/app_state.dart';
import '../widgets/async_view.dart';
import '../widgets/mermaid_view.dart';
import 'quiz_screen.dart';

class LessonScreen extends StatelessWidget {
  const LessonScreen({super.key, required this.lessonId});
  final String lessonId;

  @override
  Widget build(BuildContext context) {
    final api = context.read<Api>();
    return Scaffold(
      appBar: AppBar(title: const Text('Chapitre')),
      body: AsyncView<Map<String, dynamic>>(
        load: () async => Map<String, dynamic>.from(await api.get('/lessons/$lessonId') as Map),
        builder: (context, lesson, _) => _LessonBody(lesson: lesson),
      ),
    );
  }
}

class _LessonBody extends StatefulWidget {
  const _LessonBody({required this.lesson});
  final Map<String, dynamic> lesson;
  @override
  State<_LessonBody> createState() => _LessonBodyState();
}

class _LessonBodyState extends State<_LessonBody> {
  final _scroll = ScrollController();
  Timer? _debounce;
  late final Api _api;
  late bool _completed = widget.lesson['progress']['status'] == 'completed';

  String get _id => '${widget.lesson['id']}';

  @override
  void initState() {
    super.initState();
    _api = context.read<Api>();
    // Reprise exacte : on revient à la position enregistrée
    final offset = (widget.lesson['progress']['scroll_offset'] as num).toDouble();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients && offset > 0) {
        _scroll.jumpTo(offset.clamp(0, _scroll.position.maxScrollExtent));
      }
    });
    _scroll.addListener(() {
      _debounce?.cancel();
      _debounce = Timer(const Duration(seconds: 2), _saveOffset);
    });
  }

  Future<void> _saveOffset({bool completed = false}) async {
    try {
      await _api.put('/progress/lessons/$_id', data: {
        'scroll_offset': _scroll.hasClients ? _scroll.offset.round() : 0,
        'completed': completed || _completed,
      });
    } on ApiException {
      // sauvegarde silencieuse : la lecture ne doit pas être interrompue
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    if (!_completed) _saveOffset();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _complete() async {
    try {
      await _api.put('/progress/lessons/$_id', data: {
        'scroll_offset': _scroll.offset.round(),
        'completed': true,
      });
      setState(() => _completed = true);
      if (mounted) {
        showMessage(context, 'Chapitre terminé. +10 points si c\'est la première fois.');
        context.read<AuthState>().refreshUser();
      }
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final exercises = List<Map<String, dynamic>>.from(lesson['exercises'] as List);
    final diagram = lesson['diagram_mermaid'] as String?;
    return ListView(controller: _scroll, padding: const EdgeInsets.all(16), children: [
      MarkdownBody(data: '${lesson['content_md']}', selectable: true),
      if (diagram != null && diagram.isNotEmpty) ...[
        const SizedBox(height: 16),
        Text('Schéma', style: Theme.of(context).textTheme.titleMedium),
        MermaidView(code: diagram),
      ],
      if (exercises.isNotEmpty) ...[
        const SizedBox(height: 16),
        Text('Exercices', style: Theme.of(context).textTheme.titleMedium),
        for (final e in exercises) _ExerciseTile(exercise: e),
      ],
      const SizedBox(height: 24),
      if (lesson['quiz_id'] != null)
        OutlinedButton.icon(
          icon: const Icon(Icons.quiz_outlined),
          label: const Text('Passer le quiz du chapitre'),
          onPressed: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => QuizScreen(quizId: '${lesson['quiz_id']}'))),
        ),
      const SizedBox(height: 8),
      FilledButton.icon(
        icon: Icon(_completed ? Icons.check : Icons.done_all),
        label: Text(_completed ? 'Chapitre terminé' : 'Marquer comme terminé'),
        onPressed: _completed ? null : _complete,
      ),
      const SizedBox(height: 24),
    ]);
  }
}

class _ExerciseTile extends StatefulWidget {
  const _ExerciseTile({required this.exercise});
  final Map<String, dynamic> exercise;
  @override
  State<_ExerciseTile> createState() => _ExerciseTileState();
}

class _ExerciseTileState extends State<_ExerciseTile> {
  final _answer = TextEditingController();
  String? _solution;
  String? _feedback;
  bool _busy = false;

  Future<void> _run(Future<void> Function() task) async {
    setState(() => _busy = true);
    try {
      await task();
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final api = context.read<Api>();
    final id = widget.exercise['id'];
    return Card(
      child: ExpansionTile(
        title: Text('${widget.exercise['title']}'),
        childrenPadding: const EdgeInsets.all(16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MarkdownBody(data: '${widget.exercise['statement_md']}'),
          const SizedBox(height: 12),
          TextField(
            controller: _answer,
            minLines: 2,
            maxLines: 6,
            decoration: const InputDecoration(labelText: 'Votre réponse', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 8),
          Wrap(spacing: 8, children: [
            FilledButton.tonal(
              onPressed: _busy
                  ? null
                  : () => _run(() async {
                        if (_answer.text.trim().isEmpty) {
                          showMessage(context, 'Écrivez d\'abord votre réponse.');
                          return;
                        }
                        final r = await api.post('/ai/correct', data: {'exercise_id': id, 'answer': _answer.text});
                        setState(() => _feedback = r['feedback'] as String);
                      }),
              child: const Text('Corriger avec l\'IA'),
            ),
            OutlinedButton(
              onPressed: _busy
                  ? null
                  : () => _run(() async {
                        final r = await api.get('/exercises/$id/solution');
                        setState(() => _solution = r['solution_md'] as String);
                      }),
              child: const Text('Voir la correction'),
            ),
          ]),
          if (_busy) const Padding(padding: EdgeInsets.all(8), child: LinearProgressIndicator()),
          if (_feedback != null) ...[
            const SizedBox(height: 12),
            Text('Correction de l\'assistant', style: Theme.of(context).textTheme.titleSmall),
            MarkdownBody(data: _feedback!),
          ],
          if (_solution != null) ...[
            const SizedBox(height: 12),
            Text('Correction détaillée', style: Theme.of(context).textTheme.titleSmall),
            MarkdownBody(data: _solution!),
          ],
        ],
      ),
    );
  }
}
