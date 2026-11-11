import 'package:flutter/material.dart';
import 'modul 2/academic_dashboard_screen.dart';

void main() {
  runApp(const Modul2App());
}

class Modul2App extends StatelessWidget {
  const Modul2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Academic Dashboard',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0284C7),
        ),
      ),
      home: const AcademicDashboardScreen(),
    );
  }
}