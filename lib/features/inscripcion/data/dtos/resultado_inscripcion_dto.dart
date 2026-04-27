import '../../domain/entities/resultado_inscripcion.dart';

class ResultadoInscripcionDto {
  static ResultadoInscripcion fromJson(Map<String, dynamic> j) {
    final insc = j['inscripcion'] as Map<String, dynamic>;
    final grupo = j['grupo'] as Map<String, dynamic>;
    return ResultadoInscripcion(
      inscripcionId: insc['id'] as String,
      grupoId: grupo['id'] as String,
      grupoNombre: grupo['nombre'] as String,
      materiaNombre: grupo['materia_nombre'] as String,
      periodoNombre: grupo['periodo_nombre'] as String,
      fechaInicio: DateTime.parse(grupo['fecha_inicio'] as String),
      fechaFin: DateTime.parse(grupo['fecha_fin'] as String),
    );
  }
}