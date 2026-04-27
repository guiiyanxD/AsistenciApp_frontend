import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/periodo_academico.dart';
final _fmt = DateFormat('dd/MM/yyyy');

class PeriodoCard extends StatelessWidget {
  final PeriodoAcademico periodo;
  final VoidCallback onEliminar;
  const PeriodoCard({required this.periodo, required this.onEliminar});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(
                  child: Text(periodo.nombre,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w600))),
              EstadoBadge(
                  texto: periodo.activo ? 'Activo' : 'Inactivo',
                  color: periodo.activo ? Colors.green : Colors.grey),
            ]),
            const SizedBox(height: 4),
            Text(
                '${_fmt.format(periodo.fecha_inicio)} — ${_fmt.format(periodo.fecha_fin)}',
                style: TextStyle(fontSize: 13, color: Colors.grey[600])),
            Text(periodo.tipo.toUpperCase(),
                style: const TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w500,
                    color: Colors.indigo)),
          ]),
        ),
        IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: onEliminar),
      ]),
    );
  }
}
