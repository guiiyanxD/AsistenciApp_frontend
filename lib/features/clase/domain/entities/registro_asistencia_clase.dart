class RegistroAsistenciaClase {
  final String estudianteId;
  final String estudianteNombre;
  final String estudianteEmail;
  final String? asistenciaId;
  final String estado;
  final DateTime? fechaMarcado;
  final double? latitud;
  final double? longitud;

  const RegistroAsistenciaClase({
    required this.estudianteId,
    required this.estudianteNombre,
    required this.estudianteEmail,
    this.asistenciaId,
    required this.estado,
    this.fechaMarcado,
    this.latitud,
    this.longitud,
  });

  bool get presente => estado == 'presente';
  bool get pendiente => estado == 'pendiente';
  bool get ausente => estado == 'ausente';
}