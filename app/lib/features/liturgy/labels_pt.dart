import 'dates.dart';
import 'labels.dart';

/// Textos do calendário litúrgico em português (Brasil).
class PtLabels implements LiturgyLabels {
  /// [names] (`calendarios/nomes_pt.json`, chave `PAIS.id`) dá nomes em
  /// português às festas próprias dos países de língua espanhola;
  /// [country] é o calendário em uso.
  const PtLabels([this.names = const {}, this.country = '']);

  final Map<String, String> names;
  final String country;

  @override
  String get cacheId =>
      names.isEmpty ? 'PtLabels' : 'PtLabels$country${names.length}';

  static const _weekdays = [
    'Domingo',
    'Segunda-feira',
    'Terça-feira',
    'Quarta-feira',
    'Quinta-feira',
    'Sexta-feira',
    'Sábado',
  ];

  static const _fixed = {
    'christmas': 'Natal do Senhor',
    'mary_mother_of_god': 'Santa Maria, Mãe de Deus',
    'epiphany': 'Epifania do Senhor',
    'baptism_of_the_lord': 'Batismo do Senhor',
    'holy_family': 'Sagrada Família de Jesus, Maria e José',
    'ash_wednesday': 'Quarta-feira de Cinzas',
    'palm_sunday': 'Domingo de Ramos da Paixão do Senhor',
    'holy_thursday': 'Quinta-feira Santa',
    'good_friday': 'Sexta-feira da Paixão do Senhor',
    'holy_saturday': 'Sábado Santo',
    'easter_sunday': 'Domingo da Páscoa',
    'divine_mercy_sunday': '2º Domingo da Páscoa ou da Divina Misericórdia',
    'ascension_of_the_lord': 'Ascensão do Senhor',
    'pentecost_sunday': 'Domingo de Pentecostes',
    'most_holy_trinity': 'Santíssima Trindade',
    'corpus_christi': 'Santíssimo Corpo e Sangue de Cristo',
    'sacred_heart_of_jesus': 'Sagrado Coração de Jesus',
    'christ_the_king': 'Nosso Senhor Jesus Cristo, Rei do Universo',
  };

  /// Memórias móveis, que não vêm do santoral.
  static const _movable = {
    'mary_mother_of_the_church': 'Bem-aventurada Virgem Maria, Mãe da Igreja',
    'immaculate_heart_of_mary': 'Imaculado Coração da Virgem Maria',
  };

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return '$name da Semana Santa';
    if (id.startsWith('easter_octave_')) return '$name da Oitava da Páscoa';
    if (id.startsWith('advent_')) {
      if (sunday) return '$wº Domingo do Advento';
      return date.month == 12 && date.day >= 17
          ? '$name, ${date.day} de dezembro'
          : '$name da $wª Semana do Advento';
    }
    if (id.startsWith('christmas_octave_')) return '$name da Oitava do Natal';
    if (id.startsWith('before_epiphany_')) return '$name antes da Epifania';
    if (id.startsWith('after_epiphany_')) return '$name depois da Epifania';
    if (id.startsWith('lent_')) {
      if (sunday) return '$wº Domingo da Quaresma';
      return w == 0
          ? '$name depois das Cinzas'
          : '$name da $wª Semana da Quaresma';
    }
    if (id.startsWith('easter_')) {
      return sunday ? '$wº Domingo da Páscoa' : '$name da $wª Semana da Páscoa';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? '$wº Domingo do Tempo Comum'
          : '$name da $wª Semana do Tempo Comum';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  /// O nome do santoral já vem em português; as memórias móveis têm nome aqui
  /// e as festas próprias de outros países, em [names].
  @override
  String saint(String id, String fallback) =>
      _movable[id] ?? names['$country.$id'] ?? fallback;
}
