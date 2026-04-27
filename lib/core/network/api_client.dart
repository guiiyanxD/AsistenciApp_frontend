import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../errors/exceptions.dart';

class ApiClient {
  final http.Client _client;
  String? _token;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  void setToken(String token) => _token = token;
  void clearToken() => _token = null;

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    if (_token != null) 'Authorization': 'Bearer $_token',
    //if (_token != null) 'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiI2ZjI2M2U1Yy1jNDY1LTRjNzktODc4Zi1lMmJjNDI2NTNhM2UiLCJyb2wiOiJkb2NlbnRlIiwiZXhwIjoxNzc1NDk3MDE1fQ.u1JBT8wyXTm5N2L8jWUwe_lCE5AIxIYGNFdgaBjvAPk',
  };

  Future<Map<String, dynamic>> get(String path) async {
    return _request(() => _client
        .get(Uri.parse('${AppConstants.apiPrefix}$path'), headers: _headers)
        .timeout(AppConstants.timeoutConexion));
  }

  Future<Map<String, dynamic>> post(String path, Map<String, dynamic> body) async {
    return _request(() => _client
        .post(Uri.parse('${AppConstants.apiPrefix}$path'),
            headers: _headers, body: jsonEncode(body))
        .timeout(AppConstants.timeoutConexion));
  }

  Future<Map<String, dynamic>> put(String path, Map<String, dynamic> body) async {
    return _request(() => _client
        .put(Uri.parse('${AppConstants.apiPrefix}$path'),
            headers: _headers, body: jsonEncode(body))
        .timeout(AppConstants.timeoutConexion));
  }

  Future<Map<String, dynamic>> delete(String path) async {
    return _request(() => _client
        .delete(Uri.parse('${AppConstants.apiPrefix}$path'), headers: _headers)
        .timeout(AppConstants.timeoutConexion));
  }

  Future<Map<String, dynamic>> _request(
      Future<http.Response> Function() call) async {
    print('Headers que se van a enviar: $_headers');
    try {
      final response = await call();
      return _procesar(response);
    } on SocketException {
      throw const NetworkException('Sin conexión al servidor');
    } on HttpException {
      throw const NetworkException('Error de red');
    } on FormatException {
      throw const ServerException('Respuesta inesperada del servidor');
    }
  }

  Map<String, dynamic> _procesar(http.Response response) {
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    switch (response.statusCode) {
      case 200:
      case 201:
        return body;
      case 400:
        throw ValidationException(body['error'] ?? 'Datos inválidos');
      case 401:
        throw AuthException(body['error'] ?? 'No autorizado');
      case 403:
        throw AuthException(body['error'] ?? 'Acceso denegado');
      case 404:
        throw NotFoundException(body['error'] ?? 'Recurso no encontrado');
      default:
        throw ServerException(body['error'] ?? 'Error del servidor');
    }
  }
}
