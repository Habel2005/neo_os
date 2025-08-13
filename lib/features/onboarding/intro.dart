import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neo_os/features/auth/presentation/logorreg.dart';
import 'package:neo_os/features/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IntroPage extends StatefulWidget {
  final bool introSeen;
  const IntroPage({super.key, required this.introSeen});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  Widget build(BuildContext context) {
    return widget.introSeen ? Home_auth() : Onboard();
  }
}

//ONOARD SCREEN
class Onboard extends StatelessWidget {
  const Onboard({super.key});

  Future<void> _setIntro(BuildContext c) async
  {
    final pref = await SharedPreferences.getInstance();
    pref.setBool('SeenIntro', true);

    if (!c.mounted) return;
    Navigator.pushReplacement(c, MaterialPageRoute(builder: (_)=>Logorreg()));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: SvgPicture.asset(
            'assets/images/intro.svg',
            fit: BoxFit.cover, 
          ),
        ),
        Positioned(
          bottom: 120,
          right: 90,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              padding: EdgeInsets.zero,
              shadowColor: Colors.transparent,
            ),
            onPressed:()=> _setIntro(context),
            child: SvgPicture.asset('assets/icons/Button.svg', 
            fit: BoxFit.fill,
            )
          ),
        ),
      ],
    );
  }
}
