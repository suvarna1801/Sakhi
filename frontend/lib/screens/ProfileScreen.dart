import 'package:flutter/material.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile"), backgroundColor: const Color(0xFF9C27B0)),
      body: const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
        SizedBox(height: 10),
        Text("SAKHI User", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text("user@sakhi.com"),
      ])),
    );
  }
}