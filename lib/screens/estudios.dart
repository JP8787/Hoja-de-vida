import 'package:flutter/material.dart';

class EstudiosScreen extends StatelessWidget {
  static const String route = '/estudios';
  const EstudiosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String,String>> estudios = [
      {'nivel': 'Bachiller', 'institucion': ' Tecnico Industrial'},
      {'nivel': 'Tecnologo', 'institucion': 'SENA Regional Cauca'},
      {'nivel': 'Cursos', 'institucion': 'Plataformas Virtuales'},
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Estudios')),
      body: ListView.builder(
        itemCount: estudios.length,
        itemBuilder: (context, index) {
          final estudio = estudios[index];
          return ListTile(
            leading: Icon(Icons.school),
            title: Text(estudio['nivel'] ?? ''),
            subtitle: Text(estudio['institucion'] ?? ''), 
          );
        },
      ),
    );
  }
}