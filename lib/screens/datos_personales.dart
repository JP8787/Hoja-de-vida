import 'package:flutter/material.dart';

class DatosPersonalesScreen extends StatelessWidget {
  const DatosPersonalesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Datos Personales")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.blue,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
            ),
            SizedBox(height: 24),
            Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text('Nombres:', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Text('Jefferson David'),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text('Apellidos:', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Text('Pineda Parra'),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text('Dirección:', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Text('Calle 123 #45-67'),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text('Teléfono:', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Text('+57 300 000 0000'),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text('Email:', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Text('jefferson@gmail.com'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}