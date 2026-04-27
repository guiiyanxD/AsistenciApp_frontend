import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/common/widgets/vacio_widget.dart';
import '../state_manager/grupo_provider.dart';
import '../widgets/grupo_card.dart';
import 'crear_grupo_screen.dart';

class GruposScreen extends StatefulWidget {
  const GruposScreen({super.key});

  @override
  State<GruposScreen> createState() => _GruposScreenState();
}

class _GruposScreenState extends State<GruposScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
            (_) => context.read<GrupoProvider>().cargar());
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<GrupoProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Mis grupos')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const CrearGrupoScreen())),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo grupo'),
      ),
      body: vm.cargando
          ? const Center(child: CircularProgressIndicator())
          : vm.grupos.isEmpty
          ? Vacio(
          icono: Icons.group_outlined,
          mensaje: 'No tienes grupos aún.\nCrea tu primer grupo.')
          : ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        itemCount: vm.grupos.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) => GrupoCard(grupo: vm.grupos[i]),
      ),
    );
  }
}

