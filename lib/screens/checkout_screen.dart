import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bango/screens/review_screen.dart'; // Sesuaikan foldernya ya bro
import 'dart:typed_data';

class CheckoutScreen extends StatefulWidget {
  final String vehicleType;
  final String issueTitle;
  final int repairFee;
  final int distanceFee;
  final String note;
  final Uint8List? imageBytes;
  final String mechanicName;

  const CheckoutScreen({
    super.key,
    required this.vehicleType,
    required this.issueTitle,
    required this.repairFee,
    required this.distanceFee,
    required this.note,
    this.imageBytes,
    required this.mechanicName,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String? _selectedPayment;
  bool _isLoading = false;

  // ============================================================
  // UBAH IP INI PAKAI IPv4 LAPTOP KAMU YANG SEKARANG
  // ============================================================
  final String baseUrl = "http://192.168.101.139:8000/api";

  // Fungsi helper buat format Rupiah
  String _formatRupiah(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  // Fungsi buat ngirim order ke Laravel
  Future<void> _submitOrder(int totalAmount) async {
    setState(() {
      _isLoading = true;
    });

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      // 1. Siapin Multipart Request
      var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/orders'));
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Accept'] = 'application/json';

      // 2. Masukin data teks
      request.fields['vehicle_type'] = widget.vehicleType;
      request.fields['issue_title'] = widget.issueTitle;
      request.fields['total_cost'] = totalAmount.toString();
      request.fields['payment_method'] = _selectedPayment!;

      // Cek kalau ada note, baru dikirim
      if (widget.note.isNotEmpty) {
        request.fields['note'] = widget.note;
      }

      // 3. Masukin data gambar (kalau user masukin foto)
      if (widget.imageBytes != null) {
        request.files.add(
          http.MultipartFile.fromBytes(
            'image', // Nama kolom di Laravel
            widget.imageBytes!,
            filename: 'tire_issue_${DateTime.now().millisecondsSinceEpoch}.jpg',
          ),
        );
      }

      // 4. Kirim ke Laravel
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      var data = jsonDecode(response.body);

      if (response.statusCode == 201 && data['status'] == 'success') {
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  ReviewScreen(mechanicName: widget.mechanicName),
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(data['message'] ?? "Gagal menyimpan pesanan!"),
              backgroundColor: Colors.red,
            ),
          );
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
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    int totalAmount = widget.repairFee + widget.distanceFee;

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
          "Payment",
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
            // 1. Success Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.05),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_outline, color: Colors.green),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Service Completed!",
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Your tire has been successfully repaired.",
                          style: TextStyle(color: Colors.green, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // 2. Payment Summary
            const Text(
              "Payment Summary",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Repair Fee",
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text(
                        "Rp ${_formatRupiah(widget.repairFee)}",
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Distance Fee (1.2 km)",
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text(
                        "Rp ${_formatRupiah(widget.distanceFee)}",
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(height: 1, thickness: 1),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total Amount",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "Rp ${_formatRupiah(totalAmount)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // 3. Select Payment Method
            const Text(
              "Select Payment Method",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildPaymentOption(title: "Cash", icon: Icons.payments_outlined),
            const SizedBox(height: 12),
            _buildPaymentOption(title: "QRIS", icon: Icons.qr_code_scanner),
            const SizedBox(height: 12),
            _buildPaymentOption(
              title: "E-Wallet",
              icon: Icons.account_balance_wallet_outlined,
            ),

            const SizedBox(height: 40),

            // 4. Confirm Payment Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: (_selectedPayment == null || _isLoading)
                    ? null
                    : () {
                        // JALANKAN FUNGSI SUBMIT KE LARAVEL
                        _submitOrder(totalAmount);
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  disabledBackgroundColor: Colors.grey[200],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.orange)
                    : Text(
                        "Confirm Payment - Rp ${_formatRupiah(totalAmount)}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _selectedPayment == null
                              ? Colors.grey
                              : Colors.white,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget custom buat milih pembayaran
  Widget _buildPaymentOption({required String title, required IconData icon}) {
    bool isSelected = _selectedPayment == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPayment = title;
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
              color: isSelected ? Colors.orange : Colors.grey[600],
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: Colors.black87,
                ),
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.orange, size: 20),
          ],
        ),
      ),
    );
  }
}
