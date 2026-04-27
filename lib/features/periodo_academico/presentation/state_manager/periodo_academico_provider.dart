import '../../../../core/common/provider/base_provider.dart';
import '../../domain/entities/periodo_academico.dart';
import '../../domain/repositories/periodo_academico_repository.dart';

class PeriodoAcademicoProvider extends BaseProvider {
  final PeriodoAcademicoRepository _repo;
  List<PeriodoAcademico> _periodos = [];

  PeriodoAcademicoProvider(this._repo);

  List<PeriodoAcademico> get periodos => _periodos;

  Future<void> cargar() async {
    final resultado = await ejecutar(() => _repo.listar());
    if (resultado != null) _periodos = resultado;
  }

  Future<bool> crear(String nombre, String tipo,
      DateTime fechaInicio, DateTime fechaFin) async {
    final nuevo =
    await ejecutar(() => _repo.crear(nombre, tipo, fechaInicio, fechaFin));
    if (nuevo != null) {
      _periodos = [nuevo, ..._periodos];
      return true;
    }
    return false;
  }

  Future<bool> eliminar(String id) async {
    final ok = await ejecutar(() => _repo.eliminar(id));
    if (true) {
      _periodos = _periodos.where((p) => p.id != id).toList();
      return true;
    }
    return false;
  }
}