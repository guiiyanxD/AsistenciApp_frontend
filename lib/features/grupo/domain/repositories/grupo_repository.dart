import 'package:asistencia_app/features/grupo/domain/entities/grupo.dart';
import 'package:asistencia_app/features/clase/domain/entities/clase.dart';


abstract class GrupoRepository {
  Future<List<Grupo>> listar();
  Future<Grupo> crear({
    required String periodoId,
    required String materiaId,
    required String nombre,
    int? cupoMaximo,
    required List<Map<String, String>> horarios
  });
  Future<Grupo> obtener(String id);
  Future<List<Clase>> listarClases(String grupo_id);

}