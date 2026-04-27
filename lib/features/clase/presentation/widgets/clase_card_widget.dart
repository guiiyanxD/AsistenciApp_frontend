import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/clase.dart';
final _fmt = DateFormat('dd/MM/yyyy');

class ClaseDCard extends StatelessWidget {
  final Clase clase;
  const ClaseDCard({required this.clase});

  Color get _colorTipo => switch (clase.tipo) {
    'examen' => Colors.red,
    'exposicion' => Colors.orange,
    _ => Colors.indigo,
  };

  @override
  Widget build(BuildContext context) {
    return AppCard(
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
                  Text(_fmt.format(clase.fecha),
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: clase.esHoy ? Colors.indigo : null)),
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
                Text('${clase.hora_inicio} — ${clase.hora_fin}',
                    style: TextStyle(
                        fontSize: 12, color: Colors.grey[600])),
              ]),
        ),
      ]),
    );
  }
}

