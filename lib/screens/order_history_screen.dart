import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  List<dynamic> _orders = [];
  bool _isLoading = true;

  final String baseUrl = "http://192.168.1.2:8000/api";

  @override
  void initState() {
    super.initState();
    _fetchHistory();
  }

  Future<void> _fetchHistory() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      if (token == null) return;

      final response = await http.get(
        Uri.parse('$baseUrl/orders'),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _orders = data['data'];
          _isLoading = false;
        });
      }
    } catch (e) {
      print("Error koneksi: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  String _formatRupiah(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  String _formatDate(String isoDate) {
    try {
      DateTime dt = DateTime.parse(isoDate).toLocal();
      List<String> months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', // ← "May" → "Mei"
        'Jul',
        'Agt',
        'Sep',
        'Okt',
        'Nov',
        'Des', // ← "Aug/Oct/Dec" → "Agt/Okt/Des"
      ];
      return "${dt.day} ${months[dt.month - 1]} ${dt.year} • ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    } catch (e) {
      return isoDate.substring(0, 10);
    }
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
          "Riwayat Pesanan", // ← "Order History"
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : _orders.isEmpty
          ? const Center(
              child: Text(
                "Belum ada riwayat pesanan nih bro!",
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(24.0),
              itemCount: _orders.length,
              itemBuilder: (context, index) {
                final order = _orders[index];

                // SESUDAHNYA (Biar ngebaca 'Motorcycle' dari orderan lama, dan 'Motor' dari orderan baru):
                bool isMotor =
                    (order['vehicle_type'] == 'Motorcycle' ||
                    order['vehicle_type'] == 'Motor');
                IconData vehicleIcon = isMotor
                    ? Icons.two_wheeler
                    : Icons.directions_car;
                Color vehicleColor = isMotor ? Colors.orange : Colors.blue;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _buildHistoryCard(
                    issueTitle: order['issue_title'],
                    date: _formatDate(order['created_at']),
                    mechanicName: "Ahmad Saputra",
                    totalCost:
                        "Rp ${_formatRupiah(int.parse(order['total_cost'].toString()))}",
                    icon: vehicleIcon,
                    iconColor: vehicleColor,
                    status: order['status'],
                    paymentMethod: order['payment_method'], // ← parameter baru
                    vehicleType: order['vehicle_type'], // ← parameter baru
                    note: order['note'] ?? '-', // ← parameter baru
                  ),
                );
              },
            ),
    );
  }

  Widget _buildHistoryCard({
    required String issueTitle,
    required String date,
    required String mechanicName,
    required String totalCost,
    required IconData icon,
    required Color iconColor,
    required String status,
    required String paymentMethod,
    required String vehicleType,
    required String note,
  }) {
    // SESUDAHNYA:
    String vehicleTypeId =
        (vehicleType == 'Motorcycle' || vehicleType == 'Motor')
        ? 'Motor'
        : 'Mobil';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Ikon Kendaraan + Judul + Status
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  issueTitle,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      status,
                      style: const TextStyle(
                        color: Colors.green,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Tanggal
          Padding(
            padding: const EdgeInsets.only(left: 44, top: 4, bottom: 16),
            child: Row(
              children: [
                const Icon(Icons.access_time, color: Colors.grey, size: 14),
                const SizedBox(width: 4),
                Text(
                  date,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),

          // Detail Pesanan
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[100]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Jenis Kendaraan
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Jenis Kendaraan", // ← "Vehicle Type"
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    Text(
                      vehicleTypeId,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Metode Pembayaran
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Metode Pembayaran", // ← "Payment Method"
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    Text(
                      paymentMethod,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Catatan
                const Text(
                  "Catatan", // ← "Note"
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(note, style: const TextStyle(fontSize: 13)),

                const Divider(height: 20),

                // Montir
                const Text(
                  "Montir", // ← "Mechanic"
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.orange,
                      child: Icon(Icons.person, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      mechanicName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Total Biaya
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Total Biaya", // ← "Total Cost"
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              Text(
                totalCost,
                style: const TextStyle(
                  color: Colors.orange,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
