import 'package:flutter/material.dart';
class NearbyPlacesScreen extends StatelessWidget {
  const NearbyPlacesScreen({super.key});
  final List<String> places = const ["Police Station - 500m","Hospital - 1km","Women Helpline - 112","Safe Zone - Metro Station"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nearby Safe Places"), backgroundColor: Colors.orange),
      body: ListView.builder(
        itemCount: places.length,
        itemBuilder: (context,i) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(leading: const Icon(Icons.place, color: Colors.orange), title: Text(places[i])),
        ),
      ),
    );
  }
}