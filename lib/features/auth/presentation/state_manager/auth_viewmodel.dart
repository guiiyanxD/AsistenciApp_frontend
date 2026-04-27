import 'package:flutter/foundation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/utils/storage_service.dart';
import '../../domain/entities/usuario.dart';
import '../../domain/repositories/auth_repository.dart';

enum AuthStatus { inicial, cargando, autenticado, error }

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _repo;
  final StorageService _storage;
  final ApiClient _apiClient;

  AuthStatus _status = AuthStatus.inicial;
  SesionUsuario? _sesion;
  String? _error;

  AuthViewModel(this._repo, this._storage, this._apiClient);

  AuthStatus get status => _status;
  SesionUsuario? get sesion => _sesion;
  String? get error => _error;
  bool get estaAutenticado => _status == AuthStatus.autenticado;

  Future<void> verificarSesionGuardada() async {
    final tiene = await _storage.tieneSesion();

    if (tiene) {
      final nombre = await _storage.obtenerNombre() ;
      final rol = await _storage.obtenerRol() ;
      final userId = await _storage.obtenerUserId();
      final token = await _storage.obtenerToken();
      _apiClient.setToken(token!);
      _sesion = SesionUsuario(
        token: token!, rol: rol!, userId: userId!, nombre: nombre!, email: '');
      _status = AuthStatus.autenticado;
      notifyListeners();
    }
  }

  Future<bool> loginDocente(String email, String password) =>
      _ejecutar(() => _repo.loginDocente(email, password));

  Future<bool> registrarDocente(
          String nombre, String email, String password, String profesion) =>
      _ejecutar(() => _repo.registrarDocente(nombre, email, password, profesion));

  Future<bool> loginEstudiante(String email, String password) =>
      _ejecutar(() => _repo.loginEstudiante(email, password));

  Future<bool> registrarEstudiante(
          String nombre, String email, String password) =>
      _ejecutar(() => _repo.registrarEstudiante(nombre, email, password));

  Future<bool> _ejecutar(Future<SesionUsuario> Function() accion) async {
    _status = AuthStatus.cargando;
    _error = null;
    notifyListeners();
    try {
      _sesion = await accion();
      _status = AuthStatus.autenticado;
      notifyListeners();
      return true;
    } on AppException catch (e) {
      _error = e.mensaje;
      _status = AuthStatus.error;
      notifyListeners();
      return false;
    }
  }

  Future<void> cerrarSesion() async {
    await _storage.cerrarSesion();
    _sesion = null;
    _status = AuthStatus.inicial;
    notifyListeners();
  }
}
