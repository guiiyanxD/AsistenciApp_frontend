import 'package:asistencia_app/core/network/api_client.dart';
import 'package:asistencia_app/features/materia/domain/repository/materia_repository.dart';

import '../../domain/entities/materia.dart';
import '../dtos/materia_dto.dart';

class MateriaRepositoryImpl implements MateriaRepository{
  final ApiClient _apiClient;

  MateriaRepositoryImpl({required ApiClient apiClient}) : _apiClient = apiClient;


  @override
  Future<List<Materia>> listar() async {
    final response = await _apiClient.get('/materias');
    return (response['materias'] as List)
        .map((materia) => MateriaDto.fromJson(materia as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Materia> crear  ({
    required String nombre,
    required String? codigo,
    required String? descripcion,
    }) async {
      final response = await _apiClient.post('/materias', {
        'nombre': nombre,
        'codigo': codigo,
        'descripcion': descripcion,
      });
      return MateriaDto.fromJson(response);
  }

  @override
  Future<Materia> actualizar({required String id, required String nombre,
    required String? codigo, required String? descripcion}) async {
    final response = await _apiClient.put('/materias/$id', {
      'nombre': nombre,
      'codigo': codigo,
      'descripcion': descripcion
    });
    return MateriaDto.fromJson(response);
  }

  @override
  Future<void> eliminar(String id) => _apiClient.delete('/materias/$id');
}