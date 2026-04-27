import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/common/widgets/vacio_widget.dart';
import '../../../grupo/domain/entities/grupo.dart';
import '../../../grupo/presentation/state_manager/grupo_provider.dart';
import '../widgets/clase_card_widget.dart';
import '../widgets/clase_card_widget2.dart';

class ClasesGrupoScreen extends StatefulWidget {
  final Grupo grupo;
  const ClasesGrupoScreen({super.key, required this.grupo});

  @override
  State<ClasesGrupoScreen> createState() => _ClasesGrupoScreenState();
}

class _ClasesGrupoScreenState extends State<ClasesGrupoScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
            (_) => context.read<GrupoProvider>().cargarClases(widget.grupo.id));
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<GrupoProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.grupo.nombre),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(36),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(children: [
              const Icon(Icons.vpn_key_outlined, size: 14, color: Colors.white70),
              const SizedBox(width: 4),
              Text(widget.grupo.codigo_invitacion,
                  style: const TextStyle(
                      color: Colors.white70,
                      fontFamily: 'monospace',
                      fontSize: 13)),
              const SizedBox(width: 12),
              Text(widget.grupo.materia_nombre,
                  style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ]),
          ),
        ),
      ),
      body: vm.cargando
          ? const Center(child: CircularProgressIndicator())
          : vm.clases.isEmpty
          ? Vacio(
          icono: Icons.event_outlined,
          mensaje: 'No hay clases generadas para este grupo.')
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: vm.clases.length,
        separatorBuilder: (_, __) => const SizedBox(height: 6),
        itemBuilder: (_, i) => ClaseCard(clase: vm.clases[i]),
      ),
    );
  }
}
