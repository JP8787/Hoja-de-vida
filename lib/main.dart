import 'package:flutter/material.dart';
import 'screens/menu.dart';

void main() {
  runApp(const HojaDeVidaApp());
}

class HojaDeVidaApp extends StatelessWidget {
  const HojaDeVidaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hoja de Vida',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: HomeMenuScreen(),
    );
  }
}