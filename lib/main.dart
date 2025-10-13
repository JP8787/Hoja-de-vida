import 'package:flutter/material.dart';
import 'screens/menu.dart';
import 'screens/datos_personales.dart';
import 'screens/estudios.dart';
import 'screens/cursos.dart';
import 'screens/empleos.dart';


void main() {
  runApp(const HojaDeVidaApp());
}

class HojaDeVidaApp extends StatelessWidget {
  const HojaDeVidaApp({super.key});

  // Colores que elegí para el tema
  static const Color primary = Color(0xFF235547);
  static const Color primaryDark = Color(0xFF0B2B26);
  static const Color accent = Color(0xFFBEE0B8);
  static const Color surface = Color(0xFFDAF1DE);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hoja de Vida',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: primary,
          onPrimary: Colors.white,
          secondary: accent,
          surface: surface,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: HomeMenuScreen(),
      // Rutas para navegar entre pantallas
      routes: {
        DatosPersonalesScreen.route: (_) => DatosPersonalesScreen(),
        EstudiosScreen.route: (_) => EstudiosScreen(),
        CursosScreen.route: (_) => CursosScreen(),
        EmpleosScreen.route: (_) => EmpleosScreen(),
      },
    );
  }
}