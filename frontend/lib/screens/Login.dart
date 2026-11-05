import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'HomeDashboard.dart';

class Login extends StatefulWidget {
  const Login({super.key});
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  bool showPass = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            children: [
              SizedBox(height: 40),
              Container(
                width: 100, height: 100,
                decoration: BoxDecoration(color: Color(0xFF9C27B0), shape: BoxShape.circle),
                child: Icon(Icons.shield_rounded, size: 20, color: Colors.white),
              ),
              SizedBox(height: 20),
              Text("Welcome to SAKHI", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              Text("Your Safety Companion", style: TextStyle(color: Colors.grey)),
              SizedBox(height: 40),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: passController,
                obscureText: !showPass,
                decoration: InputDecoration(
                  labelText: "Password",
                  prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(showPass ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => setState(() => showPass = !showPass),
                  ),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              SizedBox(height: 10),
              Align(alignment: Alignment.centerRight, child: Text("Forgot Password?", style: TextStyle(color: Color(0xFF9C27B0)))),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity, height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF9C27B0), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: () async {
                    // Go to Home Dashboard
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool('isLoggedIn', true);
Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const HomeDashboard()));                 },
                  child: Text("LOGIN", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              SizedBox(height: 20),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text("Don't have account? "),
                Text("Sign Up", style: TextStyle(color: Color(0xFF9C27B0), fontWeight: FontWeight.bold)),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}