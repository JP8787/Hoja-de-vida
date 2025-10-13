import 'package:flutter/material.dart';

class CursosScreen extends StatelessWidget {
  const CursosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> cursos = [
      {
        'id': 1,
        'nombre_curso': 'Desarrollo de Aplicaciones Móviles con Flutter',
        'descripcion': 'Curso enfocado en la creación de aplicaciones multiplataforma usando Flutter y Dart.',
        'entidad': 'SENA Regional Cauca',
        'fecha_cursado': '2024-05-10'
      },
      {
        'id': 2,
        'nombre_curso': 'Fundamentos de Bases de Datos con PostgreSQL',
        'descripcion': 'Aprendí sobre diseño, modelado y administración básica de bases de datos relacionales.',
        'entidad': 'Plataforma Coursera',
        'fecha_cursado': '2023-11-18'
      },
      {
        'id': 3,
        'nombre_curso': 'Programación en Java',
        'descripcion': 'Conceptos básicos de Java orientado a objetos.',
        'entidad': 'Udemy',
        'fecha_cursado': '2023-08-22'
      },
      {
        'id': 4,
        'nombre_curso': 'Git y GitHub desde cero',
        'descripcion': 'Control de versiones y trabajo colaborativo con Git.',
        'entidad': 'Platzi',
        'fecha_cursado': '2024-01-15'
      },
      {
        'id': 5,
        'nombre_curso': 'Diseño UI/UX para móviles',
        'descripcion': 'Principios de diseño de interfaces y experiencia de usuario.',
        'entidad': 'Domestika',
        'fecha_cursado': '2023-09-30'
      },
      {
        'id': 6,
        'nombre_curso': 'Python para principiantes',
        'descripcion': 'Introducción a la programación con Python.',
        'entidad': 'SENA Virtual',
        'fecha_cursado': '2023-06-12'
      },
      {
        'id': 7,
        'nombre_curso': 'Scrum y metodologías ágiles',
        'descripcion': 'Frameworks ágiles para gestión de proyectos.',
        'entidad': 'LinkedIn Learning',
        'fecha_cursado': '2024-02-28'
      },
      {
        'id': 8,
        'nombre_curso': 'HTML y CSS Avanzado',
        'descripcion': 'Desarrollo web frontend moderno.',
        'entidad': 'FreeCodeCamp',
        'fecha_cursado': '2023-04-07'
      },
      {
        'id': 9,
        'nombre_curso': 'JavaScript ES6+',
        'descripcion': 'Características modernas de JavaScript para desarrollo web.',
        'entidad': 'Udemy',
        'fecha_cursado': '2023-07-19'
      },
      {
        'id': 10,
        'nombre_curso': 'Introducción a Docker',
        'descripcion': 'Contenedores y despliegue de aplicaciones.',
        'entidad': 'Platzi',
        'fecha_cursado': '2024-03-11'
      },
      {
        'id': 11,
        'nombre_curso': 'React Native para móviles',
        'descripcion': 'Desarrollo de apps nativas con React.',
        'entidad': 'Udemy',
        'fecha_cursado': '2023-12-05'
      },
      {
        'id': 12,
        'nombre_curso': 'Seguridad informática básica',
        'descripcion': 'Fundamentos de ciberseguridad y protección de datos.',
        'entidad': 'Coursera',
        'fecha_cursado': '2024-04-20'
      },
      {
        'id': 13,
        'nombre_curso': 'Excel avanzado para análisis de datos',
        'descripcion': 'Técnicas avanzadas de Excel para análisis empresarial.',
        'entidad': 'LinkedIn Learning',
        'fecha_cursado': '2023-10-15'
      },
      {
        'id': 14,
        'nombre_curso': 'Node.js y Express',
        'descripcion': 'Desarrollo de APIs backend con Node.js.',
        'entidad': 'Platzi',
        'fecha_cursado': '2024-02-10'
      },
      {
        'id': 15,
        'nombre_curso': 'Machine Learning con Python',
        'descripcion': 'Introducción al aprendizaje automático.',
        'entidad': 'Coursera',
        'fecha_cursado': '2023-05-22'
      },
      {
        'id': 16,
        'nombre_curso': 'Cloud Computing con AWS',
        'descripcion': 'Servicios en la nube de Amazon Web Services.',
        'entidad': 'AWS Training',
        'fecha_cursado': '2024-01-30'
      },
      {
        'id': 17,
        'nombre_curso': 'Testing de Software',
        'descripcion': 'Pruebas unitarias e integración continua.',
        'entidad': 'Udemy',
        'fecha_cursado': '2023-11-08'
      },
      {
        'id': 18,
        'nombre_curso': 'Kotlin para Android',
        'descripcion': 'Desarrollo de aplicaciones nativas Android.',
        'entidad': 'Google Developers',
        'fecha_cursado': '2024-03-25'
      },
      {
        'id': 19,
        'nombre_curso': 'MongoDB y bases NoSQL',
        'descripcion': 'Bases de datos no relacionales con MongoDB.',
        'entidad': 'MongoDB University',
        'fecha_cursado': '2023-07-14'
      },
      {
        'id': 20,
        'nombre_curso': 'DevOps y CI/CD',
        'descripcion': 'Integración y despliegue continuo.',
        'entidad': 'Platzi',
        'fecha_cursado': '2024-04-05'
      },
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Cursos')),
      body: ListView.builder(
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          final curso = cursos[index];
          return ListTile(
            leading: CircleAvatar(child: Text('${curso['id']}')),
            title: Text(curso['nombre_curso']),
            subtitle: Text('${curso['entidad']} - ${curso['fecha_cursado']}'),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(curso['nombre_curso']),
                  content: Text(curso['descripcion']),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Cerrar'),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}