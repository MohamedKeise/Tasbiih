import 'package:flutter/material.dart';
import 'tasbih_counter_screen.dart';
import '../dhikr/dhikr_list_screen.dart';
import '../stats/stats_screen.dart';
import '../settings/settings_screen.dart';
import '../about/about_screen.dart';

class HomeShell extends StatefulWidget {
  static const routeName = '/home';
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static final List<Widget> _pages = [
    const TasbihCounterScreen(),
    const DhikrListScreen(),
    const StatsScreen(),
    const SettingsScreen(),
    const AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.repeat), label: 'Tasbih'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Dhikr'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Stats'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'About'),
        ],
      ),
    );
  }
}
