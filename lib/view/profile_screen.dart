// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// class ProfileScreenUi extends StatefulWidget {
//   const new({super.key});

//   @override
//   State<ProfileScreenUi> createState() => _ProfileScreenUiState();
// }

// class _ProfileScreenUiState extends State<ProfileScreenUi> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Open Steet Map"), centerTitle: true),
//       body: FlutterMap(
//         options: MapOptions(
//           initialCenter: LatLng(24.90115, 67.11582),
//           initialZoom: 11,
//         ),
//         children: [
//           TileLayer(
//             // Bring your own tiles
//             urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // For demonstration only
//             userAgentPackageName: "mymap.org",
//             // And many more recommended properties!
//           ),
//           MarkerLayer(
//             markers: [
//               Marker(
//                 point: LatLng(24.90115, 67.11582),
//                 child: Icon(
//                   Icons.location_on_outlined,
//                   size: 50,
//                   color: Colors.red,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

// 1. Global list of markers (Millennium Mall pehle se add hai)
List<Marker> markers = [
  Marker(
    point: LatLng(24.90115, 67.11582), // Millennium Mall
    child: Icon(Icons.location_on, size: 40, color: Colors.red),
  ),
];

class ProfileScreenUi extends StatefulWidget {
  const ProfileScreenUi({super.key});

  @override
  State<ProfileScreenUi> createState() => _ProfileScreenUiState();
}

class _ProfileScreenUiState extends State<ProfileScreenUi> {
  // 2. Map ko move karne ke liye controller
  final MapController mapController = MapController();

  // 3. Current location lene aur map move karne ka simple function
  Future<void> getCurrentLocation() async {
    // Permission maangna (agar pehle se allow na ho)
    await Geolocator.requestPermission();

    // Longitude aur Latitude hasil karna
    Position position = await Geolocator.getCurrentPosition();
    LatLng currentLatLng = LatLng(position.latitude, position.longitude);

    // Global markers list mein current location ka marker add karna
    markers.add(
      Marker(
        point: currentLatLng,
        child: Icon(Icons.my_location, size: 35, color: Colors.blue),
      ),
    );

    // UI update karna taake naya marker nazar aaye
    setState(() {});

    // Map ko current location par le jana
    mapController.move(currentLatLng, 15);
  }

  void zoomIn() {
    mapController.move(
      mapController.camera.center,
      mapController.camera.zoom + 1,
    );
  }

  void zoomOut() {
    mapController.move(
      mapController.camera.center,
      mapController.camera.zoom - 1,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(onPressed: () {
            zoomIn();
          }, child: Icon(Icons.add)),
          FloatingActionButton(onPressed: () {
            zoomOut();
          }, child: Icon(Icons.remove)),
          FloatingActionButton(
            onPressed: getCurrentLocation,
            child: Icon(Icons.my_location),
          ),
        ],
      ),
      appBar: AppBar(title: Text("Open Street Map")),
      body: FlutterMap(
        mapController: mapController,
        options: MapOptions(
          initialCenter: LatLng(
            24.90115,
            67.11582,
          ), // Start mein Millennium Mall
          initialZoom: 13,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'mymap.org',
          ),
          MarkerLayer(markers: markers),
      PolylineLayer(
            polylines: [
              Polyline(
                points: markers.map((marker) => marker.point).toList(),
                strokeWidth: 4.0,
                color: Colors.blue,
              ),
            ],
          ),

        ],
      ),
    );
  }
}
