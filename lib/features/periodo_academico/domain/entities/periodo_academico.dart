class PeriodoAcademico {
  final String id;
  final String nombre;
  final String tipo;
  final DateTime fecha_inicio;
  final DateTime fecha_fin;
  final bool activo;
  final DateTime creado_en;

  const PeriodoAcademico({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.fecha_inicio,
    required this.fecha_fin,
    required this.activo,
    required this.creado_en,

  });

  String get duracionFormateada{
    final dias = fecha_fin.difference(this.fecha_inicio).inDays;
    return '$dias dias';
  }
}