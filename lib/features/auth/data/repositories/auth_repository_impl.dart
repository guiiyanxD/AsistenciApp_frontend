import '../../../../core/network/api_client.dart';
import '../../../../core/utils/storage_service.dart';
import '../../domain/entities/usuario.dart';
import '../../domain/repositories/auth_repository.dart';
import '../dtos/sesion_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient _api;
  final StorageService _storage;

  AuthRepositoryImpl(this._api, this._storage);

  @override
  Future<SesionUsuario> loginDocente(String email, String password) async {
    final json = await _api.post('/auth/login-docente',
        {'email': email, 'password': password});
    final sesion = SesionDto.fromDocenteJson(json);
    await _persistirSesion(sesion);
    return sesion;
  }

  @override
  Future<SesionUsuario> registrarDocente(
      String nombre, String email, String password, String profesion) async {
    final json = await _api.post('/auth/registro-docente',
        { 'nombre': nombre,
          'email': email,
          'password': password,
          'profesion': profesion
        });
    final sesion = SesionDto.fromDocenteJson(json);
    await _persistirSesion(sesion);
    return sesion;
  }

  @override
  Future<SesionUsuario> loginEstudiante(String email, String password) async {
    final json = await _api.post('/auth/login-estudiante',
        {'email': email, 'password': password});
    final sesion = SesionDto.fromEstudianteJson(json);
    await _persistirSesion(sesion);
    return sesion;
  }

  @override
  Future<SesionUsuario> registrarEstudiante(
      String nombre, String email, String password) async {
    final json = await _api.post('/auth/registro-estudiante',
        {'nombre': nombre, 'email': email, 'password': password});
    final sesion = SesionDto.fromEstudianteJson(json);
    await _persistirSesion(sesion);
    return sesion;
  }

  Future<void> _persistirSesion(SesionUsuario sesion) async {
    _api.setToken(sesion.token);
    await _storage.guardarSesion(
      token: sesion.token,
      rol: sesion.rol,
      userId: sesion.userId,
      nombre: sesion.nombre,
    );
  }
}
