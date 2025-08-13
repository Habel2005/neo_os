import 'package:flutter/foundation.dart';

@immutable
class User {
  const User({
    required this.uid,
    required this.username,
    required this.email,
    required this.password,
    this.token,
  });

  final String uid;
  final String username;
  final String email;
  final String password;
  final String? token;

  Map<String,dynamic> toJson()
  {
    return {
      'uid': uid,
      'username':username,
      'email':email,
      'password':password
    };
  }
}

