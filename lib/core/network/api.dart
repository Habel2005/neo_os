import 'package:http/http.dart' as http;
import 'dart:convert';

class AuthApi {
  String u = "http://10.0.2.2:3000";

  Future<Map<String, dynamic>> loginUser(String email, String password) async {
    final url = Uri.parse("$u/login");
    final res = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = jsonDecode(res.body);

    if (res.statusCode == 200) {
      return data; // contains userId or other info
    } else {
      throw Exception(data['error']);
    }
  }

  Future<Map<String, dynamic>> registerUser(
    String user,
    String email,
    String password,
  ) async {
    final url = Uri.parse("$u/register");
    final res = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': user, 'email': email, 'password': password}),
    );

    final data = jsonDecode(res.body);

    if (res.statusCode == 200) {
      return data;
    } else {
      throw Exception(data['error']);
    }
  }

  Future<bool> isTokenValid(String token) async {
    final res = await http.get(
      Uri.parse("$u/verifyToken"),
      headers: {'Authorization': 'Bearer $token'},
    );
    return res.statusCode == 200;
  }
}
