import '../../../../core/network/api_client.dart';
import '../../domain/entities/grupo.dart';
import '../dtos/grupo_dto.dart';
import '../../../clase/data/dtos/clase_dto.dart';
import '../../../clase/domain/entities/clase.dart';
import '../../domain/repositories/grupo_repository.dart';


class GrupoRepositoryImpl implements GrupoRepository {
  final ApiClient _api;
  GrupoRepositoryImpl({required ApiClient apiClient}): _api = apiClient;


  @override
  Future<List<Grupo>> listar() async {
    final json = await _api.get('/grupos');
    return (json['grupos'] as List)
        .map((g) => GrupoDto.fromJson(g as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Grupo> crear({required String periodoId, required String materiaId, required String nombre, int? cupoMaximo,
    required List<Map<String, String>> horarios,
  }) async {
    final json = await _api.post('/grupos', {
      'periodo_id': periodoId,
      'materia_id': materiaId,
      'nombre': nombre,
      if (cupoMaximo != null) 'cupo_maximo': cupoMaximo,
      'horarios': horarios,
    });
    return GrupoDto.fromJson(json);
  }

  @override
  Future<Grupo> obtener(String id) async {
    final json = await _api.get('/grupos/$id');
    return GrupoDto.fromJson(json);
  }



  @override
  Future<List<Clase>> listarClases(String grupoId) async {
    final json = await _api.get('/grupos/$grupoId/clases');
    return (json['clases'] as List)
        .map((c) => ClaseDto.fromJson(c as Map<String, dynamic>))
        .toList();
  }
}