import 'package:flutter/material.dart';
import 'EmergencyContactsScreen.dart';
import 'LiveLocationScreen.dart';
import 'NearbyPlacesScreen.dart';
import 'AlertHistoryScreen.dart';
import 'SosEmergencyScreen.dart';

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});
  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SAKHI Dashboard"),
        backgroundColor: const Color(0xFF9C27B0),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // SOS BUTTON - NOW OPENS SOS SCREEN
            InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) => SosEmergencyScreen()));
              },
              borderRadius: BorderRadius.circular(15),
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFE64A19),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.sos, size: 40, color: Colors.white),
                    SizedBox(height: 8),
                    Text("EMERGENCY SOS", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // GRID - NOW OPENS REAL SCREENS
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _buildIconItem(context, Icons.location_on, "Live Location", Colors.blue, () {
                  Navigator.push(context, MaterialPageRoute(builder: (c) =>  LiveLocationScreen()));
                }),
                _buildIconItem(context, Icons.place, "Nearby Places", Colors.green, () {
                  Navigator.push(context, MaterialPageRoute(builder: (c) =>  NearbyPlacesScreen()));
                }),
                _buildIconItem(context, Icons.contacts, "Emergency\nContacts", Colors.orange, () {
                  Navigator.push(context, MaterialPageRoute(builder: (c) => EmergencyContactsScreen()));
                }),
                _buildIconItem(context, Icons.history, "Alert History", Colors.purple, () {
                  Navigator.push(context, MaterialPageRoute(builder: (c) => AlertHistoryScreen()));
                }),
              ],
            ),
            const SizedBox(height: 30),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Back to Login"),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildIconItem(BuildContext context, IconData icon, String title, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5,spreadRadius: 1)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 10, color: color),
            const SizedBox(height: 5),
            Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}