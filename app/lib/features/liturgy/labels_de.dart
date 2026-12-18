import 'dates.dart';
import 'labels.dart';

/// Textos do calendário litúrgico em alemão (formas do Messbuch e dos sites
/// de leituras: «1. Adventssonntag», «Montag der 1. Woche im Jahreskreis»,
/// «Aschermittwoch»).
class DeLabels implements LiturgyLabels {
  /// [saintNames] vem de `assets/conteudo/de/santoral_names.json`; na Suíça e em
  /// Luxemburgo soma os nomes de `CH.de.names.json` e `LU.de.names.json`. O
  /// próprio da Alemanha, da Áustria e de Liechtenstein já tem o `nombre` em
  /// alemão no JSON de cada país.
  const DeLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Sonntag',
    'Montag',
    'Dienstag',
    'Mittwoch',
    'Donnerstag',
    'Freitag',
    'Samstag',
  ];

  static const _fixed = {
    'christmas': 'Weihnachten (Geburt des Herrn)',
    'mary_mother_of_god': 'Hochfest der Gottesmutter Maria',
    'epiphany': 'Erscheinung des Herrn',
    'baptism_of_the_lord': 'Taufe des Herrn',
    'holy_family': 'Heilige Familie: Jesus, Maria und Josef',
    'ash_wednesday': 'Aschermittwoch',
    'palm_sunday': 'Palmsonntag: Sonntag vom Leiden des Herrn',
    'holy_thursday': 'Gründonnerstag',
    'good_friday': 'Karfreitag: Leiden und Sterben Christi',
    'holy_saturday': 'Karsamstag',
    'easter_sunday': 'Ostersonntag: Auferstehung des Herrn',
    'divine_mercy_sunday':
        '2. Sonntag der Osterzeit (Sonntag der Barmherzigkeit)',
    'ascension_of_the_lord': 'Christi Himmelfahrt',
    'pentecost_sunday': 'Pfingstsonntag',
    'most_holy_trinity': 'Heiligste Dreifaltigkeit',
    'corpus_christi': 'Fronleichnam: Leib und Blut Christi',
    'sacred_heart_of_jesus': 'Heiligstes Herz Jesu',
    'christ_the_king': 'Christkönigssonntag: Christus, König des Weltalls',
  };

  @override
  String get cacheId => 'DeLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return '$name der Karwoche';
    if (id.startsWith('easter_octave_')) {
      return t.weekday == 2 ? 'Ostermontag' : '$name der Osteroktav';
    }
    if (id.startsWith('advent_')) {
      if (sunday) return '$w. Adventssonntag';
      return date.month == 12 && date.day >= 17
          ? '$name, ${date.day}. Dezember'
          : '$name der $w. Adventswoche';
    }
    if (id.startsWith('christmas_octave_')) {
      return '${date.day - 24}. Tag der Weihnachtsoktav';
    }
    if (id.startsWith('before_epiphany_')) {
      return t.weekday == 1
          ? '2. Sonntag nach Weihnachten'
          : '$name vor Erscheinung des Herrn';
    }
    if (id.startsWith('after_epiphany_')) {
      return '$name nach Erscheinung des Herrn';
    }
    if (id.startsWith('lent_')) {
      if (sunday) return '$w. Fastensonntag';
      return w == 0
          ? '$name nach Aschermittwoch'
          : '$name der $w. Woche der Fastenzeit';
    }
    if (id.startsWith('easter_')) {
      return sunday
          ? '$w. Sonntag der Osterzeit'
          : '$name der $w. Woche der Osterzeit';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? '$w. Sonntag im Jahreskreis'
          : '$name der $w. Woche im Jahreskreis';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}
