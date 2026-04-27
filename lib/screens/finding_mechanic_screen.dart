import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bango/screens/live_tracking_screen.dart';

class FindingMechanicScreen extends StatefulWidget {
  final String vehicleType;
  final String issueTitle;
  final int repairFee;
  final int distanceFee;
  final String note;
  final Uint8List? imageBytes;

  const FindingMechanicScreen({
    super.key,
    required this.vehicleType,
    required this.issueTitle,
    required this.repairFee,
    required this.distanceFee,
    required this.note,
    this.imageBytes,
  });

  @override
  State<FindingMechanicScreen> createState() => _FindingMechanicScreenState();
}

class _FindingMechanicScreenState extends State<FindingMechanicScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  // UBAH IP INI KALAU BERUBAH YA BRO
  final String baseUrl = "http://192.168.101.139:8000/api";

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: false);
    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_animationController);

    // Langsung cari mekanik ke Laravel pas layar ini kebuka
    _findMechanicFromAPI();
  }

  Future<void> _findMechanicFromAPI() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      // Biar animasi radar/loading-nya tetep kerasa estetik, kita kasih delay 2 detik
      await Future.delayed(const Duration(seconds: 2));

      final response = await http.get(
        Uri.parse('$baseUrl/mechanics/find'),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (mounted) {
          // Mekanik Ketemu! Oper datanya ke Live Tracking
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => LiveTrackingScreen(
                vehicleType: widget.vehicleType,
                issueTitle: widget.issueTitle,
                repairFee: widget.repairFee,
                distanceFee: widget.distanceFee,
                note: widget.note,
                imageBytes: widget.imageBytes,
                mechanicData:
                    data['data'], // <--- INI DATA MEKANIK DARI LARAVEL!
              ),
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Mekanik sedang sibuk semua, coba lagi nanti!"),
              backgroundColor: Colors.red,
            ),
          );
          Navigator.pop(context); // Balikin ke halaman detail kalau gagal
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error koneksi: $e"),
            backgroundColor: Colors.red,
          ),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 100),
            Expanded(
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _animation,
                      builder: (context, child) {
                        return Container(
                          width: 100 + (_animation.value * 200),
                          height: 100 + (_animation.value * 200),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.orange.withOpacity(
                                1.0 - _animation.value,
                              ),
                              width: 2,
                            ),
                          ),
                        );
                      },
                    ),
                    AnimatedBuilder(
                      animation: _animation,
                      builder: (context, child) {
                        return Container(
                          width: 50 + (_animation.value * 150),
                          height: 50 + (_animation.value * 150),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.orange.withOpacity(
                                1.0 - _animation.value,
                              ),
                              width: 4,
                            ),
                          ),
                        );
                      },
                    ),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.search,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Text(
              "Mencari Mekanik Terdekat...",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Mohon tunggu sebentar, kami sedang mencari mekanik terbaik untuk Anda",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDot(),
                const SizedBox(width: 5),
                _buildDot(),
                const SizedBox(width: 5),
                _buildDot(),
              ],
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildDot() {
    return Container(
      width: 10,
      height: 10,
      decoration: const BoxDecoration(
        color: Colors.orange,
        shape: BoxShape.circle,
      ),
    );
  }
}
