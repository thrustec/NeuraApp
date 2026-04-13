import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/patient_list_screen.dart';
import 'providers/evaluation_provider.dart';
import 'screens/clinical_evaluation/evaluation_list_screen.dart';

void main() {
  runApp(const NeuraApp());
}

class NeuraApp extends StatelessWidget {
  const NeuraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => EvaluationProvider(doctorId: 1001),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Neura Clinical',
        theme: ThemeData(
          useMaterial3: true,
        ),
        home: const PatientListScreen(),
      ),
    );
  }
}