import 'package:flutter/material.dart';
import '../main.dart';
import 'cursos.dart';
import 'datos_personales.dart';
import 'empleos.dart';
import 'estudios.dart';

class HomeMenuScreen extends StatelessWidget {
  const HomeMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hoja de Vida')),
      drawer: _buildDrawer(context),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _CardTile(
            title: 'Datos Personales',
            subtitle: 'Foto, nombre, dirección, contacto',
            icon: Icons.person,
            onTap: () => Navigator.pushNamed(context, DatosPersonalesScreen.route),
          ),
          _CardTile(
            title: 'Empleos',
            subtitle: 'Experiencia laboral',
            icon: Icons.work,
            onTap: () => Navigator.pushNamed(context, EmpleosScreen.route),
          ),
          _CardTile(
            title: 'Estudios',
            subtitle: 'Formación académica',
            icon: Icons.school,
            onTap: () => Navigator.pushNamed(context, EstudiosScreen.route),
          ),
          _CardTile(
            title: 'Cursos',
            subtitle: 'Capacitaciones y talleres',
            icon: Icons.menu_book,
            onTap: () => Navigator.pushNamed(context, CursosScreen.route),
          ),
        ],
      ),
    );
  }

  
  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: HojaDeVidaApp.primary),
            child: Center(
              child: Text(
                'Menú',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Inicio'),
            onTap: () {
              Navigator.pop(context);
             
            },
          ),
          ListTile(
            leading: Icon(Icons.person_pin),
            title: Text('Panel de Usuario'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, DatosPersonalesScreen.route);
            },
          ),
          ListTile(
            leading: Icon(Icons.exit_to_app),
            title: Text('Salir'),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}


class _CardTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  
  const _CardTile({required this.title, required this.subtitle, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: HojaDeVidaApp.accent,
          child: Icon(icon, color: Colors.black87),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}