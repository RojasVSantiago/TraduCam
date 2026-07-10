import 'package:flutter/material.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const TraducamApp());
}

class TraducamApp extends StatelessWidget {
  const TraducamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Traducam',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const SplashScreen(),
    );
  }
}