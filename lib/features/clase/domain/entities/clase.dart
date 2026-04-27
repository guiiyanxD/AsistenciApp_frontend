class Clase{
  final String id;
  final DateTime fecha;
  final String hora_inicio;
  final String hora_fin;
  final String tipo;
  final bool cancelada;
  final String? observaciones;

  Clase({
    required this.id,
    required this.fecha,
    required this.hora_inicio,
    required this.hora_fin,
    required this.tipo,
    required this.cancelada,
    required this.observaciones,
});
  bool get esHoy {
    final hoy = DateTime.now();
    return fecha.year == hoy.year &&
        fecha.month == hoy.month &&
        fecha.day == hoy.day;
  }
}