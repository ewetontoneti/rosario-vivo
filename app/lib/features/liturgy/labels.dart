import 'dates.dart';

/// Textos do calendário litúrgico num idioma.
abstract class LiturgyLabels {
  /// Dia da semana; 1 = domingo.
  String weekday(int wd);

  /// Nome do dia do Próprio do Tempo; [id] é o da celebração gerada em
  /// `_temporal`, [t] o tempo litúrgico e [date] o dia (para o dia do mês de
  /// 17 a 24/12).
  String temporal(String id, LiturgicalTime t, DateTime date);

  /// Nome de uma celebração do santoral; [fallback] é o nome do arquivo.
  String saint(String id, String fallback);
}
