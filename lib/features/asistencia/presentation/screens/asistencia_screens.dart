import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../inscripcion/domain/entities/grupo_inscrito.dart';
import '../../domain/entities/asistencia_entities.dart';
import '../asistencia_provider.dart';
import '../../../inscripcion/domain/entities/inscripcion_entities.dart';
import '../../../../core/common/widgets/app_widgets.dart';

final _fmtFecha = DateFormat('dd/MM/yyyy');
final _fmtHora = DateFormat('HH:mm');

// ─────────────────────────────────────────────
// Pantalla — Marcar asistencia
// ─────────────────────────────────────────────
class MarcarAsistenciaScreen extends StatefulWidget {
  final GrupoInscrito grupo;

  const MarcarAsistenciaScreen({super.key, required this.grupo});

  @override
  State<MarcarAsistenciaScreen> createState() => _MarcarAsistenciaScreenState();
}

class _MarcarAsistenciaScreenState extends State<MarcarAsistenciaScreen> {

  Future<void> _marcar() async {
    final provider = context.read<AsistenciaProvider>();
    // En Sprint 3 se integrarán coordenadas GPS reales aquí
    await provider.marcarAsistencia(grupoId: widget.grupo.grupoId);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AsistenciaProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Marcar asistencia')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info de contexto
            _TarjetaContexto(grupo: widget.grupo),
            const SizedBox(height: 32),

            // Estado central
            Expanded(child: _buildEstadoCentral(context, provider)),

            // Botón de acción
            if (provider.status != AsistenciaStatus.exitoMarcado)
              AppButton(
                texto: 'Confirmar asistencia',
                cargando: provider.marcando,
                onPressed: provider.marcando ? null : _marcar,
              ),

            if (provider.status == AsistenciaStatus.exitoMarcado)
              OutlinedButton(
                onPressed: () {
                  provider.limpiarMarcado();
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Volver a mis grupos'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEstadoCentral(
      BuildContext context, AsistenciaProvider provider) {
    if (provider.status == AsistenciaStatus.exitoMarcado &&
        provider.ultimoMarcado != null) {
      return _ResultadoExito(resultado: provider.ultimoMarcado!);
    }

    if (provider.status == AsistenciaStatus.error) {
      return _ResultadoError(
        mensaje: provider.error ?? 'Error desconocido',
        onReintentar: () {
          provider.limpiarError();
        },
      );
    }

    return _InstruccionMarcado(marcando: provider.marcando);
  }
}

class _TarjetaContexto extends StatelessWidget {
  final GrupoInscrito grupo;
  const _TarjetaContexto({required this.grupo});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.indigo.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.class_outlined,
              color: Colors.indigo, size: 26),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(grupo.grupoNombre,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600)),
              Text(grupo.materiaNombre,
                  style: const TextStyle(
                      fontSize: 13, color: Colors.indigo)),
              Text(
                'Hoy: ${_fmtFecha.format(DateTime.now())}',
                style: TextStyle(fontSize: 12, color: Colors.grey[500]),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}

class _InstruccionMarcado extends StatelessWidget {
  final bool marcando;
  const _InstruccionMarcado({required this.marcando});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: marcando
                ? Colors.indigo.withOpacity(0.08)
                : Colors.indigo.withOpacity(0.06),
            border: Border.all(
              color: Colors.indigo.withOpacity(marcando ? 0.4 : 0.2),
              width: 2,
            ),
          ),
          child: marcando
              ? const Center(
                  child: CircularProgressIndicator(strokeWidth: 3))
              : const Icon(Icons.how_to_reg_outlined,
                  size: 52, color: Colors.indigo),
        ),
        const SizedBox(height: 24),
        Text(
          marcando ? 'Registrando tu asistencia...' : 'Listo para marcar',
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        Text(
          marcando
              ? 'Por favor espera un momento'
              : 'Presiona el botón para confirmar tu asistencia en la clase actual.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13, color: Colors.grey[500]),
        ),
      ],
    );
  }
}

class _ResultadoExito extends StatelessWidget {
  final ResultadoMarcado resultado;
  const _ResultadoExito({required this.resultado});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFE8F5E9),
          ),
          child: const Icon(Icons.check_circle_outline,
              size: 64, color: Colors.green),
        ),
        const SizedBox(height: 24),
        const Text(
          '¡Asistencia registrada!',
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.green),
        ),
        const SizedBox(height: 8),
        Text(
          'Clase: ${_fmtFecha.format(resultado.claseFecha)}'
          '\n${resultado.claseHoraInicio} — ${resultado.claseHoraFin}',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        const SizedBox(height: 6),
        Text(
          'Hora de marcado: ${_fmtHora.format(resultado.fechaMarcado)}',
          style: TextStyle(fontSize: 12, color: Colors.grey[400]),
        ),
      ],
    );
  }
}

class _ResultadoError extends StatelessWidget {
  final String mensaje;
  final VoidCallback onReintentar;

  const _ResultadoError({
    required this.mensaje,
    required this.onReintentar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.red.withOpacity(0.08),
          ),
          child: const Icon(Icons.error_outline,
              size: 64, color: Colors.red),
        ),
        const SizedBox(height: 24),
        const Text(
          'No se pudo marcar',
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.red),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            mensaje,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
        ),
        const SizedBox(height: 20),
        TextButton.icon(
          onPressed: onReintentar,
          icon: const Icon(Icons.refresh),
          label: const Text('Intentar de nuevo'),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Pantalla — Historial de asistencia
// ─────────────────────────────────────────────
class HistorialAsistenciaScreen extends StatefulWidget {
  final GrupoInscrito grupo;

  const HistorialAsistenciaScreen({super.key, required this.grupo});

  @override
  State<HistorialAsistenciaScreen> createState() =>
      _HistorialAsistenciaScreenState();
}

class _HistorialAsistenciaScreenState
    extends State<HistorialAsistenciaScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => context
          .read<AsistenciaProvider>()
          .cargarHistorial(widget.grupo.grupoId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AsistenciaProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi historial'),
        bottom: provider.totalClases > 0
            ? PreferredSize(
                preferredSize: const Size.fromHeight(48),
                child: _BarraResumen(provider: provider),
              )
            : null,
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildBody(AsistenciaProvider provider) {
    if (provider.cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.historial.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.event_busy_outlined, size: 64, color: Colors.black12),
              SizedBox(height: 16),
              Text(
                'Aún no hay registros de asistencia\npara este grupo.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => context
          .read<AsistenciaProvider>()
          .cargarHistorial(widget.grupo.grupoId),
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: provider.historial.length,
        separatorBuilder: (_, __) => const SizedBox(height: 6),
        itemBuilder: (_, i) =>
            _RegistroCard(registro: provider.historial[i]),
      ),
    );
  }
}

class _BarraResumen extends StatelessWidget {
  final AsistenciaProvider provider;
  const _BarraResumen({required this.provider});

  @override
  Widget build(BuildContext context) {
    final pct = provider.porcentajeAsistencia;
    final color = pct >= 75
        ? Colors.green
        : pct >= 50
            ? Colors.orange
            : Colors.red;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Row(children: [
        Text(
          '${provider.totalPresentes}/${provider.totalClases} clases',
          style: const TextStyle(
              color: Colors.white70, fontSize: 13),
        ),
        const Spacer(),
        Text(
          '${pct.toStringAsFixed(1)}%',
          style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: FontWeight.w600),
        ),
      ]),
    );
  }
}

class _RegistroCard extends StatelessWidget {
  final RegistroAsistencia registro;
  const _RegistroCard({required this.registro});

  @override
  Widget build(BuildContext context) {
    final color = registro.presente ? Colors.green : Colors.red;
    final icono =
        registro.presente ? Icons.check_circle_outline : Icons.cancel_outlined;
    final label = registro.presente ? 'Presente' : 'Ausente';

    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(children: [
        Icon(icono, color: color, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _fmtFecha.format(registro.claseFecha),
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w500),
              ),
              Text(
                '${registro.claseHoraInicio} — ${registro.claseHoraFin}',
                style: TextStyle(fontSize: 12, color: Colors.grey[500]),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            EstadoBadge(texto: label, color: color),
            if (registro.fechaMarcado != null)
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text(
                  _fmtHora.format(registro.fechaMarcado!),
                  style: TextStyle(fontSize: 11, color: Colors.grey[400]),
                ),
              ),
          ],
        ),
      ]),
    );
  }
}
