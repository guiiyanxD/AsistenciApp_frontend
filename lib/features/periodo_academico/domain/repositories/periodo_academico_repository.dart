import 'package:asistencia_app/features/periodo_academico/domain/entities/periodo_academico.dart';

abstract class PeriodoAcademicoRepository {
  Future<List<PeriodoAcademico>> listar();
  Future<PeriodoAcademico> crear(String nombre, String tipo, DateTime fechaInicio, DateTime fechaFin);
  Future<PeriodoAcademico> actualizar(String id, String nombre, String tipo, DateTime fechaInicio, DateTime fechaFin);
  Future<void> eliminar(String id);
}