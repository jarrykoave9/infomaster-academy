import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api.dart';
import '../widgets/async_view.dart';

/// Exercices d'entraînement générés par l'IA (non notés, aucun point).
class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});
  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  final _topic = TextEditingController();
  List<Map<String, dynamic>> _questions = [];
  final Map<int, int> _picked = {};
  bool _busy = false;

  Future<void> _generate() async {
    if (_topic.text.trim().length < 2) {
      showMessage(context, 'Indiquez un sujet (ex. : adresse IP).');
      return;
    }
    setState(() {
      _busy = true;
      _picked.clear();
    });
    try {
      final r = await context.read<Api>().post('/ai/quiz', data: {'topic': _topic.text.trim(), 'count': 5});
      setState(() => _questions = List<Map<String, dynamic>>.from(
          (r['questions'] as List).map((e) => Map<String, dynamic>.from(e as Map))));
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercices')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Entraînez-vous sur le sujet de votre choix : l\'assistant génère un quiz adapté à votre niveau.'),
        const SizedBox(height: 12),
        TextField(
          controller: _topic,
          decoration: const InputDecoration(labelText: 'Sujet', border: OutlineInputBorder()),
          onSubmitted: (_) => _generate(),
        ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: _busy ? null : _generate,
          icon: const Icon(Icons.auto_awesome),
          label: const Text('Générer un quiz'),
        ),
        if (_busy) const Padding(padding: EdgeInsets.all(12), child: LinearProgressIndicator()),
        for (var i = 0; i < _questions.length; i++) _question(i),
      ]),
    );
  }

  Widget _question(int i) {
    final q = _questions[i];
    final options = List<String>.from((q['options'] as List).map((e) => '$e'));
    final picked = _picked[i];
    final correct = (q['correct_index'] as num).toInt();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${i + 1}. ${q['prompt']}', style: Theme.of(context).textTheme.titleSmall),
          for (var j = 0; j < options.length; j++)
            ListTile(
              dense: true,
              title: Text(options[j]),
              leading: Icon(picked == null
                  ? Icons.radio_button_unchecked
                  : j == correct
                      ? Icons.check_circle
                      : j == picked
                          ? Icons.cancel
                          : Icons.radio_button_unchecked),
              onTap: picked == null ? () => setState(() => _picked[i] = j) : null,
            ),
          if (picked != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text('${q['explanation']}', style: Theme.of(context).textTheme.bodySmall),
            ),
        ]),
      ),
    );
  }
}
