import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:bango/screens/checkout_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class LiveTrackingScreen extends StatefulWidget {
  final String vehicleType;
  final String issueTitle;
  final int repairFee;
  final int distanceFee;
  final String note;
  final Uint8List? imageBytes;

  // WADAH PENAMPUNG DATA MEKANIK DARI LARAVEL
  final Map<String, dynamic> mechanicData;

  const LiveTrackingScreen({
    super.key,
    required this.vehicleType,
    required this.issueTitle,
    required this.repairFee,
    required this.distanceFee,
    required this.note,
    this.imageBytes,
    required this.mechanicData,
  });

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  final Completer<GoogleMapController> _mapController =
      Completer<GoogleMapController>();

  final LatLng _userLocation = const LatLng(-7.9224, 113.8218);

  // Variabel buat nampung info mekanik
  late LatLng _mechanicLocation;
  late String _mechanicName;
  late String _mechanicPhone;
  late String _mechanicPlate;
  late double _mechanicRating;

  Timer? _timer;
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};

  @override
  void initState() {
    super.initState();

    // MASUKIN DATA DARI DATABASE KE DALAM VARIABEL
    _mechanicLocation = LatLng(
      double.parse(widget.mechanicData['latitude'].toString()),
      double.parse(widget.mechanicData['longitude'].toString()),
    );
    _mechanicName = widget.mechanicData['name'];
    _mechanicPhone = widget.mechanicData['phone'];
    _mechanicPlate = widget.mechanicData['plate_number'];
    _mechanicRating = double.parse(widget.mechanicData['rating'].toString());

    _setupMapData();
    _startSimulatedMovement();
  }

  void _startSimulatedMovement() {
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      setState(() {
        double newLat =
            _mechanicLocation.latitude +
            (_userLocation.latitude - _mechanicLocation.latitude) * 0.1;
        double newLng =
            _mechanicLocation.longitude +
            (_userLocation.longitude - _mechanicLocation.longitude) * 0.1;
        _mechanicLocation = LatLng(newLat, newLng);
        _setupMapData();
      });

      if ((_mechanicLocation.latitude - _userLocation.latitude).abs() <
          0.0001) {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _setupMapData() {
    _markers = {
      Marker(
        markerId: const MarkerId('user_loc'),
        position: _userLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
      Marker(
        markerId: const MarkerId('mechanic_loc'),
        position: _mechanicLocation,
        infoWindow: InfoWindow(
          title: _mechanicName,
        ), // Info Window pake nama asli
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
      ),
    };

    _polylines = {
      Polyline(
        polylineId: const PolylineId('route'),
        color: Colors.orange,
        width: 4,
        points: [_mechanicLocation, _userLocation],
        patterns: [PatternItem.dash(20), PatternItem.gap(10)],
      ),
    };
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      print('Gagal membuka telepon: $launchUri');
    }
  }

  Future<void> _openWhatsApp(String phoneNumber) async {
    final String cleanNumber = phoneNumber.replaceAll('+', '');
    final Uri whatsappUri = Uri.parse(
      'https://wa.me/$cleanNumber?text=Halo%20Mas%20${_mechanicName},%20saya%20yang%20pesan%20tambal%20ban%20di%20BanGo.',
    );

    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } else {
      print('Gagal membuka WhatsApp: $whatsappUri');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: CameraPosition(
              target: LatLng(
                (_userLocation.latitude + _mechanicLocation.latitude) / 2,
                (_userLocation.longitude + _mechanicLocation.longitude) / 2,
              ),
              zoom: 14.5,
            ),
            zoomControlsEnabled: false,
            markers: _markers,
            polylines: _polylines,
            onMapCreated: (GoogleMapController controller) {
              _mapController.complete(controller);
            },
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ),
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
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Mechanic On The Way!",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(
                          Icons.rocket_launch,
                          color: Colors.green,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.orange,
                        child: Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // NAMA MEKANIK REAL
                            Text(
                              _mechanicName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Colors.orange,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                // RATING MEKANIK REAL
                                Text(
                                  _mechanicRating.toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text(
                                  " • 234 reviews",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                            // PLAT NOMOR REAL
                            Text(
                              _mechanicPlate,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.05),
                      border: Border.all(color: Colors.orange.withOpacity(0.2)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const Column(
                          children: [
                            Text(
                              "Estimated Arrival",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "5 mins",
                              style: TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 1,
                          height: 30,
                          color: Colors.grey[300],
                        ),
                        const Column(
                          children: [
                            Text(
                              "Distance",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "1.2 km",
                              style: TextStyle(
                                color: Colors.black87,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _makePhoneCall(_mechanicPhone),
                          icon: const Icon(Icons.phone, color: Colors.white),
                          label: const Text(
                            "Call",
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _openWhatsApp(_mechanicPhone),
                          icon: const Icon(
                            Icons.chat_bubble_outline,
                            color: Colors.white,
                          ),
                          label: const Text(
                            "Chat",
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CheckoutScreen(
                            vehicleType: widget.vehicleType,
                            issueTitle: widget.issueTitle,
                            repairFee: widget.repairFee,
                            distanceFee: widget.distanceFee,
                            note: widget.note,
                            imageBytes: widget.imageBytes,
                            mechanicName: _mechanicName,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      "[Demo: Mark as Complete]",
                      style: TextStyle(color: Colors.grey),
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
}
