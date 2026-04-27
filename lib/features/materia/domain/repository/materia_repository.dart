import '../entities/materia.dart';

abstract class MateriaRepository {
  Future<List<Materia>> listar();
  Future<Materia> crear({
    required String nombre,
    required String? codigo,
    required String? descripcion,
    });
  Future<Materia> actualizar({
    required String id,
    required String nombre,
    required String? codigo,
    required String? descripcion
    });
  Future<void> eliminar(String id);
}