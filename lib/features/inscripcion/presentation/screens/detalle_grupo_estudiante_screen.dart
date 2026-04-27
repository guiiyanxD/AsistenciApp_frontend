import 'package:flutter/material.dart';
import '../../../asistencia/presentation/screens/asistencia_screens.dart';
import '../../domain/entities/grupo_inscrito.dart';
import '../widgets/info_card_widget.dart';


class DetalleGrupoEstudianteScreen extends StatelessWidget {
  final GrupoInscrito grupo;

  const DetalleGrupoEstudianteScreen({super.key, required this.grupo});

  bool get _periodoVigente => grupo.fechaFin.isAfter(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(grupo.grupoNombre)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Info del grupo
          InfoCard(grupo: grupo),
          const SizedBox(height: 16),

          // Botón principal — marcar asistencia
          if (_periodoVigente)
            FilledButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MarcarAsistenciaScreen(grupo: grupo),
                ),
              ),
              icon: const Icon(Icons.how_to_reg_outlined),
              label: const Text('Marcar asistencia'),
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

          const SizedBox(height: 12),

          // Ver historial
          OutlinedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => HistorialAsistenciaScreen(grupo: grupo),
              ),
            ),
            icon: const Icon(Icons.history),
            label: const Text('Ver mi historial de asistencia'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}