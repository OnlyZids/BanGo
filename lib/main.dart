import 'package:flutter/material.dart';
// 1. IMPORT FIREBASE CORE DI SINI
import 'package:firebase_core/firebase_core.dart';

import 'package:bango/screens/onboarding_screen.dart';

// 2. TAMBAHIN 'async' DI FUNGSI MAIN
void main() async {
  // 3. PASTIKAN WIDGET FLUTTER UDAH SIAP SEBELUM FIREBASE NYALA
  WidgetsFlutterBinding.ensureInitialized();

  // 4. NYALAKAN MESIN FIREBASE-NYA!
  await Firebase.initializeApp();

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
      // Layar pertama tetap OnboardingScreen ya bro!
      home: const OnboardingScreen(),
    );
  }
}
