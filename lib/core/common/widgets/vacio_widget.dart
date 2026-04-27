import 'package:flutter/material.dart';

class Vacio extends StatelessWidget {
  final IconData icono;
  final String mensaje;
  const Vacio({required this.icono, required this.mensaje});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icono, size: 64, color: Colors.grey[300]),
        const SizedBox(height: 16),
        Text(mensaje,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Colors.grey[500])),
      ]),
    );
  }
}