import 'package:asistencia_app/features/periodo_academico/domain/entities/periodo_academico.dart';

class PeriodoDto {
  final String nombre;
  final String tipo;
  final DateTime fecha_inicio;
  final DateTime fecha_fin;
  final bool activo;
  final DateTime creado_en;

  PeriodoDto({
    required this.nombre,
    required this.tipo,
    required this.fecha_inicio,
    required this.fecha_fin,
    required this.activo,
    required this.creado_en,
});

  static PeriodoAcademico fromJson(Map<String, dynamic> json) {
    return PeriodoAcademico(
      id: json['id'],
      nombre: json['nombre'],
      tipo: json['tipo'],
      fecha_inicio: DateTime.parse(json['fecha_inicio']),
      fecha_fin: DateTime.parse(json['fecha_fin']),
      activo: json['activo'],
      creado_en: DateTime.parse(json['creado_en']),
    );
  }
}

