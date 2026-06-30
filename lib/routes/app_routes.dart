import 'package:flutter/material.dart';
import 'package:edu_manage_pro/screens/splash_screen.dart';
import 'package:edu_manage_pro/screens/login_screen.dart';
import 'package:edu_manage_pro/screens/register_screen.dart';

class AppRoutes {
  static const String splashScreen = '/';
  static const String loginScreen = '/login';
  static const String registerScreen = '/register';
  static const String homeScreen = '/home';

  static Map<String, Widget Function(BuildContext)> routes = {
    splashScreen: (context) => const SplashScreen(),
    loginScreen: (context) => const LoginScreen(),
    registerScreen: (context) => const RegisterScreen(),
  };
}