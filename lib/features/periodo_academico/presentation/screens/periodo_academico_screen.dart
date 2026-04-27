import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/common/widgets/vacio_widget.dart';
import '../state_manager/periodo_academico_provider.dart';
import '../widgets/periodo_card_widget.dart';
import '../widgets/periodo_form_widget.dart';

class PeriodosScreen extends StatefulWidget {
  const PeriodosScreen({super.key});

  @override
  State<PeriodosScreen> createState() => _PeriodosScreenState();
}

class _PeriodosScreenState extends State<PeriodosScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
            (_) => context.read<PeriodoAcademicoProvider>().cargar());
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PeriodoAcademicoProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Periodos académicos')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _mostrarFormulario(context),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo periodo academico'),
      ),
      body: vm.cargando
          ? const Center(child: CircularProgressIndicator())
          : vm.periodos.isEmpty
          ? Vacio(
          icono: Icons.calendar_month_outlined,
          mensaje:
          'No tienes periodos académicos.\nCrea el primero.')
          : ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        itemCount: vm.periodos.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) => PeriodoCard(periodo: vm.periodos[i],
            onEliminar: () => _eliminar(context, vm.periodos[i].id)),
      ),
    );
  }

  void _mostrarFormulario(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => const PeriodoForm(),
    );
  }

  Future<void> _eliminar(BuildContext context, String id) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar periodo_academico'),
        content: const Text('¿Confirmas la eliminación?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Eliminar')),
        ],
      ),
    ) ??
        false;
    if (ok && context.mounted) {
      await context.read<PeriodoAcademicoProvider>().eliminar(id);
    }
  }
}


