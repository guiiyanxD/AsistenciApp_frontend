import '../entities/grupo_inscrito.dart';
import '../entities/resultado_inscripcion.dart';

abstract class InscripcionRepository {
  Future<ResultadoInscripcion> unirseConCodigo(String codigo);
  Future<List<GrupoInscrito>> listarMisGrupos();
}
