import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:bango/screens/finding_mechanic_screen.dart';

class IssueDetailScreen extends StatefulWidget {
  final String vehicleType;
  const IssueDetailScreen({super.key, required this.vehicleType});

  @override
  State<IssueDetailScreen> createState() => _IssueDetailScreenState();
}

class _IssueDetailScreenState extends State<IssueDetailScreen> {
  String? _selectedIssue;
  int _biayaTambal = 0;
  final int _biayaJarak = 15000;

  Uint8List? _imageBytes;
  final ImagePicker _picker = ImagePicker();

  // 1. TAMBAHIN CONTROLLER BUAT NANGKEP TEKS NOTE
  final TextEditingController _noteController = TextEditingController();

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        final bytes = await image.readAsBytes();
        setState(() {
          _imageBytes = bytes;
        });
      }
    } catch (e) {
      print("Gagal ambil foto: $e");
    }
  }

  String _formatRupiah(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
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
          "Tire Issue Details",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ... (Bagian Selected Vehicle dan Problem biarin sama)
            const Text(
              "What's the problem?",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildIssueCard(
              title: "Bocor Halus",
              priceText: "Rp 25.000",
              priceValue: 25000,
              icon: Icons.error_outline,
            ),
            const SizedBox(height: 12),
            _buildIssueCard(
              title: "Ganti Ban Dalam",
              priceText: "Rp 50.000",
              priceValue: 50000,
              icon: Icons.build_outlined,
            ),
            const SizedBox(height: 12),
            _buildIssueCard(
              title: "Ban Luar Sobek",
              priceText: "Rp 75.000",
              priceValue: 75000,
              icon: Icons.flash_on_outlined,
            ),
            const SizedBox(height: 24),

            // UPLOAD PHOTO
            const Text(
              "Upload Photo of Tire",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                width: double.infinity,
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!, width: 2),
                  image: _imageBytes != null
                      ? DecorationImage(
                          image: MemoryImage(_imageBytes!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: _imageBytes == null
                    ? const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.grey,
                            size: 40,
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Tap to upload tire photo",
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                        ],
                      )
                    : Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          icon: const Icon(
                            Icons.cancel,
                            color: Colors.red,
                            size: 30,
                          ),
                          onPressed: () {
                            setState(() {
                              _imageBytes = null;
                            });
                          },
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 24),

            // ADDITIONAL NOTES (Pasang Controller di sini)
            const Text(
              "Additional Notes",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _noteController, // <-- INI PENTING BRO
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Describe the issue in more detail\n(optional)",
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.orange),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // TOMBOL FIND MECHANIC (Oper Estafet Data)
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _selectedIssue == null
                    ? null
                    : () {
                        // 2. OPER SEMUA DATA KE HALAMAN FINDING MECHANIC
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FindingMechanicScreen(
                              vehicleType: widget.vehicleType,
                              issueTitle: _selectedIssue!,
                              repairFee: _biayaTambal,
                              distanceFee: _biayaJarak,
                              note: _noteController.text, // Teks Note
                              imageBytes: _imageBytes, // File Gambar
                            ),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "Find Mechanic",
                  style: TextStyle(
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

  // Fungsi Helper Card Biarin Aja
  Widget _buildIssueCard({
    required String title,
    required String priceText,
    required int priceValue,
    required IconData icon,
  }) {
    bool isSelected = _selectedIssue == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIssue = title;
          _biayaTambal = priceValue;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange.withOpacity(0.05) : Colors.white,
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey[200]!,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.orange : Colors.grey,
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  Text(
                    priceText,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
