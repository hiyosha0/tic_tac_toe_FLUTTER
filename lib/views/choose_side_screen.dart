import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:tic_tac_toe/views/game_screen.dart';

class ChooseSideScreen extends StatefulWidget {
  final bool isAi;
  final String playerName;
  final String difficulty;
  const ChooseSideScreen({
    super.key,
    required this.isAi,
    required this.playerName,
    required this.difficulty,
  });

  @override
  State<ChooseSideScreen> createState() => _ChooseSideScreenState();
}

class _ChooseSideScreenState extends State<ChooseSideScreen> {
  String selectedSide = "x";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff622CEC),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Choose your side",
              style: GoogleFonts.bungee(fontSize: 30, color: Color(0xffFFD361)),
            ),
            SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Image.asset(
                      'assets/images/cross.png',
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                    Transform.scale(
                      scale: 1.5,
                      child: Radio(
                        value: "x",
                        groupValue: selectedSide,
                        onChanged: (value) {
                          setState(() {
                            selectedSide = value!;
                          });
                        },
                        activeColor: Color(0xffFFD361),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  children: [
                    Image.asset(
                      'assets/images/noughts.png',
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                    Transform.scale(
                      scale: 1.7,
                      child: Radio(
                        value: "o",
                        groupValue: selectedSide,
                        onChanged: (value) {
                          setState(() {
                            selectedSide = value!;
                          });
                        },
                        activeColor: Color(0xff61FFFF),
                      ),
                    ),
                  ],
                ),
              ],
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
                  MaterialPageRoute(
                    builder: (context) => GameScreen(
                      playerSide: selectedSide,
                      isAi: widget.isAi,
                      playerName: widget.playerName,
                      difficulty: widget.difficulty,
                    ),
                  ),
                );
              },

              label: Text(
                "continue",
                style: GoogleFonts.bungee(fontSize: 30, color: Colors.black),
              ),
              icon: HugeIcon(
                icon: HugeIcons.strokeRoundedGame,
                size: 30.0,
                color: Color(0x00000000),
                strokeWidth: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
