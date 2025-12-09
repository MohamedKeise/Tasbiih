import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/dhikr.dart';
import 'stats_provider.dart';

class TasbihProvider extends ChangeNotifier {
  int count = 0;
  Dhikr activeDhikr = Dhikr(id: 'subhanallah', name: 'SubhanAllah', target: 33);
  int step = 1;

  TasbihProvider() {
    _load();
  }

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    count = sp.getInt('count') ?? 0;
    final raw = sp.getString('activeDhikr');
    if (raw != null) {
      try {
        activeDhikr = Dhikr.fromJson(Map<String, dynamic>.from(jsonDecode(raw)));
      } catch (_) {}
    }
    step = sp.getInt('step') ?? 1;
    notifyListeners();
  }

  Future<void> increment(StatsProvider stats) async {
    count += step;
    final sp = await SharedPreferences.getInstance();
    await sp.setInt('count', count);
    stats.updateOnIncrement(step);
    notifyListeners();
  }

  Future<void> reset() async {
    count = 0;
    final sp = await SharedPreferences.getInstance();
    await sp.setInt('count', count);
    notifyListeners();
  }

  Future<void> setDhikr(Dhikr d) async {
    activeDhikr = d;
    final sp = await SharedPreferences.getInstance();
    await sp.setString('activeDhikr', jsonEncode(d.toJson()));
    notifyListeners();
  }

  Future<void> setStep(int s) async {
    step = s;
    final sp = await SharedPreferences.getInstance();
    await sp.setInt('step', s);
    notifyListeners();
  }
}
