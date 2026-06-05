import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bango/screens/review_screen.dart';
import 'package:url_launcher/url_launcher.dart';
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
  String? _expandedCategory;
  bool _isLoading = false;

  final String baseUrl = "http://192.168.1.2:8000/api";

  String _formatRupiah(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  Future<void> _submitOrder(int totalAmount) async {
    setState(() => _isLoading = true);
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/orders'));
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Accept'] = 'application/json';

      request.fields['vehicle_type'] = widget.vehicleType;
      request.fields['issue_title'] = widget.issueTitle;
      request.fields['total_cost'] = totalAmount.toString();
      request.fields['payment_method'] = _selectedPayment!;

      if (widget.note.isNotEmpty) request.fields['note'] = widget.note;

      if (widget.imageBytes != null) {
        request.files.add(
          http.MultipartFile.fromBytes(
            'image',
            widget.imageBytes!,
            filename: 'tire_issue_${DateTime.now().millisecondsSinceEpoch}.jpg',
          ),
        );
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      var data = jsonDecode(response.body);

      if (response.statusCode == 201 && data['status'] == 'success') {
        if (mounted) {
          // 1. Ambil URL Midtrans dari Laravel
          final String midtransUrl = data['payment_url'];

          // 2. Buka URL Pembayaran pakai WebView internal bawaan Flutter
          final Uri paymentUri = Uri.parse(midtransUrl);

          if (await canLaunchUrl(paymentUri)) {
            await launchUrl(
              paymentUri,
              mode: LaunchMode.inAppWebView, // 👇 GANTI JADI INI
              webViewConfiguration: const WebViewConfiguration(
                enableJavaScript:
                    true, // 👇 WAJIB TRUE BIAR MIDTRANS BISA DIKLIK
              ),
            );
          }

          // 3. Pindah ke halaman Review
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
      setState(() => _isLoading = false);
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
          "Pembayaran",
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
            // Banner Sukses
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.05),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_circle_outline, color: Colors.green),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Servis Selesai!",
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Ban kamu telah berhasil diperbaiki.",
                          style: TextStyle(color: Colors.green, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Ringkasan
            const Text(
              "Ringkasan Pembayaran",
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
                        "Biaya Perbaikan",
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text("Rp ${_formatRupiah(widget.repairFee)}"),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Biaya Jarak (1.2 km)",
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text("Rp ${_formatRupiah(widget.distanceFee)}"),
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
                        "Total Pembayaran",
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

            // Metode Pembayaran
            const Text(
              "Pilih Metode Pembayaran",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // TUNAI
            _buildCategoryOption(title: "Tunai", icon: Icons.payments_outlined),
            const SizedBox(height: 12),

            // TRANSFER BANK
            _buildCategoryOption(
              title: "Transfer Bank",
              icon: Icons.account_balance_outlined,
              subOptions: ["BCA", "BRI", "BNI", "Mandiri"],
            ),
            const SizedBox(height: 12),

            // DOMPET DIGITAL
            _buildCategoryOption(
              title: "Dompet Digital",
              icon: Icons.account_balance_wallet_outlined,
              subOptions: ["DANA", "OVO", "GoPay", "LinkAja"],
            ),

            const SizedBox(height: 40),

            // Tombol Konfirmasi
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: (_selectedPayment == null || _isLoading)
                    ? null
                    : () => _submitOrder(totalAmount),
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
                        "Konfirmasi Pembayaran - Rp ${_formatRupiah(totalAmount)}",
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

  Widget _buildCategoryOption({
    required String title,
    required IconData icon,
    List<String>? subOptions,
  }) {
    bool isExpanded = _expandedCategory == title;
    bool isCategorySelected =
        _selectedPayment != null &&
        (subOptions?.contains(_selectedPayment) ?? _selectedPayment == title);

    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              if (subOptions != null) {
                _expandedCategory = isExpanded ? null : title;
              } else {
                _selectedPayment = title;
                _expandedCategory = null;
              }
            });
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isCategorySelected
                  ? Colors.orange.withOpacity(0.05)
                  : Colors.white,
              border: Border.all(
                color: isCategorySelected ? Colors.orange : Colors.grey[200]!,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isCategorySelected ? Colors.orange : Colors.grey[600],
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isCategorySelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
                if (subOptions != null)
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.grey,
                  )
                else if (isCategorySelected)
                  const Icon(
                    Icons.check_circle,
                    color: Colors.orange,
                    size: 20,
                  ),
              ],
            ),
          ),
        ),
        if (isExpanded && subOptions != null)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 16),
            child: Column(
              children: subOptions
                  .map((option) => _buildSubOption(option))
                  .toList(),
            ),
          ),
      ],
    );
  }

  Widget _buildSubOption(String optionName) {
    bool isSelected = _selectedPayment == optionName;
    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = optionName),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange.withOpacity(0.1) : Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.transparent,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              optionName,
              style: TextStyle(
                fontSize: 13,
                color: isSelected ? Colors.orange : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            if (isSelected)
              const Icon(Icons.check, color: Colors.orange, size: 16),
          ],
        ),
      ),
    );
  }
}
