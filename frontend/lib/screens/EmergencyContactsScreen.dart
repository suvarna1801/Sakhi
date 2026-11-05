import 'package:flutter/material.dart';
class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({super.key});
  @override
  State<EmergencyContactsScreen> createState() => _EmergencyContactsScreenState();
}
class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  final List<Map<String,String>> contacts = [
    {"name":"Mom","phone":"8310351812"},
    {"name":"Dad","phone":"9686045635"},
    {"name":"friend","phone":"7022528706"},
    {"name":"Police","phone":"100"},
  ];
  final nameC = TextEditingController();
  final phoneC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Emergency Contacts"), backgroundColor: const Color(0xFF9C27B0)),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context,i) => ListTile(
              leading: const Icon(Icons.person),
              title: Text(contacts[i]["name"]!),
              subtitle: Text(contacts[i]["phone"]!),
              trailing: IconButton(icon: const Icon(Icons.call, color: Colors.green), onPressed: () {}),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Expanded(child: TextField(controller: nameC, decoration: const InputDecoration(hintText: "Name"))),
            const SizedBox(width: 8),
            Expanded(child: TextField(controller: phoneC, decoration: const InputDecoration(hintText: "Phone"))),
            IconButton(icon: const Icon(Icons.add, color: Colors.purple), onPressed: () {
              setState(()=> contacts.add({"name":nameC.text,"phone":phoneC.text}));
              nameC.clear(); phoneC.clear();
            })
          ]),
        )
      ]),
    );
  }
}