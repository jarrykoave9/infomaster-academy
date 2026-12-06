import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api.dart';
import '../state/app_state.dart';
import '../widgets/async_view.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key, required this.quizId});
  final String quizId;

  @override
  Widget build(BuildContext context) {
    final api = context.read<Api>();
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: AsyncView<Map<String, dynamic>>(
        load: () async => Map<String, dynamic>.from(await api.get('/quizzes/$quizId') as Map),
        builder: (context, quiz, _) => _QuizBody(quizId: quizId, quiz: quiz),
      ),
    );
  }
}

class _QuizBody extends StatefulWidget {
  const _QuizBody({required this.quizId, required this.quiz});
  final String quizId;
  final Map<String, dynamic> quiz;
  @override
  State<_QuizBody> createState() => _QuizBodyState();
}

class _QuizBodyState extends State<_QuizBody> {
  late final List<int?> _answers = List.filled((widget.quiz['questions'] as List).length, null);
  Map<String, dynamic>? _result;
  bool _busy = false;

  Future<void> _submit() async {
    setState(() => _busy = true);
    try {
      final r = await context
          .read<Api>()
          .post('/quizzes/${widget.quizId}/submit', data: {'answers': _answers.map((a) => a ?? -1).toList()});
      setState(() => _result = Map<String, dynamic>.from(r as Map));
      if (mounted) context.read<AuthState>().refreshUser();
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final questions = List<Map<String, dynamic>>.from(widget.quiz['questions'] as List);
    if (_result != null) return _ResultView(result: _result!, onRetry: () => setState(() {
          _result = null;
          _answers.fillRange(0, _answers.length, null);
        }));
    return ListView(padding: const EdgeInsets.all(16), children: [
      Text('${widget.quiz['title']}', style: Theme.of(context).textTheme.titleLarge),
      Text('Seuil de réussite : ${widget.quiz['pass_percent']} %'),
      const SizedBox(height: 12),
      for (var i = 0; i < questions.length; i++)
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${i + 1}. ${questions[i]['prompt']}', style: Theme.of(context).textTheme.titleSmall),
              for (var j = 0; j < (questions[i]['options'] as List).length; j++)
                RadioListTile<int>(
                  value: j,
                  groupValue: _answers[i],
                  onChanged: (v) => setState(() => _answers[i] = v),
                  title: Text('${(questions[i]['options'] as List)[j]}'),
                ),
            ]),
          ),
        ),
      FilledButton(
        onPressed: _busy || _answers.contains(null) ? null : _submit,
        child: Text(_answers.contains(null) ? 'Répondez à toutes les questions' : 'Valider mes réponses'),
      ),
    ]);
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({required this.result, required this.onRetry});
  final Map<String, dynamic> result;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final passed = result['passed'] == true;
    final corrections = List<Map<String, dynamic>>.from(result['corrections'] as List);
    return ListView(padding: const EdgeInsets.all(16), children: [
      Icon(passed ? Icons.emoji_events : Icons.refresh, size: 64, color: passed ? Colors.amber : null),
      Center(
        child: Text('${result['score']} / ${result['total']}', style: Theme.of(context).textTheme.displaySmall),
      ),
      Center(child: Text(passed ? 'Réussi !' : 'Pas encore — relisez le chapitre et réessayez.')),
      const SizedBox(height: 12),
      Text('Correction expliquée', style: Theme.of(context).textTheme.titleMedium),
      for (final c in corrections)
        Card(
          child: ListTile(
            leading: Icon(c['is_correct'] == true ? Icons.check_circle : Icons.cancel,
                color: c['is_correct'] == true ? Colors.green : Colors.red),
            title: Text('${c['prompt']}'),
            subtitle: Text('${c['explanation']}'),
          ),
        ),
      OutlinedButton(onPressed: onRetry, child: const Text('Recommencer')),
    ]);
  }
}
