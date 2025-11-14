import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:tic_tac_toe/views/difficulty_screen.dart';

class PlayerNameScreen extends StatefulWidget {
  const PlayerNameScreen({super.key});

  @override
  State<PlayerNameScreen> createState() => _PlayerNameScreenState();
}

class _PlayerNameScreenState extends State<PlayerNameScreen> {
  final _textController = TextEditingController();

  String playerName = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff622CEC),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Enter Player Name',
                style: GoogleFonts.bungee(
                  fontSize: 30,
                  color: Color(0xffFFD361),
                ),
              ),
              SizedBox(height: 50),
              TextField(
                controller: _textController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                  ),
                ),
              ),
              SizedBox(height: 50),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffFFD361),
                  elevation: 10,
                  minimumSize: Size(280, 60),
                ),
                onPressed: () {
                  playerName = _textController.text;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          DifficultyScreen(isAi: true, playerName: playerName),
                    ),
                  );
                },

                label: Text(
                  "ok",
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
      ),
    );
  }
}

//GameScreen(playerSide: selectedSide, isAi: widget.isAi),
