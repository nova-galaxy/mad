//dependencies:
//flutter:
//  sdk: flutter
//google_maps_flutter: ^2.5.0
  

//in android/app/src/main/AndroidManifest.xml, add:

//<meta-data
//  android:name="com.google.android.geo.API_KEY"
//  android:value="YOUR_API_KEY"/>

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MapPage(),
    );
  }
}

class MapPage extends StatefulWidget {
  @override
  _MapPageState createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  late GoogleMapController mapController;

  final LatLng center = LatLng(13.0827, 80.2707);

  final Set<Marker> markers = {
    Marker(
      markerId: MarkerId("hotel1"),
      position: LatLng(13.0827, 80.2707),
      infoWindow: InfoWindow(title: "Hotel A"),
    ),
    Marker(
      markerId: MarkerId("hotel2"),
      position: LatLng(13.0850, 80.2750),
      infoWindow: InfoWindow(title: "Hotel B"),
    ),
  };

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Nearby Hotels"),
      ),
      body: GoogleMap(
        onMapCreated: onMapCreated,
        initialCameraPosition: CameraPosition(
          target: center,
          zoom: 14,
        ),
        markers: markers,
      ),
    );
  }
}