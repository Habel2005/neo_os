import 'package:flutter/material.dart';
import 'package:neo_os/features/auth/data/authforuser.dart';
import 'package:neo_os/features/auth/presentation/logorreg.dart';

class Home extends StatefulWidget {
  final String? name;
  const Home({super.key, required this.name});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  void logOut() async
  {
    await logout();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Home_auth()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: Text(
              'Welcome to Neo OS',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          ElevatedButton(onPressed: logOut, child: Text('Logout'))
        ],
      ),
    );
  }
}

class Home_auth extends StatefulWidget {
  const Home_auth({super.key});

  @override
  State<Home_auth> createState() => _Home_authState();
}

class _Home_authState extends State<Home_auth> {
  final Future<bool> islogin = checkLogin();
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: islogin,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        }
        return snapshot.data == true ? const Home(name: 'hi') : const Logorreg();
      },
    );
  }
}