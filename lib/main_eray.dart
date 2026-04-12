import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme_eray.dart';
import 'providers/auth_provider_eray.dart';
import 'screens/login_screen_eray/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/login_screen_eray/register_screen.dart';
import 'screens/login_screen_eray/patient/patient_home.dart';
import 'screens/login_screen_eray/clinician/clinician_home.dart';
import 'screens/login_screen_eray/clinician/clinician_agenda.dart';
import 'screens/login_screen_eray/forget_password.dart';
import 'screens/login_screen_eray/register_clinician_screen.dart';

void main() {
  runApp(const NeuraApp());
}

class NeuraApp extends StatelessWidget {
  const NeuraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: MaterialApp(
        title: 'Neura',
        debugShowCheckedModeBanner: false,
        theme: NeuraTheme.theme,
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/patient-home': (context) => const PatientHome(),
          '/clinician-home': (context) => const ClinicianHome(),
          '/forgot-password': (context) => const ForgotPasswordScreen(),
          '/register-clinician': (context) => const RegisterClinicianScreen(),
          '/clinician-agenda': (context) => const ClinicianAgenda(),
        },
      ),
    );
  }
}