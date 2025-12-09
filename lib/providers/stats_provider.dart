import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StatsProvider extends ChangeNotifier {
  int todayCount = 0;
  List<int> last7Days = List.filled(7, 0);
  int lifetime = 0;

  StatsProvider() {
    loadStats();
  }

  Future<void> loadStats() async {
    final sp = await SharedPreferences.getInstance();
    lifetime = sp.getInt('lifetime') ?? 0;
    todayCount = sp.getInt(_todayKey()) ?? 0;
    final raw = sp.getString('last7') ?? '';
    if (raw.isNotEmpty) {
      try {
        final List<dynamic> list = jsonDecode(raw);
        last7Days = List<int>.from(list);
      } catch (_) {
        last7Days = List.filled(7, 0);
      }
    }
    notifyListeners();
  }

  String _todayKey() {
    final d = DateTime.now();
    return 'day_${d.year}_${d.month}_${d.day}';
  }

  Future<void> updateOnIncrement(int step) async {
    todayCount += step;
    lifetime += step;
    last7Days[last7Days.length - 1] = todayCount;
    await saveStats();
    notifyListeners();
  }

  Future<void> saveStats() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setInt('lifetime', lifetime);
    await sp.setInt(_todayKey(), todayCount);
    await sp.setString('last7', jsonEncode(last7Days));
  }
}
