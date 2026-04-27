import '../../../../core/common/provider/base_provider.dart';
import '../../../clase/domain/entities/clase.dart';
import '../../domain/entities/grupo.dart';
import '../../domain/repositories/grupo_repository.dart';

class GrupoProvider extends BaseProvider {
  final GrupoRepository _repo;
  List<Grupo> _grupos = [];
  List<Clase> _clases = [];

  GrupoProvider(this._repo);

  List<Grupo> get grupos => _grupos;
  List<Clase> get clases => _clases;

  Future<void> cargar() async {
    final resultado = await ejecutar(() => _repo.listar());
    if (resultado != null) _grupos = resultado;
  }

  Future<Grupo?> crear({
    required String periodoId,
    required String materiaId,
    required String nombre,
    int? cupoMaximo,
    required List<Map<String, String>> horarios,
  }) async {
    final nuevo = await ejecutar(() => _repo.crear(
      periodoId: periodoId,
      materiaId: materiaId,
      nombre: nombre,
      cupoMaximo: cupoMaximo,
      horarios: horarios,
    ));
    if (nuevo != null) {
      _grupos = [nuevo, ..._grupos];
    }
    return nuevo;
  }

  Future<void> cargarClases(String grupoId) async {
    final resultado = await ejecutar(() => _repo.listarClases(grupoId));
    if (resultado != null) _clases = resultado;
  }
}