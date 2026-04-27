class AppException implements Exception {
  final String mensaje;
  const AppException(this.mensaje);

  @override
  String toString() => mensaje;
}

class AuthException extends AppException {
  const AuthException(super.mensaje);
}

class NetworkException extends AppException {
  const NetworkException(super.mensaje);
}

class NotFoundException extends AppException {
  const NotFoundException(super.mensaje);
}

class ValidationException extends AppException {
  const ValidationException(super.mensaje);
}

class ServerException extends AppException {
  const ServerException(super.mensaje);
}
