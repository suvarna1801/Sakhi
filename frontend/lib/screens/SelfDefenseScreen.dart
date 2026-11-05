import 'package:flutter/material.dart';
class SelfDefenseScreen extends StatelessWidget {
  const SelfDefenseScreen({super.key});
  final List<String> tips = const [
    "1. Stay aware of surroundings",
    "2. Keep pepper spray accessible",
    "3. Trust your instincts",
    "4. Use SAKHI SOS if in danger",
    "5. Practice self-defense weekly"
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Self Defense Tips"), backgroundColor: Colors.teal),
      body: ListView.builder(
        itemCount: tips.length,
        itemBuilder: (context,i) => ListTile(leading: const Icon(Icons.shield), title: Text(tips[i])),
      ),
    );
  }
}