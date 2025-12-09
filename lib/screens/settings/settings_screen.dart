import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        ListTile(title: const Text('Language'), trailing: DropdownButton<Locale>(value: settings.locale ?? const Locale('en'), items: const [
          DropdownMenuItem(value: Locale('en'), child: Text('English')),
          DropdownMenuItem(value: Locale('ar'), child: Text('Arabic')),
        ], onChanged: (l) => settings.changeLanguage(l!))),
        const SizedBox(height: 8),
        ListTile(title: const Text('Theme'), subtitle: const Text('Light / Dark / AMOLED'),
          trailing: DropdownButton<TasbiihTheme>(value: settings.theme, items: TasbiihTheme.values.map((t) => DropdownMenuItem(value: t, child: Text(t.name))).toList(), onChanged: (t) => settings.changeTheme(t!)),
        ),
        SwitchListTile(value: settings.vibration, onChanged: (v) => settings.toggleVibration(v), title: const Text('Vibration')),
        SwitchListTile(value: settings.sound, onChanged: (v) => settings.toggleSound(v), title: const Text('Sound')),
        ListTile(title: const Text('Counter Step'), trailing: DropdownButton<int>(value: settings.counterStep, items: const [1,3,5,10].map((e) => DropdownMenuItem(value: e, child: Text('$e'))).toList(), onChanged: (v) => settings.setCounterStep(v!))),
      ]),
    );
  }
}
