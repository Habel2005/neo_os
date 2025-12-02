import 'package:flutter/material.dart';
import 'package:neo_os/features/auth/data/authforuser.dart';
import 'package:neo_os/features/home.dart';

class Events extends StatefulWidget {
  const Events({super.key});

  @override
  State<Events> createState() => _EventsState();
}

class _EventsState extends State<Events> {
    void logOut(BuildContext context) async {
    await logout();

    if(!context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Home_auth()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Center(child: ElevatedButton(onPressed: (){logOut(context);}, child: Text('Log Out')));
  }
}