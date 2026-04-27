import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/grupo_inscrito.dart';
import '../screens/detalle_grupo_estudiante_screen.dart';

final _fmt = DateFormat('dd/MM/yyyy');
class GrupoInscritoCard extends StatelessWidget {
  final GrupoInscrito grupo;

  const GrupoInscritoCard({required this.grupo});

  bool get _periodoVigente => grupo.fechaFin.isAfter(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetalleGrupoEstudianteScreen(grupo: grupo),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Text(
                grupo.grupoNombre,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            EstadoBadge(
              texto: _periodoVigente ? 'Vigente' : 'Finalizado',
              color: _periodoVigente ? Colors.green : Colors.grey,
            ),
          ]),
          const SizedBox(height: 4),
          Text(
            grupo.materiaNombre,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.indigo,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            grupo.periodoNombre,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Row(children: [
            Icon(Icons.date_range, size: 13, color: Colors.grey[500]),
            const SizedBox(width: 4),
            Text(
              '${_fmt.format(grupo.fechaInicio)} — ${_fmt.format(grupo.fechaFin)}',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
            const Spacer(),
            const Icon(Icons.chevron_right, color: Colors.grey, size: 18),
          ]),
        ],
      ),
    );
  }
}
