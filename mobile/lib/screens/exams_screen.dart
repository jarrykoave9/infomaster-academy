import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api.dart';
import '../widgets/async_view.dart';

/// Historique réel des quiz et examens passés par l'utilisateur.
class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final api = context.read<Api>();
    return Scaffold(
      appBar: AppBar(title: const Text('Examens')),
      body: AsyncView<List<dynamic>>(
        load: () async => await api.get('/my-results') as List<dynamic>,
        builder: (context, results, reload) {
          if (results.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('Aucun résultat pour le moment. Passez le quiz d\'un chapitre pour commencer.',
                    textAlign: TextAlign.center),
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: reload,
            child: ListView(padding: const EdgeInsets.all(16), children: [
              for (final r in results)
                Card(
                  child: ListTile(
                    leading: Icon(r['passed'] == true ? Icons.check_circle : Icons.cancel,
                        color: r['passed'] == true ? Colors.green : Colors.red),
                    title: Text('${r['title']}'),
                    subtitle: Text('${r['created_at']}'.split('T').first),
                    trailing: Text('${r['score']} / ${r['total']}',
                        style: Theme.of(context).textTheme.titleMedium),
                  ),
                ),
            ]),
          );
        },
      ),
    );
  }
}
