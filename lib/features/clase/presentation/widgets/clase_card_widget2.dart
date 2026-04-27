import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/clase.dart';
import '../../domain/entities/clase_detalle.dart';
import '../screens/detalle_clase_screen.dart';
class ClaseCard extends StatelessWidget {
  final Clase clase;

  const ClaseCard({required this.clase});

  Color get _colorTipo => switch (clase.tipo) {
    'examen'     => Colors.red,
    'exposicion' => Colors.orange,
    _            => Colors.indigo,
  };

  /// Convierte la entidad Clase (Sprint 1) a ClaseDetalle (feature clases)
  /// para pasarla a DetalleClaseScreen sin acoplar las dos capas.
  ClaseDetalle _toClaseDetalle() => ClaseDetalle(
    id: clase.id,
    grupoId: '',           // no lo necesita DetalleClaseScreen
    fecha: clase.fecha,
    horaInicio: clase.hora_inicio,
    horaFin: clase.hora_fin,
    tipo: clase.tipo,
    cancelada: clase.cancelada,
    observaciones: clase.observaciones,
  );

  @override
  Widget build(BuildContext context) {
    return AppCard(
      // ← NUEVO: navega a la pantalla de gestión de clase
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetalleClaseScreen(
            clase: _toClaseDetalle(),
            // Cuando el docente edita la clase (tipo, cancelación…)
            // refrescamos el item visualmente sin recargar toda la lista.
            onClaseActualizada: (_) => Navigator.pop(context),
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(children: [
        Container(
          width: 4,
          height: 48,
          decoration: BoxDecoration(
            color: clase.cancelada ? Colors.grey : _colorTipo,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Text(
                  DateFormat('dd/MM/yyyy').format(clase.fecha),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: clase.esHoy ? Colors.indigo : null,
                  ),
                ),
                if (clase.esHoy) ...[
                  const SizedBox(width: 6),
                  EstadoBadge(texto: 'Hoy', color: Colors.indigo),
                ],
                const Spacer(),
                if (clase.cancelada)
                  EstadoBadge(texto: 'Cancelada', color: Colors.grey)
                else
                  EstadoBadge(texto: clase.tipo, color: _colorTipo),
              ]),
              const SizedBox(height: 2),
              Text(
                '${clase.hora_inicio} — ${clase.hora_fin}',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
        // ← NUEVO: indicador visual de que la tarjeta es navegable
        const SizedBox(width: 8),
        const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
      ]),
    );
  }
}