class ResultadoMarcado {
  final String asistenciaId;
  final String estado;
  final DateTime fechaMarcado;
  final String claseId;
  final DateTime claseFecha;
  final String claseHoraInicio;
  final String claseHoraFin;
  final String claseTipo;

  const ResultadoMarcado({
    required this.asistenciaId,
    required this.estado,
    required this.fechaMarcado,
    required this.claseId,
    required this.claseFecha,
    required this.claseHoraInicio,
    required this.claseHoraFin,
    required this.claseTipo,
  });
}

class RegistroAsistencia {
  final String id;
  final String estado;
  final DateTime? fechaMarcado;
  final DateTime claseFecha;
  final String claseHoraInicio;
  final String claseHoraFin;
  final String claseTipo;

  const RegistroAsistencia({
    required this.id,
    required this.estado,
    this.fechaMarcado,
    required this.claseFecha,
    required this.claseHoraInicio,
    required this.claseHoraFin,
    required this.claseTipo,
  });

  bool get presente => estado == 'presente';
}
