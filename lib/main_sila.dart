// lib/main_sila.dart
import 'package:flutter/material.dart';
import '../../screens/evaluation_comparison/comparison_screen.dart';
import 'app_theme_sila.dart';
import 'screens/evaluation_comparison/patient_agenda_screen.dart';
import 'services/mock_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NeuraApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppTheme.primary),
        scaffoldBackgroundColor: AppTheme.background,
        fontFamily: 'Inter', // isteğe bağlı, yoksa sistem fontu kullanır
        useMaterial3: true,
      ),
      // allPatients[0].hastaId → hastalar.hastaId = 1 (John Doe)
      //home: const ComparisonScreen(),
      //home: PatientAgendaScreen(patient: allPatients[1]),
    );
  }
}