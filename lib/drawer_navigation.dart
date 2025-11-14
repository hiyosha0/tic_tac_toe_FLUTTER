import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:tic_tac_toe/views/about_screen.dart';
import 'package:tic_tac_toe/views/leaderboard_screen.dart';
import 'package:tic_tac_toe/views/start_screen.dart';

class DrawerNavigation extends StatelessWidget {
  const DrawerNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xff4018A4),
      child: ListView(
        children: [
          DrawerHeader(child: Image.asset('assets/images/tic_logo.png')),
          ListTile(
            leading: const HugeIcon(
              icon: HugeIcons.strokeRoundedHome08,
              size: 30.0,
              color: Color(0xffFFD361),
              strokeWidth: 2,
            ),
            title: Text(
              'Home',
              style: GoogleFonts.bungee(fontSize: 20, color: Colors.white),
            ),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const PlayModeScreen()),
              );
            },
          ),
          ListTile(
            leading: const HugeIcon(
              icon: HugeIcons.strokeRoundedRacingFlag,
              size: 30.0,
              color: Color(0xffFFD361),
              strokeWidth: 2,
            ),
            title: Text(
              'Leaderboard',
              style: GoogleFonts.bungee(fontSize: 20, color: Colors.white),
            ),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const LeaderboardScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const HugeIcon(
              icon: HugeIcons.strokeRoundedSuperMario,
              size: 30.0,
              color: Color(0xffFFD361),
              strokeWidth: 2,
            ),
            title: Text(
              'About',
              style: GoogleFonts.bungee(fontSize: 20, color: Colors.white),
            ),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const AboutPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
