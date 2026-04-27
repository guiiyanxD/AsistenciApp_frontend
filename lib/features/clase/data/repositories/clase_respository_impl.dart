import '../../../../core/network/api_client.dart';
import '../../domain/entities/clase_detalle.dart';
import '../../domain/entities/resumen_asistencias_clases.dart';
import '../../domain/repositories/clase_repository.dart';
import '../dtos/clase_detalle_dto.dart';
import '../dtos/resumen_asistencias_clase_dto.dart';

class ClaseRepositoryImpl implements ClaseRepository {
  final ApiClient _api;

  ClaseRepositoryImpl(this._api);

  @override
  Future<ClaseDetalle> cambiarTipo(String claseId, String tipo) async {
    final json = await _api.put('/clases/$claseId/tipo', {'tipo': tipo});
    return ClaseDetalleDto.fromJson(json);
  }

  @override
  Future<ClaseDetalle> cancelar(
      String claseId, String observaciones) async {
    final json = await _api.put(
      '/clases/$claseId/cancelar',
      {'observaciones': observaciones},
    );
    return ClaseDetalleDto.fromJson(json);
  }

  @override
  Future<ClaseDetalle> restaurar(String claseId) async {
    final json = await _api.put('/clases/$claseId/restaurar', {});
    return ClaseDetalleDto.fromJson(json);
  }

  @override
  Future<ClaseDetalle> crearExtraordinaria({
    required String grupoId,
    required String fecha,
    required String horaInicio,
    required String horaFin,
    required String tipo,
    String? observaciones,
  }) async {
    final body = <String, dynamic>{
      'fecha': fecha,
      'hora_inicio': horaInicio,
      'hora_fin': horaFin,
      'tipo': tipo,
      if (observaciones != null) 'observaciones': observaciones,
    };
    final json = await _api.post('/grupos/$grupoId/clases', body);
    return ClaseDetalleDto.fromJson(json);
  }

  @override
  Future<ResumenAsistenciasClase> obtenerAsistencias(
      String claseId) async {
    final json = await _api.get('/clases/$claseId/asistencias');
    return ResumenAsistenciasClaseDto.fromJson(json);
  }
}
