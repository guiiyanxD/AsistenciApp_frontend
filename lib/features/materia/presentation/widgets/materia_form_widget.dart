import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/materia.dart';
import '../state_manager/materia_provider.dart';

class MateriaForm extends StatefulWidget {
  final Materia? materia;
  const MateriaForm({this.materia});

  @override
  State<MateriaForm> createState() => _MateriaFormState();
}

class _MateriaFormState extends State<MateriaForm> {
  final _formKey = GlobalKey<FormState>();
  late final _nombreCtrl =
  TextEditingController(text: widget.materia?.nombre);
  late final _codigoCtrl =
  TextEditingController(text: widget.materia?.codigo);
  late final _descCtrl =
  TextEditingController(text: widget.materia?.descripcion);

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _codigoCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    final vm = context.read<MateriaProvider>();
    final bool ok;
    if (widget.materia == null) {
      ok = await vm.crear(_nombreCtrl.text.trim(),
          _codigoCtrl.text.trim().isEmpty ? null : _codigoCtrl.text.trim(),
          _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim());
    } else {
      ok = await vm.actualizar(
          widget.materia!.id,
          _nombreCtrl.text.trim(),
          _codigoCtrl.text.trim().isEmpty ? null : _codigoCtrl.text.trim(),
          _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim());
    }
    if (!mounted) return;
    if (ok) {
      Navigator.pop(context);
      mostrarSnackbar(context,
          widget.materia == null ? 'Materia creada' : 'Materia actualizada');
    } else {
      mostrarSnackbar(context, vm.error ?? 'Error al guardar', esError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MateriaProvider>();
    return Padding(
      padding: EdgeInsets.fromLTRB(
          24, 20, 24, MediaQuery.of(context).viewInsets.bottom + 24),
      child: Form(
        key: _formKey,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(
              widget.materia == null ? 'Nueva materia' : 'Editar materia',
              style: const TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w600)),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Nombre *',
            controller: _nombreCtrl,
            validator: (v) =>
            v == null || v.trim().isEmpty ? 'Requerido' : null,
          ),
          const SizedBox(height: 12),
          AppTextField(label: 'Código', controller: _codigoCtrl),
          const SizedBox(height: 12),
          AppTextField(
              label: 'Descripción',
              controller: _descCtrl,
              maxLines: 3),
          const SizedBox(height: 20),
          AppButton(
              texto: widget.materia == null ? 'Crear materia' : 'Guardar cambios',
              cargando: vm.cargando,
              onPressed: _guardar),
        ]),
      ),
    );
  }
}
