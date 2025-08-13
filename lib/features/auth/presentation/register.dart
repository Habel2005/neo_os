import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:neo_os/features/auth/data/authforuser.dart';
import 'package:neo_os/features/auth/domain/user.dart';
import 'package:neo_os/features/home.dart';
import 'package:neo_os/widgets/snackbar.dart';

class RegisterPage extends StatefulWidget {
  final VoidCallback? onToggle;
  const RegisterPage({super.key, this.onToggle});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController username = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  bool _isLoading = false;

  void Register(BuildContext c) async {
    setState(() {
      _isLoading = true;
    });
    if (username.text.isEmpty) {
      showCustomSnackBar(context, 'Username can\'t be empty');
      return;
    }
    if (email.text.isEmpty) {
      showCustomSnackBar(context, 'Email can\'t be empty');
      return;
    }
    if (password.text.isEmpty) {
      showCustomSnackBar(context, 'Password can\'t be empty');
      return;
    }

    if (password.text != confirmPassword.text) {
      showCustomSnackBar(context, 'Enter Same Password');
      return;
    }

    try {
      User user = await registerWithUser(
        username.text,
        email.text,
        password.text,
      );
      if (user.token != null) {
        await saveToken(user.token!);
        Navigator.pushReplacement(
          c,
          MaterialPageRoute(builder: (_) => Home(name: '')),
        );
      }
    } catch (e) {
      print(e.toString());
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
        Positioned.fill(child: SvgPicture.asset('assets/images/register.svg')),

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
                    'Register',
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

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'Username',
                    style: TextStyle(
                      fontSize: 16,
                      decoration: TextDecoration.none,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
              Stack(
                children: [
                  SvgPicture.asset('assets/icons/Text.svg'),
                  Material(
                    type: MaterialType.transparency,
                    child: TextField(
                      controller: username,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.symmetric(horizontal: 15),
                      ),
                    ),
                  ),
                ],
              ),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'Email',
                    style: TextStyle(
                      fontSize: 16,
                      decoration: TextDecoration.none,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
              Stack(
                children: [
                  SvgPicture.asset('assets/icons/Text.svg'),
                  Material(
                    type: MaterialType.transparency,
                    child: TextField(
                      controller: email,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.symmetric(horizontal: 15),
                      ),
                    ),
                  ),
                ],
              ),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 16,
                      decoration: TextDecoration.none,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
              Stack(
                children: [
                  SvgPicture.asset('assets/icons/Text.svg'),
                  Material(
                    type: MaterialType.transparency,
                    child: TextField(
                      controller: password,
                      obscureText: true,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.symmetric(horizontal: 15),
                      ),
                    ),
                  ),
                ],
              ),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'Confirm Password',
                    style: TextStyle(
                      fontSize: 15,
                      decoration: TextDecoration.none,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
              Stack(
                children: [
                  SvgPicture.asset('assets/icons/Text.svg'),
                  Material(
                    type: MaterialType.transparency,
                    child: TextField(
                      controller: confirmPassword,
                      obscureText: true,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.symmetric(horizontal: 15),
                      ),
                    ),
                  ),
                ],
              ),

              Align(
                alignment: AlignmentGeometry.centerRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ElevatedButton(
                    onPressed: _isLoading
                        ? null
                        : () {
                            Register(context);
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
                        : Text('Register'),
                  ),
                ),
              ),

              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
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
                      'Login',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 0, 70, 175),
                        fontSize: 14,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 130),
            ],
          ),
        ),
      ],
    );
  }
}
