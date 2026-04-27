import 'package:asistencia_app/features/clase/data/dtos/registro_asistencia_dto.dart';
import '../../domain/entities/resumen_asistencias_clases.dart';
import 'clase_detalle_dto.dart';

class ResumenAsistenciasClaseDto {
  static ResumenAsistenciasClase fromJson(Map<String, dynamic> j) {
    final claseJson = j['clase'] as Map<String, dynamic>;
    final resumenJson = j['resumen'] as Map<String, dynamic>;
    final registrosJson = j['registros'] as List;

    return ResumenAsistenciasClase(
      clase: ClaseDetalleDto.fromJson(claseJson),
      totalInscritos: resumenJson['total_inscritos'] as int,
      presentes: resumenJson['presentes'] as int,
      pendientes: resumenJson['pendientes'] as int,
      ausentes: resumenJson['ausentes'] as int,
      registros: registrosJson
          .map((r) => RegistroAsistenciaClaseDto.fromJson(
          r as Map<String, dynamic>))
          .toList(),
    );
  }
}