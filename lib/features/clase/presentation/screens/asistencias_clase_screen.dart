import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../core/common/widgets/app_widgets.dart';
import '../../domain/entities/clase_detalle.dart';
import '../../domain/entities/registro_asistencia_clase.dart';
import '../../domain/entities/resumen_asistencias_clases.dart';
import '../state_manager/clase_provider.dart';
final _fmtFecha = DateFormat('dd/MM/yyyy');
final _fmtHora = DateFormat('HH:mm');

// ─────────────────────────────────────────────
// Pantalla — Asistencias en tiempo real
// ─────────────────────────────────────────────
class AsistenciasClaseScreen extends StatefulWidget {
  final ClaseDetalle clase;

  const AsistenciasClaseScreen({super.key, required this.clase});

  @override
  State<AsistenciasClaseScreen> createState() =>
      _AsistenciasClaseScreenState();
}

class _AsistenciasClaseScreenState extends State<AsistenciasClaseScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
          (_) => context
          .read<ClasesProvider>()
          .cargarAsistencias(widget.clase.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ClasesProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Asistencias · ${_fmtFecha.format(widget.clase.fecha)}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar',
            onPressed: () => context
                .read<ClasesProvider>()
                .cargarAsistencias(widget.clase.id),
          ),
        ],
      ),
      body: provider.cargando
          ? const Center(child: CircularProgressIndicator())
          : provider.resumenActual == null
          ? Center(
        child: Text(
          provider.error ?? 'Sin datos',
          style: const TextStyle(color: Colors.grey),
        ),
      )
          : _buildContenido(provider.resumenActual!),
    );
  }

  Widget _buildContenido(ResumenAsistenciasClase resumen) {
    return RefreshIndicator(
      onRefresh: () => context
          .read<ClasesProvider>()
          .cargarAsistencias(widget.clase.id),
      child: CustomScrollView(
        slivers: [
          // Resumen numérico
          SliverToBoxAdapter(
            child: _TarjetaResumen(resumen: resumen),
          ),

          // Filtro implícito por sección
          if (resumen.presentes > 0)
            _SeccionHeader(
                titulo: 'Presentes (${resumen.presentes})',
                color: Colors.green),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (_, i) {
                final presentes = resumen.registros
                    .where((r) => r.presente)
                    .toList();
                if (i >= presentes.length) return null;
                return _RegistroCard(registro: presentes[i]);
              },
              childCount: resumen.presentes,
            ),
          ),

          if (resumen.pendientes > 0)
            _SeccionHeader(
                titulo: 'Pendientes (${resumen.pendientes})',
                color: Colors.orange),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (_, i) {
                final pendientes = resumen.registros
                    .where((r) => r.pendiente)
                    .toList();
                if (i >= pendientes.length) return null;
                return _RegistroCard(registro: pendientes[i]);
              },
              childCount: resumen.pendientes,
            ),
          ),

          if (resumen.ausentes > 0)
            _SeccionHeader(
                titulo: 'Ausentes (${resumen.ausentes})',
                color: Colors.red),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (_, i) {
                final ausentes = resumen.registros
                    .where((r) => r.ausente)
                    .toList();
                if (i >= ausentes.length) return null;
                return _RegistroCard(registro: ausentes[i]);
              },
              childCount: resumen.ausentes,
            ),
          ),

          const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
        ],
      ),
    );
  }
}

class _TarjetaResumen extends StatelessWidget {
  final ResumenAsistenciasClase resumen;
  const _TarjetaResumen({required this.resumen});

  @override
  Widget build(BuildContext context) {
    final pct = resumen.porcentajeAsistencia;
    final colorPct = pct >= 75
        ? Colors.green
        : pct >= 50
        ? Colors.orange
        : Colors.red;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${resumen.clase.horaInicio} — ${resumen.clase.horaFin}',
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w500),
                ),
                Text(
                  '${pct.toStringAsFixed(0)}%',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: colorPct),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: resumen.totalInscritos == 0
                    ? 0
                    : resumen.presentes / resumen.totalInscritos,
                backgroundColor: Colors.grey[200],
                color: colorPct,
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _Contador(
                    valor: resumen.presentes,
                    label: 'Presentes',
                    color: Colors.green),
                _Contador(
                    valor: resumen.pendientes,
                    label: 'Pendientes',
                    color: Colors.orange),
                _Contador(
                    valor: resumen.ausentes,
                    label: 'Ausentes',
                    color: Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Contador extends StatelessWidget {
  final int valor;
  final String label;
  final Color color;
  const _Contador(
      {required this.valor, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text('$valor',
          style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: color)),
      Text(label,
          style: TextStyle(fontSize: 11, color: Colors.grey[600])),
    ]);
  }
}

class _SeccionHeader extends StatelessWidget {
  final String titulo;
  final Color color;
  const _SeccionHeader({required this.titulo, required this.color});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        child: Text(
          titulo,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
              letterSpacing: .5),
        ),
      ),
    );
  }
}

class _RegistroCard extends StatelessWidget {
  final RegistroAsistenciaClase registro;
  const _RegistroCard({required this.registro});

  @override
  Widget build(BuildContext context) {
    final color = registro.presente
        ? Colors.green
        : registro.pendiente
        ? Colors.orange
        : Colors.red;
    final icono = registro.presente
        ? Icons.check_circle_outline
        : registro.pendiente
        ? Icons.pending_outlined
        : Icons.cancel_outlined;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      child: AppCard(
        padding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(children: [
          Icon(icono, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(registro.estudianteNombre,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w500)),
                Text(registro.estudianteEmail,
                    style: TextStyle(
                        fontSize: 11, color: Colors.grey[500])),
              ],
            ),
          ),
          if (registro.fechaMarcado != null)
            Text(
              _fmtHora.format(registro.fechaMarcado!),
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
        ]),
      ),
    );
  }
}
