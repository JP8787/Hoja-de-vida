import 'package:flutter/material.dart';

class EmpleosScreen extends StatelessWidget {
  static const String route = '/empleos';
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
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: empleos.length,
        separatorBuilder: (context, index) => SizedBox(height: 12),
        itemBuilder: (context, index) {
          final empleo = empleos[index];
          return Card(
            elevation: 2,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    empleo['cargo'] ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(empleo['empresa'] ?? '', 
                    style: Theme.of(context).textTheme.bodyMedium),
                  SizedBox(height: 4),
                  Text(empleo['periodo'] ?? '', 
                    style: Theme.of(context).textTheme.bodySmall),
                  SizedBox(height: 8),
                  Text(empleo['descripcion'] ?? ''),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}