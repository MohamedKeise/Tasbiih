import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/tasbih_provider.dart';
import '../../providers/stats_provider.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/big_counter.dart';
import '../../widgets/beads_progress.dart';

class TasbihCounterScreen extends StatelessWidget {
  const TasbihCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasbih = context.watch<TasbihProvider>();
    final stats = context.read<StatsProvider>();
    final settings = context.watch<SettingsProvider>();

    return GestureDetector(
      onTap: () async {
        await tasbih.increment(stats);
      },
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 12),
            Text(tasbih.activeDhikr.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Stack(alignment: Alignment.center, children: [
                BeadsProgress(count: tasbih.count, target: tasbih.activeDhikr.target),
                BigCounter(count: tasbih.count),
              ]),
            ),
            const SizedBox(height: 24),
            Text('Tap anywhere to count', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 40),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              ElevatedButton.icon(onPressed: () => tasbih.reset(), icon: const Icon(Icons.refresh), label: const Text('Reset')),
              ElevatedButton.icon(onPressed: () => _openDhikrSelector(context), icon: const Icon(Icons.list), label: const Text('Dhikr')),
            ])
          ],
        ),
      ),
    );
  }

  void _openDhikrSelector(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const _DhikrPickerPage()));
  }
}

class _DhikrPickerPage extends StatelessWidget {
  const _DhikrPickerPage({super.key});

  @override
  Widget build(BuildContext context) {
    // simple navigation to Dhikr list
    return Scaffold(
      appBar: AppBar(title: const Text('Select Dhikr')),
      body: const Center(child: Text('Open Dhikr screen or bottom sheet (use Dhikr tab)')),
    );
  }
}
