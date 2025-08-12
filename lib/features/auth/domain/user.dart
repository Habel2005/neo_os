import 'package:flutter/foundation.dart';

@immutable
class User {
  const User({
    required this.username,
    required this.email,
    required this.password,
  });

  final String username;
  final String email;
  final String password;

  Map<String,dynamic> toJson()
  {
    return {
      'username':username,
      'email':email,
      'password':password
    };
  }
}
