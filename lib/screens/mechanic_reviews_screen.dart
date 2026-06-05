import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class MechanicReviewsScreen extends StatefulWidget {
  final String mechanicId;
  final String mechanicName;
  final String mechanicRating;
  final String reviewsCount;

  const MechanicReviewsScreen({
    super.key,
    required this.mechanicId,
    required this.mechanicName,
    required this.mechanicRating,
    required this.reviewsCount,
  });

  @override
  State<MechanicReviewsScreen> createState() => _MechanicReviewsScreenState();
}

class _MechanicReviewsScreenState extends State<MechanicReviewsScreen> {
  List<dynamic> _reviews = [];
  bool _isLoading = true;

  // Sesuaikan dengan IP Laravel kamu yang terakhir
  final String baseUrl = "http://192.168.1.2:8000/api";

  @override
  void initState() {
    super.initState();
    _fetchReviews();
  }

  Future<void> _fetchReviews() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      // Asumsi kamu punya endpoint GET /api/mechanics/{id}/reviews di Laravel
      final response = await http.get(
        Uri.parse('$baseUrl/mechanics/${widget.mechanicId}/reviews'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _reviews =
              data['data']; // Sesuaikan dengan response JSON Laravel kamu
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
        // Bisa tambahin pesan error kalau gagal narik data
      }
    } catch (e) {
      setState(() => _isLoading = false);
      print("Error narik ulasan: $e");
    }
  }

  // Bikin widget bintang ulasan
  Widget _buildStarRating(int rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.orange,
          size: 16,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Ulasan Mekanik",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // HEADER PROFIL MEKANIK
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.person, color: Colors.white, size: 40),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.mechanicName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.orange,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            widget.mechanicRating,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "(${widget.reviewsCount} ulasan)",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // LIST ULASAN
          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: Colors.orange),
                  )
                : _reviews.isEmpty
                ? const Center(
                    child: Text(
                      "Belum ada ulasan untuk mekanik ini.",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(24),
                    itemCount: _reviews.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 32),
                    itemBuilder: (context, index) {
                      final review = _reviews[index];
                      // Misal struktur data JSON-nya: rating, comment, user_name, created_at
                      int starCount = review['rating'] ?? 5;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                review['user_name'] ??
                                    "User BanGo", // Tarik dari relasi tabel user
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                // Potong tanggal dari database
                                review['created_at']?.toString().substring(
                                      0,
                                      10,
                                    ) ??
                                    "Baru saja",
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          _buildStarRating(starCount),
                          const SizedBox(height: 12),
                          Text(
                            review['comment'] ??
                                "Pekerjaan sangat baik dan cepat!",
                            style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
