import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
class HorarioDialog extends StatefulWidget {
  final void Function(Map<String, String>) onGuardar;
  const HorarioDialog({required this.onGuardar});

  @override
  State<HorarioDialog> createState() => _HorarioDialogState();
}

class _HorarioDialogState extends State<HorarioDialog> {
  String _dia = 'lunes';
  TimeOfDay _inicio = const TimeOfDay(hour: 7, minute: 0);
  TimeOfDay _fin = const TimeOfDay(hour: 8, minute: 30);

  String _fmtHora(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Agregar horario'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        DropdownButtonFormField<String>(
          value: _dia,
          decoration: const InputDecoration(labelText: 'Día de la semana'),
          items: AppConstants.diasSemana
              .map((d) => DropdownMenuItem(value: d, child: Text(d)))
              .toList(),
          onChanged: (v) => setState(() => _dia = v!),
        ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () async {
                final t = await showTimePicker(
                    context: context, initialTime: _inicio);
                if (t != null) setState(() => _inicio = t);
              },
              child: Text('Inicio: ${_fmtHora(_inicio)}'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton(
              onPressed: () async {
                final t = await showTimePicker(
                    context: context, initialTime: _fin);
                if (t != null) setState(() => _fin = t);
              },
              child: Text('Fin: ${_fmtHora(_fin)}'),
            ),
          ),
        ]),
      ]),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar')),
        FilledButton(
          onPressed: () {
            widget.onGuardar({
              'dia_semana': _dia,
              'hora_inicio': _fmtHora(_inicio),
              'hora_fin': _fmtHora(_fin),
            });
            Navigator.pop(context);
          },
          child: const Text('Agregar'),
        ),
      ],
    );
  }
}