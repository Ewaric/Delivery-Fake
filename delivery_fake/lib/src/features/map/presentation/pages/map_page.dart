import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPage extends StatelessWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mapa de Entrega")),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(-23.5505, -46.6333), // SP
          zoom: 14,
        ),
        markers: {
          const Marker(
            markerId: MarkerId("entregador"),
            position: LatLng(-23.5510, -46.6340),
          ),
        },
      ),
    );
  }
}
