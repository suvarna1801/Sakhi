import 'package:flutter/material.dart';
class AlertHistoryScreen extends StatelessWidget {
  const AlertHistoryScreen({super.key});
  final List<Map<String,String>> history = const [
    {"time":"Today 10:30 AM","type":"SOS - Resolved"},
    {"time":"Yesterday 8:15 PM","type":"Fake Call Used"},
    {"time":"12 Oct 9:00 PM","type":"Location Shared"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Alert History"), backgroundColor: Colors.grey[800]),
      body: ListView.builder(
        itemCount: history.length,
        itemBuilder: (context,i) => ListTile(
          leading: const Icon(Icons.history),
          title: Text(history[i]["type"]!),
          subtitle: Text(history[i]["time"]!),
        ),
      ),
    );
  }
}