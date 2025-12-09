import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Tasbiih', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          const Text('A simple, beautiful tasbih counter with stats and customization.'),
          const SizedBox(height: 12),
          const Text('Version: 0.1.0'),
          const SizedBox(height: 12),
          const Text('Credits: Built with Flutter, Provider, SharedPreferences, fl_chart, flutter_animate'),
          const SizedBox(height: 12),
          const Text('Future features: Qibla, Prayer times, Widgets, Reminders'),
        ]),
      ),
    );
  }
}
