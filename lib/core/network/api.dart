import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:neo_os/features/auth/domain/user.dart';

class AuthApi {
  String u = "https://localhost:3000";

  Future<Map<String, dynamic>> loginUser(User user) async {
    final url = Uri.parse("$u/login");
    final res = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': user.email, 'password': user.password}),
    );

    final data = jsonDecode(res.body);

    if (res.statusCode == 200) {
      return data; // contains userId or other info
    } else {
      throw Exception(data['error']);
    }
  }

  Future<Map<String, dynamic>> registerUser(User user) async {
    final url = Uri.parse("$u/register");
    final res = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: {
        'username': user.username,
        'email': user.email,
        'password': user.password,
      },
    );

    final data = jsonDecode(res.body);

    if (res.statusCode == 200) {
      return data;
    } else {
      throw Exception(data['error']);
    }
  }
}
