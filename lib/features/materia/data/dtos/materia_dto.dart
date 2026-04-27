import '../../domain/entities/materia.dart';

class MateriaDto{
  static Materia fromJson(Map<String, dynamic> json) =>
      Materia(
          id: json['id'] as String,
          nombre: json['nombre'] as String,
          codigo: json['codigo'] as String,
          descripcion: json['descripcion'] as String,
          creado_en: DateTime.parse(json['creado_en'] as String)
      );
}