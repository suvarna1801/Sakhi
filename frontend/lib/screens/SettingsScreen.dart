import 'package:flutter/material.dart';
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings"), backgroundColor: const Color(0xFF9C27B0)),
      body: ListView(children: const [
        SwitchListTile(title: Text("Location Sharing"), value: true, onChanged: null),
        SwitchListTile(title: Text("Emergency Alerts"), value: true, onChanged: null),
        ListTile(title: Text("Privacy Policy")),
        ListTile(title: Text("Logout")),
      ]),
    );
  }
}