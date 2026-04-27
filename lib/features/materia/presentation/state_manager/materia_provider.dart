import '../../../../core/common/provider/base_provider.dart';
import '../../domain/entities/materia.dart';
import '../../domain/repository/materia_repository.dart';

class MateriaProvider extends BaseProvider {
  final MateriaRepository _repo;
  List<Materia> _materias = [];

  MateriaProvider(this._repo);

  List<Materia> get materias => _materias;

  Future<void> cargar() async {
    final resultado = await ejecutar(() => _repo.listar());
    if (resultado != null) _materias = resultado;
  }

  Future<bool> crear(String nombre, String? codigo, String? descripcion) async {
    final nueva = await ejecutar(() => _repo.crear(nombre: nombre, codigo: codigo, descripcion: descripcion));
    if (nueva != null) {
      _materias = [..._materias, nueva];
      return true;
    }
    return false;
  }

  Future<bool> actualizar(
      String id, String nombre, String? codigo, String? descripcion) async {
    final actualizada =
    await ejecutar(() => _repo.actualizar(id:id, nombre:nombre, codigo:codigo, descripcion:descripcion));
    if (actualizada != null) {
      _materias = _materias.map((m) => m.id == id ? actualizada : m).toList();
      return true;
    }
    return false;
  }

  Future<bool> eliminar(String id) async {
    final ok = await ejecutar(() => _repo.eliminar(id));
    if (true) {
      _materias = _materias.where((m) => m.id != id).toList();
      return true;
    }
    return false;
  }
}