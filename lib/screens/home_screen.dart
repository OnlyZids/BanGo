import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:shared_preferences/shared_preferences.dart'; // IMPORT INI BRO
import 'package:bango/screens/issue_detail_screen.dart';
import 'package:bango/screens/order_history_screen.dart'; // Nanti kita bikin file ini

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedVehicle;

  // Variabel buat nyimpen nama asli user
  String _userName = "User";

  final Completer<GoogleMapController> _mapController =
      Completer<GoogleMapController>();
  final Location _locationService = Location();

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(-7.9224, 113.8218),
    zoom: 15.0,
  );

  Set<Marker> _markers = {
    const Marker(
      markerId: MarkerId('current_loc'),
      position: LatLng(-7.9224, 113.8218),
      infoWindow: InfoWindow(title: 'Lokasi Anda Saat Ini'),
    ),
  };

  @override
  void initState() {
    super.initState();
    _getUserLocation();
    _loadUserName(); // Panggil fungsi narik nama pas layar dibuka
  }

  // FUNGSI BUAT NARIK NAMA DARI MEMORI HP
  Future<void> _loadUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('user_name') ?? "Guest";
    });
  }

  Future<void> _getUserLocation() async {
    try {
      bool serviceEnabled = await _locationService.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await _locationService.requestService();
        if (!serviceEnabled) throw Exception("GPS dimatikan");
      }

      PermissionStatus permissionGranted = await _locationService
          .hasPermission();
      if (permissionGranted == PermissionStatus.denied) {
        permissionGranted = await _locationService.requestPermission();
        if (permissionGranted != PermissionStatus.granted) {
          throw Exception("Izin ditolak");
        }
      }

      LocationData locationData = await _locationService.getLocation();
      _updateMapPosition(
        LatLng(locationData.latitude!, locationData.longitude!),
      );
    } catch (e) {
      print("Menggunakan lokasi simulasi...");
      _updateMapPosition(const LatLng(-7.9224, 113.8218));
    }
  }

  void _updateMapPosition(LatLng position) async {
    setState(() {
      _markers = {
        Marker(
          markerId: const MarkerId('current_loc'),
          position: position,
          infoWindow: const InfoWindow(title: 'Lokasi Anda'),
        ),
      };
    });

    final GoogleMapController controller = await _mapController.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: position, zoom: 17.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. GOOGLE MAPS
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: _initialPosition,
            zoomControlsEnabled: false,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            onMapCreated: (GoogleMapController controller) {
              _mapController.complete(controller);
            },
            markers: _markers,
          ),

          // 2. TOP HEADER
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 10,
                left: 20,
                right: 20,
                bottom: 20,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.build,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Welcome",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          Text(
                            _userName, // <-- SEKARANG NAMANYA REAL DARI DATABASE
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.history, color: Colors.black87),
                        onPressed: () {
                          // PINDAH KE HALAMAN HISTORY
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const OrderHistoryScreen(),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.menu, color: Colors.black87),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: "Enter your location details",
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        prefixIconConstraints: BoxConstraints(minWidth: 40),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. TOMBOL LOKASI SAYA
          Positioned(
            bottom: 300,
            right: 20,
            child: FloatingActionButton(
              heroTag: "myLocationBtn",
              backgroundColor: Colors.white,
              onPressed: () {
                _getUserLocation();
              },
              child: const Icon(Icons.my_location, color: Colors.orange),
            ),
          ),

          // 4. BOTTOM SHEET
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Pilih Jenis Kendaraan",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Select your vehicle type",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _buildVehicleCard(
                          type: "Motorcycle",
                          icon: Icons.two_wheeler,
                          isSelected: _selectedVehicle == "Motorcycle",
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _buildVehicleCard(
                          type: "Car",
                          icon: Icons.directions_car,
                          isSelected: _selectedVehicle == "Car",
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _selectedVehicle == null
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => IssueDetailScreen(
                                    vehicleType: _selectedVehicle!,
                                  ),
                                ),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        disabledBackgroundColor: Colors.grey[200],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        "Pesan Tambal Ban",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _selectedVehicle == null
                              ? Colors.grey
                              : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleCard({
    required String type,
    required IconData icon,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedVehicle = type;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange.withOpacity(0.05) : Colors.white,
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 40,
              color: isSelected ? Colors.orange : Colors.grey[600],
            ),
            const SizedBox(height: 10),
            Text(
              type,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.orange : Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
