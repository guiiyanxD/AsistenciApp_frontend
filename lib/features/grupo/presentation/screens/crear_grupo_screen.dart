import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/common/widgets/app_widgets.dart';
import '../../../horario_semanal/presentation/widgets/horario_dialog_widget.dart';
import '../../../materia/presentation/state_manager/materia_provider.dart';
import '../../../periodo_academico/presentation/state_manager/periodo_academico_provider.dart';
import '../state_manager/grupo_provider.dart';
class CrearGrupoScreen extends StatefulWidget {
  const CrearGrupoScreen({super.key});

  @override
  State<CrearGrupoScreen> createState() => _CrearGrupoScreenState();
}

class _CrearGrupoScreenState extends State<CrearGrupoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _cupoCtrl = TextEditingController();

  String? _periodoId;
  String? _materiaId;
  final List<Map<String, String>> _horarios = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MateriaProvider>().cargar();
      context.read<PeriodoAcademicoProvider>().cargar();
    });
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _cupoCtrl.dispose();
    super.dispose();
  }

  void _agregarHorario() {
    showDialog(
      context: context,
      builder: (_) => HorarioDialog(
        onGuardar: (h) => setState(() => _horarios.add(h)),
      ),
    );
  }

  Future<void> _crear() async {
    if (!_formKey.currentState!.validate()) return;
    if (_periodoId == null || _materiaId == null) {
      mostrarSnackbar(context, 'Selecciona un periodo_academico y una materia',
          esError: true);
      return;
    }
    if (_horarios.isEmpty) {
      mostrarSnackbar(context, 'Agrega al menos un horario', esError: true);
      return;
    }
    final vm = context.read<GrupoProvider>();
    final grupo = await vm.crear(
      periodoId: _periodoId!,
      materiaId: _materiaId!,
      nombre: _nombreCtrl.text.trim(),
      cupoMaximo: _cupoCtrl.text.isNotEmpty
          ? int.tryParse(_cupoCtrl.text)
          : null,
      horarios: _horarios,
    );
    if (!mounted) return;
    if (grupo != null) {
      mostrarSnackbar(context,
          'Grupo creado con ${grupo.clases_generadas ?? 0} clases generadas');
      Navigator.pop(context);
    } else {
      mostrarSnackbar(context, vm.error ?? 'Error al crear grupo',
          esError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final materiaVm = context.watch<MateriaProvider>();
    final periodoVm = context.watch<PeriodoAcademicoProvider>();
    final grupoVm = context.watch<GrupoProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo grupo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: 'Nombre del grupo *',
                controller: _nombreCtrl,
                prefixIcon: Icons.group_outlined,
                validator: (v) =>
                v == null || v.trim().isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _periodoId,
                decoration: InputDecoration(
                  labelText: 'Periodo académico *',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                ),
                items: periodoVm.periodos
                    .map((p) => DropdownMenuItem(
                    value: p.id, child: Text(p.nombre)))
                    .toList(),
                onChanged: (v) => setState(() => _periodoId = v),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _materiaId,
                decoration: InputDecoration(
                  labelText: 'Materia *',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                ),
                items: materiaVm.materias
                    .map((m) => DropdownMenuItem(
                    value: m.id, child: Text(m.nombre)))
                    .toList(),
                onChanged: (v) => setState(() => _materiaId = v),
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Cupo máximo (opcional)',
                controller: _cupoCtrl,
                tipo: TextInputType.number,
                prefixIcon: Icons.people_outline,
              ),
              const SizedBox(height: 20),
              Row(children: [
                const Text('Horarios semanales',
                    style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600)),
                const Spacer(),
                TextButton.icon(
                  onPressed: _agregarHorario,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Agregar'),
                ),
              ]),
              if (_horarios.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.orange.withOpacity(0.3)),
                  ),
                  child: const Text(
                    'Agrega al menos un horario para generar las clases automáticamente.',
                    style: TextStyle(fontSize: 13, color: Colors.orange),
                    textAlign: TextAlign.center,
                  ),
                )
              else
                ..._horarios.asMap().entries.map((e) => ListTile(
                  dense: true,
                  leading: const Icon(Icons.schedule, color: Colors.indigo),
                  title: Text(e.value['dia_semana']!.toUpperCase(),
                      style: const TextStyle(fontSize: 13)),
                  subtitle: Text(
                      '${e.value['hora_inicio']} — ${e.value['hora_fin']}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle_outline,
                        color: Colors.red, size: 20),
                    onPressed: () =>
                        setState(() => _horarios.removeAt(e.key)),
                  ),
                )),
              const SizedBox(height: 28),
              AppButton(
                texto: 'Crear grupo y generar clases',
                cargando: grupoVm.cargando,
                onPressed: _crear,
              ),
            ],
          ),
        ),
      ),
    );
  }
}