import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/stats_provider.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<StatsProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          Card(child: ListTile(title: const Text('Today'), trailing: Text('${stats.todayCount}'))),
          const SizedBox(height: 12),
          Card(child: ListTile(title: const Text('Lifetime'), trailing: Text('${stats.lifetime}'))),
          const SizedBox(height: 20),
          const Text('Last 7 Days'),
          const SizedBox(height: 12),
          Expanded(child: _buildChart(stats)),
        ]),
      ),
    );
  }

  Widget _buildChart(StatsProvider stats) {
    final spots = List.generate(stats.last7Days.length, (i) => FlSpot(i.toDouble(), stats.last7Days[i].toDouble()));
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: false),
        titlesData: FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(spots: spots, isCurved: true, dotData: FlDotData(show: true)),
        ],
      ),
    );
  }
}
