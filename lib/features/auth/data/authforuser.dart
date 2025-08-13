import 'package:neo_os/features/auth/domain/user.dart';
import 'package:neo_os/core/network/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

AuthApi api = AuthApi();


Future<void> saveToken(String token) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('auth_token', token);
}

Future<String?> getToken() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('auth_token');
}

Future<bool> checkLogin() async {
  final token = await getToken();
  if (token == null) return false;
  return await api.isTokenValid(token);
}

Future<void> logout() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('auth_token');
  // navigate to login
}

Future<User> loginWithEmail(String email, String password) async {
  final Map<String, dynamic> data = await api.loginUser(email, password);

  return User(
    uid: data['userid'],
    username: data['username'],
    email: email,
    password: password,
    token: data['token'], 
  );
}

Future<User> registerWithUser(String username, String email, String password) async {
  final Map<String, dynamic> data = await api.registerUser(username, email, password);

  return User(
    uid: data['userid'],
    username: username,
    email: email,
    password: password,
    token: data['token'], 
  );
}
