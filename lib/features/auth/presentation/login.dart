import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neo_os/features/auth/data/authforuser.dart';
import 'package:neo_os/features/auth/domain/user.dart';
import 'package:neo_os/features/home.dart';
import 'package:neo_os/widgets/snackbar.dart';
import 'package:neo_os/widgets/text.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback? onToggle;
  const LoginPage({super.key, this.onToggle});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late TextEditingController email;
  late TextEditingController password;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    email = TextEditingController();
    password = TextEditingController();
  }

  void login(BuildContext c) async {
    if(email.text.isEmpty){
      showCustomSnackBar(context, 'Email can\'t be empty');
      return;
    }
    if(password.text.isEmpty){
      showCustomSnackBar(context, 'Password can\'t be empty');
      return;
    }

    setState(() {
      _isLoading = true; // Start loading
    });
    try {
      User user = await loginWithEmail(email.text, password.text);
      if (user.token != null) {
        await saveToken(user.token!);
        Navigator.pushReplacement(
          c,
          MaterialPageRoute(builder: (_) => Home(name: '')),
        );
      }
    } catch (e) {
      showCustomSnackBar(context, e.toString());
    } finally {
      setState(() {
        _isLoading = false; // Stop loading
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: SvgPicture.asset('assets/images/login.svg')),

        Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: 10,
            children: [
              Align(
                alignment: AlignmentGeometry.centerRight,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    'Login',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      decoration: TextDecoration.none,
                      fontSize: 44,
                      foreground: Paint()
                        ..shader = LinearGradient(
                          colors: [
                            const Color.fromARGB(255, 3, 130, 194),
                            const Color.fromARGB(255, 62, 87, 109),
                          ],
                        ).createShader(Rect.fromLTWH(0, 0, 500, 520)),
                    ),
                  ),
                ),
              ),

              TextFieldWidget(email, 'Email',false),

              TextFieldWidget(password, 'Password',true),

              Align(
                alignment: AlignmentGeometry.centerRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ElevatedButton(
                    onPressed: _isLoading
                        ? null
                        : () {
                            // Disable button while loading
                            login(context);
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 158, 184, 230),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.all(
                          Radius.circular(10),
                        ),
                      ),
                    ),
                    child: _isLoading
                        ? SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text('Login',style: TextStyle(fontFamily: 'Poppins'),),
                  ),
                ),
              ),

              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don\'t have account?',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  SizedBox(width: 5),
                  GestureDetector(
                    onTap: widget.onToggle,
                    child: Text(
                      'Register',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 0, 70, 175),
                        fontSize: 14,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 150),
            ],
          ),
        ),
      ],
    );
  }
}
