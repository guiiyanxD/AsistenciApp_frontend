import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/clase_detalle.dart';
import '../state_manager/clase_provider.dart';
import '../widgets/accion_card_widget.dart';
import '../widgets/info_fila_widget.dart';
import 'asistencias_clase_screen.dart';
final _fmtFecha = DateFormat('dd/MM/yyyy');

class DetalleClaseScreen extends StatelessWidget {
  final ClaseDetalle clase;
  final void Function(ClaseDetalle) onClaseActualizada;

  const DetalleClaseScreen({
    super.key,
    required this.clase,
    required this.onClaseActualizada,
  });

  Color get _colorTipo => switch (clase.tipo) {
    'examen'     => Colors.red,
    'exposicion' => Colors.orange,
    _            => Colors.indigo,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_fmtFecha.format(clase.fecha)),
        actions: [
          if (!clase.cancelada)
            IconButton(
              icon: const Icon(Icons.people_outline),
              tooltip: 'Ver asistencias',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AsistenciasClaseScreen(clase: clase),
                ),
              ),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Tarjeta de info
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _colorTipo.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      clase.tipo.toUpperCase(),
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: _colorTipo),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (clase.cancelada)
                    EstadoBadge(texto: 'Cancelada', color: Colors.grey),
                ]),
                const SizedBox(height: 12),
                InfoFila(
                    icono: Icons.calendar_today,
                    texto: _fmtFecha.format(clase.fecha)),
                const SizedBox(height: 6),
                InfoFila(
                    icono: Icons.schedule,
                    texto:
                    '${clase.horaInicio} — ${clase.horaFin}'),
                if (clase.observaciones != null &&
                    clase.observaciones!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  InfoFila(
                      icono: Icons.notes,
                      texto: clase.observaciones!),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Acciones
          const Text('Acciones',
              style:
              TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),

          if (!clase.cancelada) ...[
            AccionCard(
              icono: Icons.label_outline,
              titulo: 'Cambiar tipo de clase',
              subtitulo: 'Clase, examen o exposición',
              color: Colors.indigo,
              onTap: () => _mostrarCambioTipo(context),
            ),
            const SizedBox(height: 8),
            AccionCard(
              icono: Icons.cancel_outlined,
              titulo: 'Cancelar clase',
              subtitulo: 'Con justificación obligatoria',
              color: Colors.red,
              onTap: () => _mostrarCancelar(context),
            ),
          ] else
            AccionCard(
              icono: Icons.restore,
              titulo: 'Restaurar clase',
              subtitulo: 'Reactivar clase cancelada',
              color: Colors.green,
              onTap: () => _restaurar(context),
            ),

          const SizedBox(height: 8),
          if (!clase.cancelada)
            AccionCard(
              icono: Icons.people_outline,
              titulo: 'Ver asistencias en tiempo real',
              subtitulo: 'Quién asistió y quién no',
              color: Colors.teal,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      AsistenciasClaseScreen(clase: clase),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _mostrarCambioTipo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<ClasesProvider>(),
        child: _CambioTipoSheet(
          claseActual: clase,
          onActualizada: onClaseActualizada,
        ),
      ),
    );
  }

  void _mostrarCancelar(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<ClasesProvider>(),
        child: _CancelarSheet(
          claseId: clase.id,
          onCancelada: onClaseActualizada,
        ),
      ),
    );
  }

  Future<void> _restaurar(BuildContext context) async {
    final provider = context.read<ClasesProvider>();
    final restaurada = await provider.restaurar(clase.id);
    if (restaurada != null && context.mounted) {
      onClaseActualizada(restaurada);
      mostrarSnackbar(context, 'Clase restaurada correctamente');
      Navigator.pop(context);
    } else if (context.mounted) {
      mostrarSnackbar(context, provider.error ?? 'Error al restaurar',
          esError: true);
    }
  }
}


class _CambioTipoSheet extends StatefulWidget {
  final ClaseDetalle claseActual;
  final void Function(ClaseDetalle) onActualizada;

  const _CambioTipoSheet(
      {required this.claseActual, required this.onActualizada});

  @override
  State<_CambioTipoSheet> createState() => _CambioTipoSheetState();
}

class _CambioTipoSheetState extends State<_CambioTipoSheet> {
  late String _tipoSeleccionado;

  @override
  void initState() {
    super.initState();
    _tipoSeleccionado = widget.claseActual.tipo;
  }

  Future<void> _guardar() async {
    if (_tipoSeleccionado == widget.claseActual.tipo) {
      Navigator.pop(context);
      return;
    }
    final provider = context.read<ClasesProvider>();
    final actualizada =
    await provider.cambiarTipo(widget.claseActual.id, _tipoSeleccionado);
    if (!mounted) return;
    if (actualizada != null) {
      widget.onActualizada(actualizada);
      Navigator.pop(context);
      mostrarSnackbar(context, 'Tipo de clase actualizado');
    } else {
      mostrarSnackbar(context, provider.error ?? 'Error', esError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ClasesProvider>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Cambiar tipo de clase',
              style:
              TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
          const SizedBox(height: 20),
          ...['clase', 'examen', 'exposicion'].map(
                (tipo) => RadioListTile<String>(
              value: tipo,
              groupValue: _tipoSeleccionado,
              title: Text(tipo[0].toUpperCase() + tipo.substring(1)),
              onChanged: (v) => setState(() => _tipoSeleccionado = v!),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 16),
          AppButton(
            texto: 'Guardar cambio',
            cargando: provider.cargando,
            onPressed: _guardar,
          ),
        ],
      ),
    );
  }
}

class _CancelarSheet extends StatefulWidget {
  final String claseId;
  final void Function(ClaseDetalle) onCancelada;

  const _CancelarSheet(
      {required this.claseId, required this.onCancelada});

  @override
  State<_CancelarSheet> createState() => _CancelarSheetState();
}

class _CancelarSheetState extends State<_CancelarSheet> {
  final _formKey = GlobalKey<FormState>();
  final _obsCtrl = TextEditingController();

  @override
  void dispose() {
    _obsCtrl.dispose();
    super.dispose();
  }

  Future<void> _cancelar() async {
    if (!_formKey.currentState!.validate()) return;
    final provider = context.read<ClasesProvider>();
    final cancelada =
    await provider.cancelar(widget.claseId, _obsCtrl.text.trim());
    if (!mounted) return;
    if (cancelada != null) {
      widget.onCancelada(cancelada);
      Navigator.pop(context);
      mostrarSnackbar(context, 'Clase cancelada');
    } else {
      mostrarSnackbar(context, provider.error ?? 'Error al cancelar',
          esError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ClasesProvider>();
    return Padding(
      padding: EdgeInsets.fromLTRB(
          24, 20, 24, MediaQuery.of(context).viewInsets.bottom + 32),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Cancelar clase',
                style: TextStyle(
                    fontSize: 17, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(
              'Las clases canceladas no cuentan en el cálculo de asistencia.',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            AppTextField(
              label: 'Motivo de cancelación *',
              controller: _obsCtrl,
              maxLines: 3,
              prefixIcon: Icons.notes,
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'El motivo es obligatorio'
                  : null,
            ),
            const SizedBox(height: 20),
            AppButton(
              texto: 'Confirmar cancelación',
              cargando: provider.cargando,
              onPressed: _cancelar,
            ),
          ],
        ),
      ),
    );
  }
}
