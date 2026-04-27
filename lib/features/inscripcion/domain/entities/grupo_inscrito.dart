class GrupoInscrito {
  final String inscripcionId;
  final String grupoId;
  final String grupoNombre;
  final String codigoInvitacion;
  final String materiaNombre;
  final String periodoNombre;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final DateTime fechaInscripcion;
  final bool activa;

  const GrupoInscrito({
    required this.inscripcionId,
    required this.grupoId,
    required this.grupoNombre,
    required this.codigoInvitacion,
    required this.materiaNombre,
    required this.periodoNombre,
    required this.fechaInicio,
    required this.fechaFin,
    required this.fechaInscripcion,
    required this.activa,
  });
}