import 'package:asistencia_app/features/clase/domain/entities/registro_asistencia_clase.dart';
import 'clase_detalle.dart';

class ResumenAsistenciasClase {
  final ClaseDetalle clase;
  final int totalInscritos;
  final int presentes;
  final int pendientes;
  final int ausentes;
  final List<RegistroAsistenciaClase> registros;

  const ResumenAsistenciasClase({
    required this.clase,
    required this.totalInscritos,
    required this.presentes,
    required this.pendientes,
    required this.ausentes,
    required this.registros,
  });

  double get porcentajeAsistencia =>
      totalInscritos == 0 ? 0 : presentes / totalInscritos * 100;
}