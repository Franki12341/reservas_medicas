import 'package:flutter/material.dart';

import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/patient_home_screen.dart';
import '../screens/admin_dashboard_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String patientHome = '/patient-home';
  static const String adminDashboard = '/admin-dashboard';

  static Map<String, WidgetBuilder> get routes {
    return {
      login: (_) => const LoginScreen(),
      register: (_) => const RegisterScreen(),
      patientHome: (_) => const PatientHomeScreen(),
      adminDashboard: (_) => const AdminDashboardScreen(),
    };
  }
}