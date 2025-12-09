import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum TasbiihTheme { light, dark, amoled }

class SettingsProvider extends ChangeNotifier {
  Locale? _locale;
  TasbiihTheme _theme = TasbiihTheme.light;
  bool _vibration = true;
  bool _sound = true;
  int _counterStep = 1;

  SettingsProvider() {
    loadSettings();
  }

  Locale? get locale => _locale;
  TasbiihTheme get theme => _theme;
  bool get vibration => _vibration;
  bool get sound => _sound;
  int get counterStep => _counterStep;

  ThemeMode get themeModeAsMaterial {
    switch (_theme) {
      case TasbiihTheme.dark:
        return ThemeMode.dark;
      case TasbiihTheme.amoled:
        return ThemeMode.dark;
      default:
        return ThemeMode.light;
    }
  }

  Future<void> loadSettings() async {
    final sp = await SharedPreferences.getInstance();
    final lang = sp.getString('locale') ?? 'en';
    _locale = Locale(lang);
    _theme = TasbiihTheme.values[sp.getInt('theme') ?? 0];
    _vibration = sp.getBool('vibration') ?? true;
    _sound = sp.getBool('sound') ?? true;
    _counterStep = sp.getInt('counterStep') ?? 1;
    notifyListeners();
  }

  Future<void> changeLanguage(Locale l) async {
    _locale = l;
    final sp = await SharedPreferences.getInstance();
    await sp.setString('locale', l.languageCode);
    notifyListeners();
  }

  Future<void> changeTheme(TasbiihTheme t) async {
    _theme = t;
    final sp = await SharedPreferences.getInstance();
    await sp.setInt('theme', t.index);
    notifyListeners();
  }

  Future<void> toggleVibration(bool v) async {
    _vibration = v;
    final sp = await SharedPreferences.getInstance();
    await sp.setBool('vibration', v);
    notifyListeners();
  }

  Future<void> toggleSound(bool s) async {
    _sound = s;
    final sp = await SharedPreferences.getInstance();
    await sp.setBool('sound', s);
    notifyListeners();
  }

  Future<void> setCounterStep(int s) async {
    _counterStep = s;
    final sp = await SharedPreferences.getInstance();
    await sp.setInt('counterStep', s);
    notifyListeners();
  }
}
