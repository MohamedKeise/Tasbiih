import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:tasbiih/core/localization/app_localizations.dart';

import 'core/theme/app_theme.dart';
import 'providers/settings_provider.dart';
import 'providers/tasbih_provider.dart';
import 'providers/stats_provider.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/home/home_shell.dart';

class TasbiihApp extends StatelessWidget {
  const TasbiihApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => StatsProvider()),
        ChangeNotifierProvider(create: (_) => TasbihProvider()),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Tasbiih',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: settings.themeModeAsMaterial, // maps to ThemeMode
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            locale: settings.locale,
            home: const SplashScreen(),
            routes: {
              HomeShell.routeName: (_) => const HomeShell(),
            },
          );
        },
      ),
    );
  }
}
