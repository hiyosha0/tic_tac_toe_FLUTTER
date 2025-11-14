//Name - Hiyosha Vinupama
//ID -   10711047

import 'package:flutter/material.dart';
import 'package:tic_tac_toe/views/start_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PlayModeScreen(),
    );
  }
}
