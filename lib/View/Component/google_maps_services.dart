import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
class GoogleMapsServices extends StatefulWidget {
  const GoogleMapsServices({super.key});

  @override
  State<GoogleMapsServices> createState() => _GoogleMapsServicesState();
}

class _GoogleMapsServicesState extends State<GoogleMapsServices> {
  late GoogleMapController _mapController;
  final LatLng _center = const LatLng(1087 , -2187);
  void mapCreate(GoogleMapController controller){
    _mapController = controller;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GoogleMap(
        onMapCreated:mapCreate,
        initialCameraPosition:CameraPosition(target: _center , zoom: 11),
        myLocationButtonEnabled: true,
        myLocationEnabled: true,
      ),
    );
  }
}
