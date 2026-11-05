import 'package:flutter/material.dart';
class FakeCallScreen extends StatelessWidget {
  const FakeCallScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fake Call"), backgroundColor: Colors.purple),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
          const SizedBox(height: 10),
          const Text("Mom", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text("Incoming fake call in 10 sec..."),
          const SizedBox(height: 30),
          ElevatedButton(onPressed: ()=> Navigator.pop(context), child: const Text("Start Fake Call")),
        ]),
      ),
    );
  }
}