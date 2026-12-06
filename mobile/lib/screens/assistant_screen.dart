import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';

import '../core/api.dart';
import '../widgets/async_view.dart';

class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});
  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final List<Map<String, dynamic>> _messages = [];
  bool _loaded = false;
  bool _sending = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    try {
      final h = await context.read<Api>().get('/ai/history') as List;
      setState(() {
        _messages.addAll(h.map((e) => Map<String, dynamic>.from(e as Map)));
        _loaded = true;
      });
    } on ApiException catch (e) {
      setState(() {
        _error = e.message;
        _loaded = true;
      });
    }
  }

  Future<void> _send([String? preset]) async {
    final text = (preset ?? _input.text).trim();
    if (text.isEmpty || _sending) return;
    setState(() {
      _messages.add({'role': 'user', 'content': text});
      _sending = true;
      _error = null;
      _input.clear();
    });
    try {
      final r = await context.read<Api>().post('/ai/chat', data: {'message': text});
      setState(() => _messages.add({'role': 'assistant', 'content': r['reply']}));
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _sending = false);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) return const Center(child: CircularProgressIndicator());
    return Column(children: [
      Expanded(
        child: _messages.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.smart_toy, size: 56),
                    const SizedBox(height: 8),
                    const Text('Mon professeur informatique', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Posez une question, demandez une explication plus simple ou un exemple.',
                        textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    Wrap(spacing: 8, children: [
                      for (final s in ['Explique-moi le CPU simplement', 'Qu\'est-ce qu\'une adresse IP ?'])
                        ActionChip(label: Text(s), onPressed: () => _send(s)),
                    ]),
                  ]),
                ),
              )
            : ListView.builder(
                controller: _scroll,
                padding: const EdgeInsets.all(12),
                itemCount: _messages.length,
                itemBuilder: (context, i) {
                  final m = _messages[i];
                  final mine = m['role'] == 'user';
                  final scheme = Theme.of(context).colorScheme;
                  return Align(
                    alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.all(12),
                      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.85),
                      decoration: BoxDecoration(
                        color: mine ? scheme.primaryContainer : scheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: mine ? Text('${m['content']}') : MarkdownBody(data: '${m['content']}', selectable: true),
                    ),
                  );
                },
              ),
      ),
      if (_sending) const LinearProgressIndicator(),
      if (_error != null)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
        ),
      SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: _input,
                minLines: 1,
                maxLines: 4,
                maxLength: 2000,
                decoration: const InputDecoration(
                    hintText: 'Votre question…', border: OutlineInputBorder(), counterText: ''),
                onSubmitted: (_) => _send(),
              ),
            ),
            IconButton.filled(onPressed: _sending ? null : _send, icon: const Icon(Icons.send)),
          ]),
        ),
      ),
    ]);
  }
}
