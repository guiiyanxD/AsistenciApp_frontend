import '../entities/usuario.dart';

abstract class AuthRepository {
  Future<SesionUsuario> loginDocente(String email, String password);
  Future<SesionUsuario> registrarDocente(String nombre, String email, String password, String profesion);
  Future<SesionUsuario> loginEstudiante(String email, String password);
  Future<SesionUsuario> registrarEstudiante(String nombre, String email, String password);
}
