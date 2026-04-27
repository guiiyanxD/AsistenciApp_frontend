class ClaseDetalle {
  final String id;
  final String grupoId;
  final DateTime fecha;
  final String horaInicio;
  final String horaFin;
  final String tipo;
  final bool cancelada;
  final String? observaciones;
  final DateTime? creadoEn;

  const ClaseDetalle({
    required this.id,
    required this.grupoId,
    required this.fecha,
    required this.horaInicio,
    required this.horaFin,
    required this.tipo,
    required this.cancelada,
    this.observaciones,
    this.creadoEn,
  });

  bool get esHoy {
    final hoy = DateTime.now();
    return fecha.year == hoy.year &&
        fecha.month == hoy.month &&
        fecha.day == hoy.day;
  }

  ClaseDetalle copyWith({
    String? tipo,
    bool? cancelada,
    String? observaciones,
  }) =>
      ClaseDetalle(
        id: id,
        grupoId: grupoId,
        fecha: fecha,
        horaInicio: horaInicio,
        horaFin: horaFin,
        tipo: tipo ?? this.tipo,
        cancelada: cancelada ?? this.cancelada,
        observaciones: observaciones ?? this.observaciones,
        creadoEn: creadoEn,
      );
}