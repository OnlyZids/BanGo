// lib/models/onboarding_model.dart

class OnboardingModel {
  final String image; // Sekarang pakai String untuk path gambar
  final String title;
  final String description;
  final String buttonText;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
    required this.buttonText,
  });
}

// Data yang sesuai dengan Figma
final List<OnboardingModel> onboardingData = [
  OnboardingModel(
    image: 'assets/images/onboarding1.png', // Pastikan nama filenya sama!
    title: "Ban Bocor di Jalan?",
    description:
        "Jangan panik! Dapatkan bantuan darurat dari mekanik terdekat dalam hitungan menit. Layanan cepat, aman, dan terpercaya.",
    buttonText: "Next",
  ),
  OnboardingModel(
    image: 'assets/images/onboarding2.png',
    title: "Lacak Mekanik Real-time",
    description:
        "Pantau posisi mekanik secara langsung di peta. Ketahui persis kapan bantuan akan tiba di lokasi Anda.",
    buttonText: "Next",
  ),
  OnboardingModel(
    image: 'assets/images/onboarding3.png',
    title: "Siap Bantu 24 Jam",
    description:
        "Kapan pun dan dimana pun Anda membutuhkan bantuan, mekanik kami siap melayani. Aman, cepat, dan terpercaya.",
    buttonText: "Mulai Sekarang",
  ),
];
