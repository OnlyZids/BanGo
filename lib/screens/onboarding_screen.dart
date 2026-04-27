import 'package:flutter/material.dart';
import 'package:bango/models/onboarding_model.dart'; // Import model data kamu
import 'package:bango/screens/login_screen.dart'; // Import layar login

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentIndex = 0;
  late PageController _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // TOMBOL SKIP DI POJOK KANAN ATAS
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {
                  // Kalau di-skip, langsung lempar ke Login
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                child: const Text(
                  "Skip",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
            ),

            // KONTEN HALAMAN (GAMBAR, JUDUL, DESKRIPSI)
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: onboardingData.length,
                onPageChanged: (int index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (_, i) {
                  return Padding(
                    padding: const EdgeInsets.all(40),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // GAMBAR ONBOARDING
                        // Pastikan gambar assets/images/... sudah ada ya!
                        Image.asset(
                          onboardingData[i].image,
                          height: 250,
                          // Error builder jaga-jaga kalau gambarnya belum dimasukin ke folder
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.image_not_supported,
                              size: 150,
                              color: Colors.grey,
                            );
                          },
                        ),
                        const SizedBox(height: 40),

                        // JUDUL
                        Text(
                          onboardingData[i].title,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),

                        // DESKRIPSI
                        Text(
                          onboardingData[i].description,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            height:
                                1.5, // Biar jarak antar barisnya enak dibaca
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // DOT INDICATOR (TITIK-TITIK DI BAWAH)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingData.length,
                (index) => buildDot(index, context),
              ),
            ),

            // TOMBOL NEXT / MULAI SEKARANG
            Container(
              height: 55,
              margin: const EdgeInsets.all(40),
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (currentIndex == onboardingData.length - 1) {
                    // Kalau udah di halaman terakhir, pindah ke Login
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  } else {
                    // Kalau belum, geser ke halaman berikutnya
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  onboardingData[currentIndex].buttonText,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi buat bikin titik indikatornya
  Widget buildDot(int index, BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 8,
      width: currentIndex == index ? 24 : 8,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: currentIndex == index ? Colors.orange : Colors.grey[300],
      ),
    );
  }
}
