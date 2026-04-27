import '../../domain/entities/usuario.dart';

class SesionDto {
  static SesionUsuario fromDocenteJson(Map<String, dynamic> json) {
    final docente = json['docente'] as Map<String, dynamic>;
    return SesionUsuario(
      token: json['token'] as String,
      rol: 'docente',
      userId: docente['id'] as String,
      nombre: docente['nombre'] as String,
      email: docente['email'] as String,
    );
  }

  static SesionUsuario fromEstudianteJson(Map<String, dynamic> json) {
    final estudiante = json['estudiante'] as Map<String, dynamic>;
    return SesionUsuario(
      token: json['token'] as String,
      rol: 'estudiante',
      userId: estudiante['id'] as String,
      nombre: estudiante['nombre'] as String,
      email: estudiante['email'] as String,
    );
  }
}
