class AppConstants {

  static const String baseUrl = 'https://asistenciapp-backend.onrender.com';
  //static const String baseUrl = 'http://10.0.2.2:8000';
  //static const String baseUrl = 'http://192.168.100.18:8000';
  static const String apiPrefix = '$baseUrl/api';

  // Claves de almacenamiento seguro
  static const String keyToken = 'auth_token';
  static const String keyRol = 'auth_rol';
  static const String keyUserId = 'auth_user_id';
  static const String keyUserNombre = 'auth_user_nombre';

  // Timeouts
  static const Duration timeoutConexion = Duration(seconds: 10);

  static const List<String> tiposPeriodo = [
    'mensual',
    'bimestral',
    'trimestral',
    'semestral',
    'anual',
    'personalizado',
  ];

  static const List<String> diasSemana = [
    'lunes',
    'martes',
    'miercoles',
    'jueves',
    'viernes',
    'sabado',
    'domingo',
  ];
}
