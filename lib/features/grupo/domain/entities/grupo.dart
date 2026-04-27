import '../../../horario_semanal/domain/entities/horario_semanal.dart';

class Grupo{
  final String id;
  final String nombre;
  final String codigo_invitacion;
  final int? cupo_maximo;
  final bool activo;
  final String materia_nombre;
  final String? materia_codigo;
  final String periodo_nombre;
  final DateTime fecha_inicio;
  final DateTime fecha_fin;
  final List<HorarioSemanal> horarios;
  final int? clases_generadas;

  Grupo({
    required this.id,
    required this.nombre,
    required this.codigo_invitacion,
    this.cupo_maximo,
    required this.activo,
    required this.materia_nombre,
    required this.materia_codigo,
    required this.periodo_nombre,
    required this.fecha_inicio,
    required this.fecha_fin,
    this.horarios = const [],
    this.clases_generadas,
  });
}

