import '../../domain/entities/registro_asistencia_clase.dart';

class RegistroAsistenciaClaseDto {
  static RegistroAsistenciaClase fromJson(Map<String, dynamic> j) =>
      RegistroAsistenciaClase(
        estudianteId: j['estudiante_id'] as String,
        estudianteNombre: j['estudiante_nombre'] as String,
        estudianteEmail: j['estudiante_email'] as String,
        asistenciaId: j['asistencia_id'] as String?,
        estado: j['estado'] as String? ?? 'ausente',
        fechaMarcado: j['fecha_marcado'] != null
            ? DateTime.parse(j['fecha_marcado'] as String)
            : null,
        latitud: (j['latitud'] as num?)?.toDouble(),
        longitud: (j['longitud'] as num?)?.toDouble(),
      );
}