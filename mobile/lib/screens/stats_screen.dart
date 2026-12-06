import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api.dart';
import '../widgets/async_view.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final api = context.read<Api>();
    return AsyncView<List<dynamic>>(
      load: () async => Future.wait([
        api.get('/stats/overview'),
        api.get('/stats/by-course'),
        api.get('/stats/results-curve'),
      ]),
      builder: (context, data, reload) {
        final overview = Map<String, dynamic>.from(data[0] as Map);
        final byCourse = List<Map<String, dynamic>>.from(data[1] as List);
        final curve = List<Map<String, dynamic>>.from(data[2] as List);
        final done = (overview['lessons_completed'] as num).toInt();
        final total = (overview['lessons_total'] as num).toInt();

        return RefreshIndicator(
          onRefresh: reload,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            Wrap(spacing: 8, runSpacing: 8, children: [
              _Tile('Points', '${overview['points']}'),
              _Tile('Chapitres', '$done / $total'),
              _Tile('Quiz réussis', '${overview['quizzes_passed']} / ${overview['quizzes_taken']}'),
              _Tile('Moyenne', '${overview['average_percent']} %'),
              _Tile('Certificats', '${overview['certificates']}'),
            ]),
            const SizedBox(height: 16),
            _Section(
              title: 'Compétences acquises',
              explanation:
                  'Ce diagramme compare les chapitres que vous avez terminés à ceux qu\'il vous reste à faire. '
                  'Chaque chapitre terminé fait avancer la part colorée.',
              child: total == 0
                  ? const Text('Aucun chapitre publié pour le moment.')
                  : SizedBox(
                      height: 180,
                      child: PieChart(PieChartData(sectionsSpace: 2, centerSpaceRadius: 36, sections: [
                        PieChartSectionData(
                            value: done.toDouble(),
                            title: done == 0 ? '' : '$done',
                            color: Theme.of(context).colorScheme.primary,
                            radius: 50,
                            titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        PieChartSectionData(
                            value: (total - done).toDouble(),
                            title: '${total - done}',
                            color: Theme.of(context).colorScheme.outlineVariant,
                            radius: 50,
                            titleStyle: const TextStyle(fontWeight: FontWeight.bold)),
                      ])),
                    ),
            ),
            _Section(
              title: 'Courbe de vos résultats',
              explanation:
                  'Chaque point est un quiz passé, dans l\'ordre chronologique. Une courbe qui monte montre '
                  'que vos résultats s\'améliorent.',
              child: curve.isEmpty
                  ? const Text('Passez un quiz pour voir votre courbe apparaître.')
                  : SizedBox(
                      height: 200,
                      child: LineChart(LineChartData(
                        minY: 0,
                        maxY: 100,
                        titlesData: const FlTitlesData(
                          topTitles: AxisTitles(),
                          rightTitles: AxisTitles(),
                          bottomTitles: AxisTitles(),
                          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 36, interval: 25)),
                        ),
                        lineBarsData: [
                          LineChartBarData(
                            isCurved: true,
                            barWidth: 3,
                            color: Theme.of(context).colorScheme.primary,
                            spots: [
                              for (var i = 0; i < curve.length; i++)
                                FlSpot(i.toDouble(), (curve[i]['percent'] as num).toDouble()),
                            ],
                          ),
                        ],
                      )),
                    ),
            ),
            _Section(
              title: 'Performance par formation',
              explanation:
                  'Moyenne de vos quiz dans chaque formation. Les formations sans quiz passé affichent 0 : '
                  'cela signifie « pas encore évalué », pas un mauvais résultat.',
              child: byCourse.isEmpty
                  ? const Text('Aucune formation publiée pour le moment.')
                  : SizedBox(
                      height: 220,
                      child: BarChart(BarChartData(
                        maxY: 100,
                        titlesData: FlTitlesData(
                          topTitles: const AxisTitles(),
                          rightTitles: const AxisTitles(),
                          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 36, interval: 25)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (v, _) => Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text('F${v.toInt() + 1}', style: const TextStyle(fontSize: 11)),
                              ),
                            ),
                          ),
                        ),
                        barGroups: [
                          for (var i = 0; i < byCourse.length; i++)
                            BarChartGroupData(x: i, barRods: [
                              BarChartRodData(
                                toY: (byCourse[i]['average_percent'] as num).toDouble(),
                                width: 16,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ]),
                        ],
                      )),
                    ),
            ),
            if ((overview['achievements'] as List).isNotEmpty)
              _Section(
                title: 'Succès',
                explanation: 'Récompenses obtenues grâce à votre progression.',
                child: Wrap(spacing: 8, children: [
                  for (final a in overview['achievements'] as List)
                    Chip(avatar: const Icon(Icons.emoji_events, size: 18), label: Text('${a['title']}')),
                ]),
              ),
          ]),
        );
      },
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.label, this.value);
  final String label, value;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: 105,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(children: [
              Text(value, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              Text(label, style: Theme.of(context).textTheme.bodySmall),
            ]),
          ),
        ),
      );
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.explanation, required this.child});
  final String title, explanation;
  final Widget child;
  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            child,
            const SizedBox(height: 8),
            Text(explanation, style: Theme.of(context).textTheme.bodySmall),
          ]),
        ),
      );
}
