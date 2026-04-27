import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/app_constants.dart';

class StorageService {
  final FlutterSecureStorage _storage;

  StorageService({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  Future<void> guardarSesion({
    required String token,
    required String rol,
    required String userId,
    required String nombre,
  }) async {
    await Future.wait([
      _storage.write(key: AppConstants.keyToken, value: token),
      _storage.write(key: AppConstants.keyRol, value: rol),
      _storage.write(key: AppConstants.keyUserId, value: userId),
      _storage.write(key: AppConstants.keyUserNombre, value: nombre),
    ]);
  }

  Future<String?> obtenerToken() =>
      _storage.read(key: AppConstants.keyToken);

  Future<String?> obtenerRol() =>
      _storage.read(key: AppConstants.keyRol);

  Future<String?> obtenerUserId() =>
      _storage.read(key: AppConstants.keyUserId);

  Future<String?> obtenerNombre() =>
      _storage.read(key: AppConstants.keyUserNombre);

  Future<bool> tieneSesion() async =>
      (await obtenerToken()) != null;

  Future<void> cerrarSesion() async => _storage.deleteAll();
}
