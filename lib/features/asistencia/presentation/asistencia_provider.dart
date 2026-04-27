import 'package:flutter/foundation.dart';
import '../../../../core/errors/exceptions.dart';
import '../domain/entities/asistencia_entities.dart';
import '../domain/repositories/asistencia_repository.dart';

enum AsistenciaStatus { inicial, cargando, marcando, exitoMarcado, error }

class AsistenciaProvider extends ChangeNotifier {
  final AsistenciaRepository _repo;

  AsistenciaProvider(this._repo);

  AsistenciaStatus _status = AsistenciaStatus.inicial;
  List<RegistroAsistencia> _historial = [];
  ResultadoMarcado? _ultimoMarcado;
  String? _error;

  AsistenciaStatus get status => _status;
  List<RegistroAsistencia> get historial => _historial;
  ResultadoMarcado? get ultimoMarcado => _ultimoMarcado;
  String? get error => _error;
  bool get cargando => _status == AsistenciaStatus.cargando;
  bool get marcando => _status == AsistenciaStatus.marcando;

  // Estadísticas derivadas del historial
  int get totalClases => _historial.length;
  int get totalPresentes =>
      _historial.where((r) => r.presente).length;
  double get porcentajeAsistencia => totalClases == 0
      ? 0
      : (totalPresentes / totalClases * 100);

  void limpiarError() {
    _error = null;
    _status = AsistenciaStatus.inicial;
    notifyListeners();
  }

  void limpiarMarcado() {
    _ultimoMarcado = null;
    _status = AsistenciaStatus.inicial;
    notifyListeners();
  }

  Future<bool> marcarAsistencia({
    required String grupoId,
    double? latitud,
    double? longitud,
    double? precisionMetros,
  }) async {
    _status = AsistenciaStatus.marcando;
    _error = null;
    _ultimoMarcado = null;
    notifyListeners();

    try {
      _ultimoMarcado = await _repo.marcar(
        grupoId: grupoId,
        latitud: latitud,
        longitud: longitud,
        precisionMetros: precisionMetros,
      );
      _status = AsistenciaStatus.exitoMarcado;
      notifyListeners();
      return true;
    } on AppException catch (e) {
      _error = e.mensaje;
      _status = AsistenciaStatus.error;
      notifyListeners();
      return false;
    }
  }

  Future<void> cargarHistorial(String grupoId) async {
    _status = AsistenciaStatus.cargando;
    _error = null;
    notifyListeners();

    try {
      _historial = await _repo.obtenerHistorial(grupoId);
      _status = AsistenciaStatus.inicial;
    } on AppException catch (e) {
      _error = e.mensaje;
      _status = AsistenciaStatus.error;
    }
    notifyListeners();
  }
}
