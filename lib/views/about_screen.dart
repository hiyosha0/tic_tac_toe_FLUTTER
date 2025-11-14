import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff622CEC),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    "About ",
                    style: GoogleFonts.bungee(
                      fontSize: 40,
                      color: const Color(0xffFFD361),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              children: [
                Text(
                  'Name - Hiyosha Vinupama',
                  style: GoogleFonts.bungee(fontSize: 24, color: Colors.white),
                ),
                Text(
                  'ID - 10711047',
                  style: GoogleFonts.bungee(fontSize: 24, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
