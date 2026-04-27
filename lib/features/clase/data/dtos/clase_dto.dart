import '../../domain/entities/clase.dart';
class ClaseDto {
  static Clase fromJson(Map<String, dynamic> j) => Clase(
    id: j['id'] as String,
    fecha: DateTime.parse(j['fecha'] as String),
    hora_inicio: j['hora_inicio'] as String,
    hora_fin: j['hora_fin'] as String,
    tipo: j['tipo'] as String,
    cancelada: j['cancelada'] as bool? ?? false,
    observaciones: j['observaciones'] as String?,
  );
}