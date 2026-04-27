import '../../../../core/network/api_client.dart';
import '../../domain/entities/asistencia_entities.dart';
import '../../domain/repositories/asistencia_repository.dart';
import '../dtos/asistencia_dtos.dart';

class AsistenciaRepositoryImpl implements AsistenciaRepository {
  final ApiClient _api;

  AsistenciaRepositoryImpl(this._api);

  @override
  Future<ResultadoMarcado> marcar({
    required String grupoId,
    double? latitud,
    double? longitud,
    double? precisionMetros,
  }) async {
    final body = <String, dynamic>{'grupo_id': grupoId};
    if (latitud != null) body['latitud'] = latitud;
    if (longitud != null) body['longitud'] = longitud;
    if (precisionMetros != null) body['precision_metros'] = precisionMetros;

    final json = await _api.post('/asistencias/marcar', body);
    return ResultadoMarcadoDto.fromJson(json);
  }

  @override
  Future<List<RegistroAsistencia>> obtenerHistorial(String grupoId) async {
    final json = await _api.get('/asistencias/grupo/$grupoId/mi-historial');
    return (json['historial'] as List)
        .map((r) => RegistroAsistenciaDto.fromJson(r as Map<String, dynamic>))
        .toList();
  }
}
