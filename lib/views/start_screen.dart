import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:tic_tac_toe/drawer_navigation.dart';
import 'package:tic_tac_toe/views/player_name_screen.dart';

class PlayModeScreen extends StatelessWidget {
  const PlayModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff622CEC),
      appBar: AppBar(
        backgroundColor: Color(0xff622CEC),
        iconTheme: IconThemeData(color: Color(0xffFFD361)),
        leading: Builder(
          builder: (context) => IconButton(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedMenuCircle,
              color: Color(0xffFFD361),
              size: 28.0,
              strokeWidth: 3,
            ),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer:
          DrawerNavigation(), // refactored as a reusable widget since it's used in multiple screens
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Tic Tac Toe',

              style: GoogleFonts.bungee(fontSize: 60, color: Color(0xffFFD361)),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Image.asset('assets/images/tic_logo.png', width: 300)],
            ),
            SizedBox(height: 50),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFFD361),
                elevation: 10,
                minimumSize: Size(280, 60),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PlayerNameScreen()),
                );
              },

              label: Text(
                "new game",
                style: GoogleFonts.bungee(fontSize: 30, color: Colors.black),
              ),
              icon: HugeIcon(
                icon: HugeIcons.strokeRoundedPlay,
                size: 30.0,
                color: Color(0x00000000),
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
