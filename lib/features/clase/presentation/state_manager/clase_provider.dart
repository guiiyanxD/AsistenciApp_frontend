import 'package:flutter/material.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/clase_detalle.dart';
import '../../domain/entities/resumen_asistencias_clases.dart';
import '../../domain/repositories/clase_repository.dart';

enum ClasesStatus { inicial, cargando, exito, error }

class ClasesProvider extends ChangeNotifier {
  final ClaseRepository _repo;

  ClasesProvider(this._repo);

  ClasesStatus _status = ClasesStatus.inicial;
  ResumenAsistenciasClase? _resumenActual;
  String? _error;

  ClasesStatus get status => _status;
  ResumenAsistenciasClase? get resumenActual => _resumenActual;
  String? get error => _error;
  bool get cargando => _status == ClasesStatus.cargando;

  void limpiarError() {
    _error = null;
    _status = ClasesStatus.inicial;
    notifyListeners();
  }

  // ── Etiquetar ────────────────────────────────────────────

  Future<ClaseDetalle?> cambiarTipo(String claseId, String tipo) =>
      _ejecutar(() => _repo.cambiarTipo(claseId, tipo));

  // ── Cancelar / restaurar ─────────────────────────────────

  Future<ClaseDetalle?> cancelar(
      String claseId, String observaciones) =>
      _ejecutar(() => _repo.cancelar(claseId, observaciones));

  Future<ClaseDetalle?> restaurar(String claseId) =>
      _ejecutar(() => _repo.restaurar(claseId));

  // ── Crear extraordinaria ─────────────────────────────────

  Future<ClaseDetalle?> crearExtraordinaria({
    required String grupoId,
    required String fecha,
    required String horaInicio,
    required String horaFin,
    required String tipo,
    String? observaciones,
  }) =>
      _ejecutar(() => _repo.crearExtraordinaria(
        grupoId: grupoId,
        fecha: fecha,
        horaInicio: horaInicio,
        horaFin: horaFin,
        tipo: tipo,
        observaciones: observaciones,
      ));

  // ── Asistencias en tiempo real ───────────────────────────

  Future<void> cargarAsistencias(String claseId) async {
    _status = ClasesStatus.cargando;
    _error = null;
    notifyListeners();
    try {
      _resumenActual = await _repo.obtenerAsistencias(claseId);
      _status = ClasesStatus.exito;
    } on AppException catch (e) {
      _error = e.mensaje;
      _status = ClasesStatus.error;
    }
    notifyListeners();
  }

  // ── Helper genérico ──────────────────────────────────────

  Future<T?> _ejecutar<T>(Future<T> Function() accion) async {
    _status = ClasesStatus.cargando;
    _error = null;
    notifyListeners();
    try {
      final resultado = await accion();
      _status = ClasesStatus.exito;
      notifyListeners();
      return resultado;
    } on AppException catch (e) {
      _error = e.mensaje;
      _status = ClasesStatus.error;
      notifyListeners();
      return null;
    }
  }
}
