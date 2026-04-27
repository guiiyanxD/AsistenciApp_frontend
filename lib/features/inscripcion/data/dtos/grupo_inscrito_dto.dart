import '../../domain/entities/grupo_inscrito.dart';

class GrupoInscritoDto {
  static GrupoInscrito fromJson(Map<String, dynamic> j) => GrupoInscrito(
    inscripcionId: j['id'] as String,
    grupoId: j['grupo_id'] as String,
    grupoNombre: j['grupo_nombre'] as String,
    codigoInvitacion: j['codigo_invitacion'] as String? ?? '',
    materiaNombre: j['materia_nombre'] as String,
    periodoNombre: j['periodo_nombre'] as String,
    fechaInicio: DateTime.parse(j['fecha_inicio'] as String),
    fechaFin: DateTime.parse(j['fecha_fin'] as String),
    fechaInscripcion: DateTime.parse(j['fecha_inscripcion'] as String),
    activa: j['activa'] as bool? ?? true,
  );
}
