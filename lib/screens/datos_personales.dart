import 'package:flutter/material.dart';

class DatosPersonalesScreen extends StatelessWidget {
  static const String route = '/datos';
  const DatosPersonalesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Datos Personales")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16),
            _Dato(label: 'Nombres', valor: 'Jefferson David'),
            _Dato(label: 'Apellidos', valor: 'Pineda Parra'),
            _Dato(label: 'Dirección', valor: 'Calle 123 #45-67'),
            _Dato(label: 'Teléfono', valor: '+57 300 000 0000'),
            _Dato(label: 'Email', valor: 'jefferson@gmail.com'),
          ],
        ),
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  final String label;
  final String valor;
  const _Dato({required this.label, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(label, style: TextStyle(fontWeight: FontWeight.bold))),
          SizedBox(width: 8),
          Expanded(child: Text(valor)),
        ],
      ),
    );
  }
}
