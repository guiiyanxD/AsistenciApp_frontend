import 'package:flutter/material.dart';

import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/materia.dart';
class MateriaCard extends StatelessWidget {
  final Materia materia;
  final VoidCallback onEliminar;
  final VoidCallback onEditar;

  const MateriaCard(
      {required this.materia,
        required this.onEliminar,
        required this.onEditar});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(materia.nombre,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600)),
            if (materia.codigo != null)
              Text(materia.codigo!,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600])),
            if (materia.descripcion != null &&
                materia.descripcion!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(materia.descripcion!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600])),
              ),
          ]),
        ),
        IconButton(icon: const Icon(Icons.edit_outlined), onPressed: onEditar),
        IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: onEliminar),
      ]),
    );
  }
}