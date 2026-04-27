import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/grupo_inscrito.dart';

final _fmt = DateFormat('dd/MM/yyyy');
class InfoCard extends StatelessWidget {
  final GrupoInscrito grupo;
  const InfoCard({required this.grupo});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Fila(icono: Icons.book_outlined, label: 'Materia', valor: grupo.materiaNombre),
          const SizedBox(height: 10),
          _Fila(icono: Icons.calendar_month_outlined, label: 'Periodo', valor: grupo.periodoNombre),
          const SizedBox(height: 10),
          _Fila(
            icono: Icons.date_range,
            label: 'Vigencia',
            valor: '${_fmt.format(grupo.fechaInicio)} — ${_fmt.format(grupo.fechaFin)}',
          ),
          const SizedBox(height: 10),
          _Fila(
            icono: Icons.vpn_key_outlined,
            label: 'Código',
            valor: grupo.codigoInvitacion,
            mono: true,
          ),
        ],
      ),
    );
  }
}

class _Fila extends StatelessWidget {
  final IconData icono;
  final String label;
  final String valor;
  final bool mono;

  const _Fila({
    required this.icono,
    required this.label,
    required this.valor,
    this.mono = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icono, size: 16, color: Colors.grey[500]),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(fontSize: 11, color: Colors.grey[500])),
              Text(
                valor,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: mono ? 'monospace' : null,
                  letterSpacing: mono ? 2 : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}