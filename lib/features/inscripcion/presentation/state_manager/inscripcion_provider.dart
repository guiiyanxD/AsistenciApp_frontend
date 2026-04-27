import 'package:flutter/material.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../domain/entities/grupo_inscrito.dart';
import '../../domain/entities/resultado_inscripcion.dart';
import '../../domain/repositories/inscripcion_repository.dart';
enum InscripcionStatus { inicial, cargando, exito, error }

class InscripcionProvider extends ChangeNotifier {
  final InscripcionRepository _repo;

  InscripcionProvider(this._repo);

  InscripcionStatus _status = InscripcionStatus.inicial;
  List<GrupoInscrito> _grupos = [];
  ResultadoInscripcion? _ultimaInscripcion;
  String? _error;

  InscripcionStatus get status => _status;
  List<GrupoInscrito> get grupos => _grupos;
  ResultadoInscripcion? get ultimaInscripcion => _ultimaInscripcion;
  String? get error => _error;
  bool get cargando => _status == InscripcionStatus.cargando;

  void limpiarError() {
    _error = null;
    _status = InscripcionStatus.inicial;
    notifyListeners();
  }

  Future<bool> unirseConCodigo(String codigo) async {
    _status = InscripcionStatus.cargando;
    _error = null;
    notifyListeners();

    try {
      _ultimaInscripcion = await _repo.unirseConCodigo(codigo);
      // Refrescar la lista de grupos tras inscribirse exitosamente
      await _cargarGruposSilencioso();
      _status = InscripcionStatus.exito;
      notifyListeners();
      return true;
    } on AppException catch (e) {
      _error = e.mensaje;
      _status = InscripcionStatus.error;
      notifyListeners();
      return false;
    }
  }

  Future<void> cargarMisGrupos() async {
    _status = InscripcionStatus.cargando;
    _error = null;
    notifyListeners();

    try {
      _grupos = await _repo.listarMisGrupos();
      _status = InscripcionStatus.exito;
    } on AppException catch (e) {
      _error = e.mensaje;
      _status = InscripcionStatus.error;
    }
    notifyListeners();
  }

  // Recarga silenciosa sin cambiar el status visible al usuario
  Future<void> _cargarGruposSilencioso() async {
    try {
      _grupos = await _repo.listarMisGrupos();
    } catch (_) {}
  }
}
