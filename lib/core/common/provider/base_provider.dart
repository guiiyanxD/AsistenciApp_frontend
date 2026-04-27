import 'package:flutter/foundation.dart';

import '../../errors/exceptions.dart';

abstract class BaseProvider extends ChangeNotifier {
  bool _cargando = false;
  String? _error;

  bool get cargando => _cargando;
  String? get error => _error;

  void limpiarError() {
    _error = null;
    notifyListeners();
  }

  Future<T?> ejecutar<T>(Future<T> Function() accion) async {
    _cargando = true;
    _error = null;
    notifyListeners();
    try {
      final resultado = await accion();
      _cargando = false;
      notifyListeners();
      return resultado;
    } on AppException catch (e) {
      _error = e.mensaje;
      _cargando = false;
      notifyListeners();
      return null;
    }
  }
}
