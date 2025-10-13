import 'package:flutter/material.dart';
import 'datos_personales.dart';
import 'empleos.dart';
import 'estudios.dart';
import 'cursos.dart';

class HomeMenuScreen extends StatelessWidget {
  const HomeMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hoja de Vida')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Center(
                child: Text(
                  'Menú',
                  style: TextStyle(fontSize: 24, color: Colors.white),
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
              leading: Icon(Icons.person),
              title: Text('Panel de Usuario'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DatosPersonalesScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.exit_to_app),
              title: Text('Salir'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ListTile(
            leading: Icon(Icons.person, color: Colors.blue),
            title: Text('Datos Personales'),
            subtitle: Text('Información personal y contacto'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DatosPersonalesScreen()),
              );
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.work, color: Colors.blue),
            title: Text('Empleos'),
            subtitle: Text('Experiencia laboral'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EmpleosScreen()),
              );
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.school, color: Colors.blue),
            title: Text('Estudios'),
            subtitle: Text('Formación académica'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EstudiosScreen()),
              );
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.menu_book, color: Colors.blue),
            title: Text('Cursos'),
            subtitle: Text('Capacitaciones realizadas'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CursosScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}