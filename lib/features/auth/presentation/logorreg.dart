import 'package:flutter/material.dart';
import 'package:neo_os/features/auth/presentation/login.dart';
import 'package:neo_os/features/auth/presentation/register.dart';

class Logorreg extends StatefulWidget {
  const Logorreg({super.key});

  @override
  State<Logorreg> createState() => _LogorregState();
}

class _LogorregState extends State<Logorreg> {
  bool showLogin = true;

  void toggleView() {
    setState(() {
      showLogin = !showLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    return showLogin
        ? LoginPage(onToggle: toggleView)
        : RegisterPage(onToggle: toggleView);
  }
}