import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  final String baseUrl = "http://10.144.213.218:4000/api/auth";

  // REGISTER
  Future<Map<String, dynamic>> register(Map<String, dynamic> userData) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(userData),
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 201 || response.statusCode == 200) {
        return {"success": true, "message": data['msg']};
      } else {
        return {"success": false, "message": data['msg'] ?? "Diiwaangelintu way fashilantay"};
      }
    } catch (e) {
      return {"success": false, "message": "Server-ka lama heli karo: $e"};
    }
  }

  // LOGIN
  Future<Map<String, dynamic>> login(String email, String password, String role) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password,
          "role": role,
        }),
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return {"success": true, "user": data['user'], "token": data['token']};
      } else {
        return {"success": false, "message": data['msg'] ?? "Login fashilmay"};
      }
    } catch (e) {
      return {"success": false, "message": "Cilad ayaa dhacday: $e"};
    }
  }
}