import 'package:flutter/material.dart';
class SosEmergencyScreen extends StatelessWidget {
  const SosEmergencyScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      appBar: AppBar(title: const Text("SOS Emergency"), backgroundColor: Colors.red),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.sos, size: 100, color: Colors.white),
          const SizedBox(height: 20),
          const Text("Press and hold to send SOS", style: TextStyle(color: Colors.white, fontSize: 18)),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              // TODO: call Api.sendSos(token, lat, lng)
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("SOS Sent to Emergency Contacts!")));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.red, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20)),
            child: const Text("SEND SOS NOW", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          )
        ]),
      ),
    );
  }
}