import 'package:flutter/material.dart';

import 'screens/activity_list_screen.dart';

void main() {
  runApp(const ActivityListApp());
}

/// Root application widget configuring Material 3 styling and home screen.
class ActivityListApp extends StatelessWidget {
  const ActivityListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Activity List',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: const ActivityListScreen(),
    );
  }
}
