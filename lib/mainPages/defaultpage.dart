import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:driver_taxi/pages/navBar.dart';
import 'package:latlong2/latlong.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FlutterMap(
          children: [
            openStreetMapTileLayer,
            MarkerLayer(markers: [
              Marker(
                  point: LatLng(41.33881496601574, 69.33451926837344),
                  child: Icon(Icons.location_pin),
                  width: 60,
                  height: 60,
                  alignment: Alignment.center)
            ], ), 
               MarkerLayer(markers: [
              Marker(
                  point: LatLng(41.311239835081714, 69.2796195220904),
                  child: Icon(Icons.location_pin),
                  width: 60,
                  height: 60,
                  alignment: Alignment.center)f
            ]),
               MarkerLayer(markers: [
              Marker(
                  point: LatLng(41.711855412040464, 70.11162398951606),
                  child: Icon(Icons.location_pin),
                  width: 60,
                  height: 60,
                  alignment: Alignment.center)
            ]),
          ], 
          
          options: MapOptions(
            initialCenter: LatLng(41.3387344120592, 69.3345621837153),
            initialZoom: 11,
            interactionOptions:
                const InteractionOptions(flags: InteractiveFlag.doubleTapZoom),
          ),
           
          // 
        ),
        
      ),
      appBar: AppBar(
        title: Text("data"),
      ),
      drawer: Navbar(),
    );
    // ),
  }
}

TileLayer get openStreetMapTileLayer => TileLayer(
      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      userAgentPackageName: 'dev.fleaflet.flutter_map.example',
    );
