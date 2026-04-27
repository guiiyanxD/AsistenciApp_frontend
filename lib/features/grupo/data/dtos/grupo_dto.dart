import '../../../horario_semanal/data/dtos/horario_semanal_dto.dart';
import '../../domain/entities/grupo.dart';

class GrupoDto {
  static Grupo fromJson(Map<String, dynamic> j) {
    final horarios = (j['horarios'] as List<dynamic>? ?? [])
        .map((h) => HorarioDto.fromJson(h as Map<String, dynamic>))
        .toList();

    return Grupo(
      id: j['id'] as String,
      nombre: j['nombre'] as String,
      codigo_invitacion: j['codigo_invitacion'] as String? ?? '',
      cupo_maximo: j['cupo_maximo'] as int?,
      activo: j['activo'] as bool? ?? true,
      materia_nombre: j['materia_nombre'] as String? ?? '',
      materia_codigo: j['materia_codigo'] as String?,
      periodo_nombre: j['periodo_nombre'] as String? ?? '',
      fecha_inicio: DateTime.parse(
          j['fecha_inicio'] as String? ?? DateTime.now().toIso8601String()),
      fecha_fin: DateTime.parse(
          j['fecha_fin'] as String? ?? DateTime.now().toIso8601String()),
      horarios: horarios,
      clases_generadas: j['clases_generadas'] as int?,
    );
  }
}