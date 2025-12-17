import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'screens/auth/welcome_screen.dart';

void main() {
  runApp(const MyndrriftApp());
}

class MyndrriftApp extends StatelessWidget {
  const MyndrriftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Myndrrift',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.getLightTheme(),
      home: const WelcomeScreen(),
    );
  }
}
