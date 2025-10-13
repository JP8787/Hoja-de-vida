import 'package:flutter/material.dart';

class EstudiosScreen extends StatelessWidget {
  const EstudiosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> estudios = [
      {'nivel': 'bachiller', 'institucion': 'Colegio Tecnico Industrial'},
      {'nivel': 'tecnologo', 'institucion': 'SENA Regional Cauca'},
      {'nivel': 'cursos', 'institucion': 'Plataformas Virtuales'},
    ];

    return Scaffold(
      appBar: AppBar(title: Text("Estudios")),
      body: ListView.builder(
        itemCount: estudios.length,
        itemBuilder: (context, index) {
          final estudio = estudios[index];
          return ListTile(
            leading: Icon(Icons.school),
            title: Text(estudio['nivel']!),
            subtitle: Text(estudio['institucion']!),
          );
        },
      ),
    );
  }
}