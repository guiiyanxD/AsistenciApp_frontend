import 'package:asistencia_app/core/network/api_client.dart';
import 'package:asistencia_app/features/periodo_academico/domain/entities/periodo_academico.dart';
import 'package:asistencia_app/features/periodo_academico/domain/repositories/periodo_academico_repository.dart';
import '../dtos/periodo_dto.dart';

class PeriodoAcademicoRepositoryImpl implements PeriodoAcademicoRepository {

  final ApiClient _apiClient;

  PeriodoAcademicoRepositoryImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<PeriodoAcademico> actualizar(String id, String nombre,
      String tipo, DateTime fechaInicio, DateTime fechaFin) async {
    final response = await _apiClient.put('/periodos/$id', {
      'nombre': nombre,
      'tipo': tipo,
      'fecha_inicio' : fechaInicio.toIso8601String().split('T').first,
      'fecha_fin' : fechaFin.toIso8601String().split('T').first
    });
    return PeriodoDto.fromJson(response);
  }

  @override
  Future<PeriodoAcademico> crear(String nombre, String tipo,
      DateTime fechaInicio, DateTime fechaFin) async{
    print("llego aqui crear periodod");
    final response = await _apiClient.post('/periodos', {
      'docente_id' : "4516cb85-2ceb-41a2-9cc6-c7922a04f110",
      'nombre': nombre,
      'tipo': tipo,
      'fecha_inicio' : fechaInicio.toIso8601String().split('T').first,
      'fecha_fin' : fechaFin.toIso8601String().split('T').first,
    });
    //final result = PeriodoDto.fromJson(response);
    return PeriodoDto.fromJson(response);
  }

  @override
  Future<void> eliminar(String id) => _apiClient.delete('/periodos/$id');

  @override
  Future<List<PeriodoAcademico>> listar() async {
    final response = await _apiClient.get('/periodos');
    return (response['periodos'] as List)
        .map((p) => PeriodoDto.fromJson(p as Map<String, dynamic>))
        .toList();

  }

}