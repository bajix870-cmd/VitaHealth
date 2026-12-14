import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../features/home/screens/home_screen.dart';

class VitaHealthApp extends StatelessWidget {
  const VitaHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.themeMode,
      builder: (context, currentMode, child) {
        return MaterialApp(
          title: 'VitaHealth',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: currentMode,
          home: const HomeScreen(),
        );
      },
    );
  }
}
