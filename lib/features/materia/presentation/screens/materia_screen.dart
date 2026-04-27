import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/common/widgets/vacio_widget.dart';
import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/materia.dart';
import '../state_manager/materia_provider.dart';
import '../widgets/materia_card_widget.dart';
import '../widgets/materia_form_widget.dart';
class MateriasScreen extends StatefulWidget {
  const MateriasScreen({super.key});

  @override
  State<MateriasScreen> createState() => _MateriasScreenState();
}

class _MateriasScreenState extends State<MateriasScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
            (_) => context.read<MateriaProvider>().cargar());
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MateriaProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Mis materias')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _mostrarFormulario(context),
        icon: const Icon(Icons.add),
        label: const Text('Nueva materia'),
      ),
      body: vm.cargando
          ? const Center(child: CircularProgressIndicator())
          : vm.materias.isEmpty
          ? Vacio(
          icono: Icons.book_outlined,
          mensaje: 'No tienes materias aún.\nCrea tu primera materia.')
          : ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        itemCount: vm.materias.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) => MateriaCard(
          materia: vm.materias[i],
          onEliminar: () => _eliminar(context, vm.materias[i].id),
          onEditar: () =>
              _mostrarFormulario(context, materia: vm.materias[i]),
        ),
      ),
    );
  }

  void _mostrarFormulario(BuildContext context, {Materia? materia}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => MateriaForm(materia: materia),
    );
  }

  Future<void> _eliminar(BuildContext context, String id) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar materia'),
        content: const Text(
            '¿Estás seguro? No podrás eliminar materias asignadas a grupos activos.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Eliminar')),
        ],
      ),
    );
    if (confirmar == true && context.mounted) {
      final vm = context.read<MateriaProvider>();
      final ok = await vm.eliminar(id);
      if (context.mounted) {
        mostrarSnackbar(context,
            ok ? 'Materia eliminada' : vm.error ?? 'Error al eliminar',
            esError: !ok);
      }
    }
  }
}



