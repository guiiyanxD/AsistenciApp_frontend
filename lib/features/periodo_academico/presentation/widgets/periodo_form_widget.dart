import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/common/widgets/app_widgets.dart';
import '../state_manager/periodo_academico_provider.dart';
final _fmt = DateFormat('dd/MM/yyyy');

class PeriodoForm extends StatefulWidget {
  const PeriodoForm();

  @override
  State<PeriodoForm> createState() => _PeriodoFormState();
}

class _PeriodoFormState extends State<PeriodoForm> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  String _tipo = 'semestral';
  DateTime? _fecha_inicio;
  DateTime? _fecha_fin;

  @override
  void dispose() {
    _nombreCtrl.dispose();
    super.dispose();
  }

  Future<void> _seleccionarFecha(bool esInicio) async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
      builder: (BuildContext context, Widget? child) {
        return ExcludeSemantics(
          child: child,
        );
      },
    );
    if (fecha != null) {
      setState(() => esInicio ? _fecha_inicio = fecha : _fecha_fin = fecha);
    }
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    if (_fecha_inicio == null || _fecha_fin == null) {
      mostrarSnackbar(context, 'Selecciona las fechas de inicio y fin',
          esError: true);
      return;
    }
    final vm = context.read<PeriodoAcademicoProvider>();
    final ok = await vm.crear(
        _nombreCtrl.text.trim(), _tipo, _fecha_inicio!, _fecha_fin!);
    if (!mounted) return;
    if (ok) {
      Navigator.pop(context);
      mostrarSnackbar(context, 'Periodo creado correctamente');
    } else {
      mostrarSnackbar(context, vm.error ?? 'Error', esError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PeriodoAcademicoProvider>();
    return Padding(
      padding: EdgeInsets.fromLTRB(
          24, 20, 24, MediaQuery.of(context).viewInsets.bottom + 24),
      child: Form(
        key: _formKey,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('Nuevo periodo academico',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Nombre del periodo_academico *',
            controller: _nombreCtrl,
            validator: (v) =>
            v == null || v.trim().isEmpty ? 'Requerido' : null,
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _tipo,
            decoration: InputDecoration(
              labelText: 'Tipo de periodo_academico',
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12)),
              filled: true,
            ),
            items: AppConstants.tiposPeriodo
                .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                .toList(),
            onChanged: (v) => setState(() => _tipo = v!),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.calendar_today, size: 16),
                label: Text(_fecha_inicio == null
                    ? 'Fecha inicio'
                    : _fmt.format(_fecha_inicio!)),
                onPressed: () => _seleccionarFecha(true),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.calendar_today, size: 16),
                label: Text(_fecha_fin == null
                    ? 'Fecha fin'
                    : _fmt.format(_fecha_fin!)),
                onPressed: () => _seleccionarFecha(false),
              ),
            ),
          ]),
          const SizedBox(height: 20),
          AppButton(
              texto: 'Crear periodo academico',
              cargando: vm.cargando,
              onPressed: _guardar),
        ]),
      ),
    );
  }
}
