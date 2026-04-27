import '../../domain/entities/horario_semanal.dart';

class HorarioDto {
  static HorarioSemanal fromJson(Map<String, dynamic> j) => HorarioSemanal(
    id: j['id'] as String,
    diaSemana: j['dia_semana'] as String,
    horaInicio: j['hora_inicio'] as String,
    horaFin: j['hora_fin'] as String,
  );
}