import '../entities/clase_detalle.dart';
import '../entities/resumen_asistencias_clases.dart';

abstract class ClaseRepository {
  Future<ClaseDetalle> cambiarTipo(String claseId, String tipo);
  Future<ClaseDetalle> cancelar(String claseId, String observaciones);
  Future<ClaseDetalle> restaurar(String claseId);
  Future<ClaseDetalle> crearExtraordinaria({
    required String grupoId,
    required String fecha,
    required String horaInicio,
    required String horaFin,
    required String tipo,
    String? observaciones,
  });
  Future<ResumenAsistenciasClase> obtenerAsistencias(String claseId);
}