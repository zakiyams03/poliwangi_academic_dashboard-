import 'package:flutter/material.dart';
import 'screens/task_list_screen.dart';
import 'services/task_storage.dart';

class Modul05App extends StatelessWidget {
  const Modul05App({super.key});

  @override
  Widget build(BuildContext context) {
    const bool lambat = bool.fromEnvironment('LAMBAT');
    const TaskStorage storage = TaskStorage(
      tunda: lambat ? Duration(seconds: 3) : Duration.zero,
    ); // TaskStorage

    return MaterialApp(
      title: 'Modul 05 - Tugas Praktikum',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const TaskListScreen(storage: storage),
    ); // MaterialApp
  }
}