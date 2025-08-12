import 'package:flutter/material.dart';
import 'package:neo_os/features/onboarding/intro.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async{
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light
  ));

  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final seen = prefs.getBool('SeenIntro') ?? false;
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: IntroPage(introSeen: seen,),
  ));
}

