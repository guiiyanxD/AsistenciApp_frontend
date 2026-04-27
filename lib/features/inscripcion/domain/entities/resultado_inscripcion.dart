class ResultadoInscripcion {
  final String inscripcionId;
  final String grupoId;
  final String grupoNombre;
  final String materiaNombre;
  final String periodoNombre;
  final DateTime fechaInicio;
  final DateTime fechaFin;

  const ResultadoInscripcion({
    required this.inscripcionId,
    required this.grupoId,
    required this.grupoNombre,
    required this.materiaNombre,
    required this.periodoNombre,
    required this.fechaInicio,
    required this.fechaFin,
  });
}