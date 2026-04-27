import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../theme/app_theme.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.white.withAlpha(200),
        elevation: 0,
        title: const Text('Spot Ngopi', style: TextStyle(color: AppTheme.black, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: AppTheme.black),
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: const LatLng(-6.200000, 106.816666), // Contoh posisi awal (Jakarta)
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            // Menggunakan provider map gratis (OpenStreetMap)
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.kosmastur.app',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: const LatLng(-6.200000, 106.816666),
                width: 80,
                height: 80,
                child: const Icon(Icons.location_on, color: AppTheme.black, size: 40),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Fungsi melempar titik lokasi baru
        },
        backgroundColor: AppTheme.black,
        icon: const Icon(Icons.search, color: AppTheme.white),
        label: const Text('Cari Cafe', style: TextStyle(color: AppTheme.white)),
      ),
    );
  }
}
