import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:tic_tac_toe/views/choose_side_screen.dart';

class DifficultyScreen extends StatefulWidget {
  final String playerName;
  final bool isAi;

  const DifficultyScreen({
    super.key,
    required this.playerName,
    required this.isAi,
  });

  @override
  State<DifficultyScreen> createState() => _DifficultyScreenState();
}

class _DifficultyScreenState extends State<DifficultyScreen> {
  String selectedDifficulty = 'Easy';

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
                'Choose Difficulty ',
                style: GoogleFonts.bungee(
                  fontSize: 30,
                  color: Color(0xffFFD361),
                ),
              ),
              SizedBox(height: 50),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Color(0xffFFD361), width: 2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Transform.scale(
                          scale: 1.5,
                          child: Radio(
                            value: 'Easy',
                            groupValue: selectedDifficulty,
                            onChanged: (value) {
                              setState(() {
                                selectedDifficulty = value!;
                              });
                            },
                            activeColor: Color(0xff61FFFF),
                          ),
                        ),
                        Text(
                          'Easy',
                          style: GoogleFonts.bungee(
                            fontSize: 24,
                            color: Color(0xff61FFFF),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Transform.scale(
                          scale: 1.5,
                          child: Radio(
                            value: 'Medium',
                            groupValue: selectedDifficulty,
                            onChanged: (value) {
                              setState(() {
                                selectedDifficulty = value!;
                              });
                            },
                            activeColor: Color(0xffFFD361),
                          ),
                        ),
                        Text(
                          'Medium',
                          style: GoogleFonts.bungee(
                            fontSize: 24,
                            color: Color(0xffFFD361),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Transform.scale(
                          scale: 1.5,
                          child: Radio(
                            value: 'Hard',
                            groupValue: selectedDifficulty,
                            onChanged: (value) {
                              setState(() {
                                selectedDifficulty = value!;
                              });
                            },
                            activeColor: Color(0xffFF6161),
                          ),
                        ),
                        Text(
                          'Hard',
                          style: GoogleFonts.bungee(
                            fontSize: 24,
                            color: Color(0xffFF6161),
                          ),
                        ),
                      ],
                    ),
                  ],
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChooseSideScreen(
                        isAi: widget.isAi,
                        playerName: widget.playerName,
                        difficulty: selectedDifficulty,
                      ),
                    ),
                  );
                },
                label: Text(
                  "Continue",
                  style: GoogleFonts.bungee(fontSize: 30, color: Colors.black),
                ),
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedPlay,
                  size: 30.0,
                  color: Colors.black,
                  strokeWidth: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
