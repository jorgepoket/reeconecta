import 'package:flutter/material.dart';
import 'screens/menu.dart';

void main() {
  runApp(const ReconectaApp());
}

class ReconectaApp extends StatelessWidget {
  const ReconectaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reconecta',
      theme: ThemeData(
        fontFamily: 'Poppins',
      ),
      home: const MenuScreen(),
    );
  }
}