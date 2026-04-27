class Docente {
  final String id;
  final String nombre;
  final String email;
  final DateTime creadoEn;

  const Docente({
    required this.id,
    required this.nombre,
    required this.email,
    required this.creadoEn,
  });
}

class Estudiante {
  final String id;
  final String nombre;
  final String email;
  final DateTime creadoEn;

  const Estudiante({
    required this.id,
    required this.nombre,
    required this.email,
    required this.creadoEn,
  });
}

class SesionUsuario {
  final String token;
  final String rol;
  final String userId;
  final String nombre;
  final String email;

  const SesionUsuario({
    required this.token,
    required this.rol,
    required this.userId,
    required this.nombre,
    required this.email,
  });
}
