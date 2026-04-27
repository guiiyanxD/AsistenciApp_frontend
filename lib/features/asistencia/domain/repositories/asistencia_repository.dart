import '../entities/asistencia_entities.dart';

abstract class AsistenciaRepository {
  Future<ResultadoMarcado> marcar({
    required String grupoId,
    double? latitud,
    double? longitud,
    double? precisionMetros,
  });

  Future<List<RegistroAsistencia>> obtenerHistorial(String grupoId);
}
