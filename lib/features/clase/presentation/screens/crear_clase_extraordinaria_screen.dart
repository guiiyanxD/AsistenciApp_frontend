import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/clase_detalle.dart';
import '../state_manager/clase_provider.dart';
final _fmtFecha = DateFormat('dd/MM/yyyy');

class CrearClaseExtraordinariaScreen extends StatefulWidget {
  final String grupoId;
  final void Function(ClaseDetalle) onCreada;

  const CrearClaseExtraordinariaScreen({
    super.key,
    required this.grupoId,
    required this.onCreada,
  });

  @override
  State<CrearClaseExtraordinariaScreen> createState() =>
      _CrearClaseExtraordinariaScreenState();
}

class _CrearClaseExtraordinariaScreenState
    extends State<CrearClaseExtraordinariaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _obsCtrl = TextEditingController();
  DateTime? _fecha;
  TimeOfDay _horaInicio = const TimeOfDay(hour: 7, minute: 0);
  TimeOfDay _horaFin = const TimeOfDay(hour: 8, minute: 30);
  String _tipo = 'clase';

  @override
  void dispose() {
    _obsCtrl.dispose();
    super.dispose();
  }

  String _fmtTime(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  Future<void> _seleccionarFecha() async {
    final f = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 7)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (f != null) setState(() => _fecha = f);
  }

  Future<void> _seleccionarHora(bool esInicio) async {
    final t = await showTimePicker(
      context: context,
      initialTime: esInicio ? _horaInicio : _horaFin,
    );
    if (t != null) {
      setState(() => esInicio ? _horaInicio = t : _horaFin = t);
    }
  }

  Future<void> _crear() async {
    if (!_formKey.currentState!.validate()) return;
    if (_fecha == null) {
      mostrarSnackbar(context, 'Selecciona una fecha', esError: true);
      return;
    }
    final provider = context.read<ClasesProvider>();
    final nueva = await provider.crearExtraordinaria(
      grupoId: widget.grupoId,
      fecha: _fecha!.toIso8601String().split('T').first,
      horaInicio: _fmtTime(_horaInicio),
      horaFin: _fmtTime(_horaFin),
      tipo: _tipo,
      observaciones: _obsCtrl.text.trim().isEmpty
          ? null
          : _obsCtrl.text.trim(),
    );
    if (!mounted) return;
    if (nueva != null) {
      widget.onCreada(nueva);
      mostrarSnackbar(context, 'Clase extraordinaria creada');
      Navigator.pop(context);
    } else {
      mostrarSnackbar(context, provider.error ?? 'Error al crear',
          esError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ClasesProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Clase extraordinaria')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Tipo
              DropdownButtonFormField<String>(
                value: _tipo,
                decoration: InputDecoration(
                  labelText: 'Tipo de clase',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                ),
                items: ['clase', 'examen', 'exposicion']
                    .map((t) => DropdownMenuItem(
                    value: t,
                    child: Text(
                        t[0].toUpperCase() + t.substring(1))))
                    .toList(),
                onChanged: (v) => setState(() => _tipo = v!),
              ),
              const SizedBox(height: 16),

              // Fecha
              OutlinedButton.icon(
                onPressed: _seleccionarFecha,
                icon: const Icon(Icons.calendar_today),
                label: Text(_fecha == null
                    ? 'Seleccionar fecha'
                    : _fmtFecha.format(_fecha!)),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 12),

              // Horas
              Row(children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _seleccionarHora(true),
                    icon: const Icon(Icons.schedule, size: 16),
                    label: Text('Inicio: ${_fmtTime(_horaInicio)}'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _seleccionarHora(false),
                    icon: const Icon(Icons.schedule_outlined, size: 16),
                    label: Text('Fin: ${_fmtTime(_horaFin)}'),
                  ),
                ),
              ]),
              const SizedBox(height: 16),

              // Observaciones opcionales
              AppTextField(
                label: 'Observaciones (opcional)',
                controller: _obsCtrl,
                maxLines: 2,
                prefixIcon: Icons.notes,
              ),
              const SizedBox(height: 28),

              AppButton(
                texto: 'Crear clase extraordinaria',
                cargando: provider.cargando,
                onPressed: _crear,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
