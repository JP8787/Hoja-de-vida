import 'package:flutter/material.dart';

class EmpleosScreen extends StatelessWidget {
  const EmpleosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> empleos = [
      {
        'cargo': 'Desarrollador Flutter',
        'empresa': 'Tech Innovators',
        'periodo': '2022 - Presente',
        'descripcion': 'Construcción de aplicaciones móviles multiplataforma.'
      },
      {
        'cargo': 'Analista de Sistemas',
        'empresa': 'Soluciones Globales',
        'periodo': '2019 - 2022',
        'descripcion': 'Optimización de procesos y soporte a usuarios internos.'
      },
      {
        'cargo': 'Practicante de TI',
        'empresa': 'Grupo Empresarial ABC',
        'periodo': '2018 - 2019',
        'descripcion': 'Automatización de reportes y mantenimiento de bases de datos.'
      },
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Empleos')),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: empleos.length,
        itemBuilder: (context, index) {
          final empleo = empleos[index];
          return Container(
            margin: EdgeInsets.only(bottom: 16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  empleo['cargo']!,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(empleo['empresa']!),
                SizedBox(height: 4),
                Text(empleo['periodo']!, style: TextStyle(color: Colors.grey)),
                SizedBox(height: 8),
                Text(empleo['descripcion']!),
              ],
            ),
          );
        },
      ),
    );
  }
}