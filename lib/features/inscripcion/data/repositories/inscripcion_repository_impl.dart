import '../../../../core/network/api_client.dart';
import '../../domain/entities/grupo_inscrito.dart';
import '../../domain/entities/resultado_inscripcion.dart';
import '../../domain/repositories/inscripcion_repository.dart';
import '../dtos/grupo_inscrito_dto.dart';
import '../dtos/resultado_inscripcion_dto.dart';

class InscripcionRepositoryImpl implements InscripcionRepository {
  final ApiClient _api;

  InscripcionRepositoryImpl(this._api);

  @override
  Future<ResultadoInscripcion> unirseConCodigo(String codigo) async {
    final json = await _api.post(
      '/inscripciones/unirse',
      {'codigo': codigo.trim().toUpperCase()},
    );
    return ResultadoInscripcionDto.fromJson(json);
  }

  @override
  Future<List<GrupoInscrito>> listarMisGrupos() async {
    final json = await _api.get('/inscripciones/mis-grupos');
    return (json['grupos'] as List)
        .map((g) => GrupoInscritoDto.fromJson(g as Map<String, dynamic>))
        .toList();
  }
}
