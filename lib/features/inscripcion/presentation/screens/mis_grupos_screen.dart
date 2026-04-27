import 'package:flutter/material.dart';

import '../state_manager/inscripcion_provider.dart';
import 'package:provider/provider.dart';

import '../widgets/estado_vacio_widget.dart';
import '../widgets/grupo_inscrito_card_widget.dart';
import '../widgets/unirse_widget.dart';

class MisGruposScreen extends StatefulWidget {
  const MisGruposScreen({super.key});

  @override
  State<MisGruposScreen> createState() => _MisGruposScreenState();
}

class _MisGruposScreenState extends State<MisGruposScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
          (_) => context.read<InscripcionProvider>().cargarMisGrupos(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InscripcionProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Mis grupos')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _mostrarDialogoUnirse(context),
        icon: const Icon(Icons.add_link),
        label: const Text('Unirse a grupo'),
      ),
      body: _buildBody(context, provider),
    );
  }

  Widget _buildBody(BuildContext context, InscripcionProvider provider) {
    if (provider.cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.grupos.isEmpty) {
      return EstadoVacio(
        icono: Icons.school_outlined,
        mensaje: 'Aún no estás inscrito en ningún grupo.\n'
            'Usa el código de invitación de tu docente.',
        accion: 'Unirse a grupo',
        onAccion: () => _mostrarDialogoUnirse(context),
      );
    }

    return RefreshIndicator(
      onRefresh: () => context.read<InscripcionProvider>().cargarMisGrupos(),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        itemCount: provider.grupos.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) => GrupoInscritoCard(grupo: provider.grupos[i]),
      ),
    );
  }

  void _mostrarDialogoUnirse(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<InscripcionProvider>(),
        child: const UnirseSheet(),
      ),
    );
  }
}