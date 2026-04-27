import '../../domain/entities/clase_detalle.dart';

class ClaseDetalleDto {
  static ClaseDetalle fromJson(Map<String, dynamic> j) => ClaseDetalle(
    id: j['id'] as String,
    grupoId: j['grupo_id'] as String? ?? '',
    fecha: DateTime.parse(j['fecha'] as String),
    horaInicio: j['hora_inicio'] as String,
    horaFin: j['hora_fin'] as String,
    tipo: j['tipo'] as String,
    cancelada: j['cancelada'] as bool? ?? false,
    observaciones: j['observaciones'] as String?,
    creadoEn: j['creado_en'] != null
        ? DateTime.parse(j['creado_en'] as String)
        : null,
  );
}