import 'package:flutter/material.dart';
class LiveLocationScreen extends StatelessWidget {
  const LiveLocationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Live Location Sharing"), backgroundColor: Colors.blue),
      body: const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.location_on, size: 80, color: Colors.blue),
        SizedBox(height: 10),
        Text("Your live location is being shared", style: TextStyle(fontSize: 18)),
        SizedBox(height: 20),
        Text("Lat: 12.9716, Lng: 77.5946", style: TextStyle(color: Colors.grey)),
      ])),
    );
  }
}