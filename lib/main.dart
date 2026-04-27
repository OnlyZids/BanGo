// lib/main.dart

import 'package:flutter/material.dart';
import 'package:bango/screens/onboarding_screen.dart';

void main() {
  runApp(const BangoApp());
}

class BangoApp extends StatelessWidget {
  const BangoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bango: Aplikasi Tambal Ban',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      // Ganti dari DummyHomeScreen() ke OnboardingScreen()
      home: const OnboardingScreen(),
    );
  }
}
