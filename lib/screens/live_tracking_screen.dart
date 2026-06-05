import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:bango/screens/checkout_screen.dart';

import 'package:bango/screens/mechanic_reviews_screen.dart';

import 'package:firebase_database/firebase_database.dart';

class LiveTrackingScreen extends StatefulWidget {
  final String vehicleType;
  final String issueTitle;
  final int repairFee;
  final int distanceFee;
  final String note;
  final Uint8List? imageBytes;
  final Map<String, dynamic> mechanicData;
  final String mechanicId;

  const LiveTrackingScreen({
    super.key,
    required this.vehicleType,
    required this.issueTitle,
    required this.repairFee,
    required this.distanceFee,
    required this.note,
    this.imageBytes,
    required this.mechanicData,
    required this.mechanicId,
  });

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  final Completer<GoogleMapController> _mapController =
      Completer<GoogleMapController>();
  final LatLng _userLocation = const LatLng(-8.1575886, 113.722782);

  late LatLng _mechanicLocation;
  late String _mechanicName;
  late String _mechanicPhone;
  late String _mechanicPlate;
  late double _mechanicRating;
  late int _reviewsCount;

  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};

  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref();
  StreamSubscription<DatabaseEvent>? _trackingSubscription;

  @override
  void initState() {
    super.initState();

    _mechanicLocation = LatLng(
      double.parse(widget.mechanicData['latitude'].toString()),
      double.parse(widget.mechanicData['longitude'].toString()),
    );
    _mechanicName = widget.mechanicData['name'];
    _mechanicPhone = widget.mechanicData['phone'];
    _mechanicPlate = widget.mechanicData['plate_number'];
    _mechanicRating = double.parse(widget.mechanicData['rating'].toString());

    _reviewsCount =
        int.tryParse(widget.mechanicData['reviews_count'].toString()) ?? 0;

    _setupMapData();
    _startRealtimeTracking();
  }

  void _startRealtimeTracking() {
    _trackingSubscription = _dbRef
        .child('tracking/${widget.mechanicId}')
        .onValue
        .listen((event) async {
          if (event.snapshot.value != null) {
            final data = Map<String, dynamic>.from(event.snapshot.value as Map);

            if (mounted) {
              setState(() {
                _mechanicLocation = LatLng(
                  double.parse(data['lat'].toString()),
                  double.parse(data['lng'].toString()),
                );
                _setupMapData();
              });

              final GoogleMapController controller =
                  await _mapController.future;
              controller.animateCamera(
                CameraUpdate.newLatLng(_mechanicLocation),
              );
            }
          }
        });
  }

  @override
  void dispose() {
    _trackingSubscription?.cancel();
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
        infoWindow: InfoWindow(title: _mechanicName),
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
                          "Montir Sedang Dalam Perjalanan!",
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
                                Text(
                                  _mechanicRating.toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            MechanicReviewsScreen(
                                              mechanicId: widget.mechanicId,
                                              mechanicName: _mechanicName,
                                              mechanicRating: _mechanicRating
                                                  .toString(),
                                              reviewsCount: _reviewsCount
                                                  .toString(),
                                            ),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    "• $_reviewsCount ulasan",
                                    style: const TextStyle(
                                      color: Colors.blue,
                                      decoration: TextDecoration.underline,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _makePhoneCall(_mechanicPhone),
                          icon: const Icon(Icons.phone, color: Colors.white),
                          label: const Text(
                            "Telepon",
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 14),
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
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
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
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.orange.withOpacity(0.08),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(
                            color: Colors.orange,
                            width: 1.5,
                          ),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            color: Colors.orange,
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "[Demo: Tandai Selesai]",
                            style: TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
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
}
