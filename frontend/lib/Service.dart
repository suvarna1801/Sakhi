import 'dart:convert';
import 'package:http/http.dart' as http;

class Api {
  static const String baseUrl = "http://10.0.2.2:5000/api";

  static Future<Map> login(String email, String password) async {
    final res = await http.post(Uri.parse("$baseUrl/auth/login"),
      headers: {"Content-Type":"application/json"},
      body: jsonEncode({"email":email,"password":password}));
    return jsonDecode(res.body);
  }
  static Future<Map> signup(String name, String email, String password, String phone) async {
    final res = await http.post(Uri.parse("$baseUrl/auth/signup"),
      headers: {"Content-Type":"application/json"},
      body: jsonEncode({"name":name,"email":email,"password":password,"phone":phone}));
    return jsonDecode(res.body);
  }
  static Future<void> sendSos(String token, double lat, double lng) async {
    await http.post(Uri.parse("$baseUrl/alerts"),
      headers: {"Content-Type":"application/json","Authorization":"Bearer $token"},
      body: jsonEncode({"type":"SOS","location":{"lat":lat,"lng":lng}}));
  }
}