import 'package:flutter/material.dart';
import 'package:neo_os/features/auth/data/authforuser.dart';
import 'package:neo_os/features/auth/presentation/logorreg.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:neo_os/features/events/presentation/event.dart';

class Home extends StatefulWidget {
  final String? name;
  const Home({super.key, required this.name});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;
  PageController pages = PageController(); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 191, 213, 231), // AliceBlue
              Color.fromARGB(255, 255, 255, 255), // Gainsboro
            ],
          ),
        ),
        child: PageView(
          controller: pages,
          children: [
            Events(),
            Center(child: Text('Page 2')),
            Center(child: Text('Page 3')),
            Center(child: Text('Page 4')),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(.1)),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: GNav(
              rippleColor: const Color.fromARGB(255, 214, 234, 255)!,
              hoverColor: const Color.fromARGB(255, 206, 206, 206)!,
              gap: 12,
              activeColor: Colors.black,
              iconSize: 24,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: Duration(milliseconds: 400),
              tabBackgroundColor: Colors.grey[100]!,
              color: Colors.black,
              tabs: const [
                GButton(
                  icon: Icons.home_outlined,
                  text: 'Home',
                ),
                GButton(
                  icon: Icons.favorite_border,
                  text: 'Likes',
                ),
                GButton(
                  icon: Icons.search,
                  text: 'Search',
                ),
                GButton(
                  icon: Icons.person_outline,
                  text: 'Profile',
                ),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
                pages.jumpToPage(_selectedIndex);
              },
            ),
          ),
        ),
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
