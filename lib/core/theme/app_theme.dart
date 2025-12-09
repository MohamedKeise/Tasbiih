import 'package:flutter/material.dart';
// removed google_fonts to avoid runtime asset loading issues

class AppTheme {
  static const Color primary = Color(0xFF5E60B7);

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: Brightness.light),
    scaffoldBackgroundColor: const Color(0xFFF6F7FB),
    textTheme: ThemeData.light().textTheme,
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: Brightness.dark),
    scaffoldBackgroundColor: const Color(0xFF121212),
    textTheme: ThemeData(brightness: Brightness.dark).textTheme,
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
  );

  static final ThemeData amoledTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: Brightness.dark),
    scaffoldBackgroundColor: Colors.black,
    textTheme: ThemeData(brightness: Brightness.dark).textTheme,
  );
}
