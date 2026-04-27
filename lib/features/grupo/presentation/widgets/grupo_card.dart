import 'package:flutter/material.dart';
import '../../../auth/presentation/screens/dashboard_screen.dart';
import '../../../../core/common/widgets/app_widgets.dart';
import '../../../clase/presentation/screens/clase_screen.dart';
import '../../domain/entities/grupo.dart';

class GrupoCard extends StatelessWidget {
  final Grupo grupo;
  const GrupoCard({required this.grupo});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(
              builder: (_) => ClasesGrupoScreen(grupo: grupo))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: Text(grupo.nombre,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600)),
          ),
          EstadoBadge(
              texto: grupo.activo ? 'Activo' : 'Inactivo',
              color: grupo.activo ? Colors.green : Colors.grey),
        ]),
        const SizedBox(height: 4),
        Text(grupo.materia_nombre,
            style: const TextStyle(fontSize: 13, color: Colors.indigo)),
        Text(grupo.periodo_nombre,
            style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        const SizedBox(height: 8),
        Row(children: [
          const Icon(Icons.vpn_key_outlined, size: 14, color: Colors.grey),
          const SizedBox(width: 4),
          Text(grupo.codigo_invitacion,
              style: const TextStyle(
                  fontSize: 13,
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.w500)),
          const Spacer(),
          const Icon(Icons.chevron_right, color: Colors.grey, size: 18),
        ]),
      ]),
    );
  }
}
