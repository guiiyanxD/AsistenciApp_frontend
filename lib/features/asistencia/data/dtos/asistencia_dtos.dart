import '../../domain/entities/asistencia_entities.dart';

class ResultadoMarcadoDto {
  static ResultadoMarcado fromJson(Map<String, dynamic> j) {
    final asistencia = j['asistencia'] as Map<String, dynamic>;
    final clase = j['clase'] as Map<String, dynamic>;
    return ResultadoMarcado(
      asistenciaId: asistencia['id'] as String,
      estado: asistencia['estado'] as String,
      fechaMarcado: DateTime.parse(asistencia['fecha_marcado'] as String),
      claseId: clase['id'] as String,
      claseFecha: DateTime.parse(clase['fecha'] as String),
      claseHoraInicio: clase['hora_inicio'] as String,
      claseHoraFin: clase['hora_fin'] as String,
      claseTipo: clase['tipo'] as String,
    );
  }
}

class RegistroAsistenciaDto {
  static RegistroAsistencia fromJson(Map<String, dynamic> j) =>
      RegistroAsistencia(
        id: j['id'] as String,
        estado: j['estado'] as String,
        fechaMarcado: j['fecha_marcado'] != null
            ? DateTime.parse(j['fecha_marcado'] as String)
            : null,
        claseFecha: DateTime.parse(j['fecha'] as String),
        claseHoraInicio: j['hora_inicio'] as String,
        claseHoraFin: j['hora_fin'] as String,
        claseTipo: j['tipo'] as String,
      );
}
