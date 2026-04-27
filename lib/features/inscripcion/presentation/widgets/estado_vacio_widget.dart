import 'package:flutter/material.dart';
class EstadoVacio extends StatelessWidget {
  final IconData icono;
  final String mensaje;
  final String? accion;
  final VoidCallback? onAccion;

  const EstadoVacio({
    required this.icono,
    required this.mensaje,
    this.accion,
    this.onAccion,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icono, size: 72, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              mensaje,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.grey[500]),
            ),
            if (accion != null) ...[
              const SizedBox(height: 24),
              FilledButton(
                onPressed: onAccion,
                child: Text(accion!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
