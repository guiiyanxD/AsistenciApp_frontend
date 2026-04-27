import 'package:flutter/material.dart';

class InfoFila extends StatelessWidget {
  final IconData icono;
  final String texto;
  const InfoFila({required this.icono, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icono, size: 16, color: Colors.grey[500]),
      const SizedBox(width: 8),
      Expanded(
          child: Text(texto,
              style: const TextStyle(fontSize: 14))),
    ]);
  }
}