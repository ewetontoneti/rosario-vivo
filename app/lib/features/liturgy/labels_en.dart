import 'dates.dart';
import 'labels.dart';

/// Textos do calendário litúrgico em inglês (nomes do Roman Missal em inglês).
class EnLabels implements LiturgyLabels {
  /// [saintNames] vem de `assets/conteudo/en/santoral_names.json` (e, para os
  /// EUA e demais países, dos nomes próprios do calendário nacional).
  const EnLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Sunday',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
  ];

  static const _ordinals = [
    '',
    'First',
    'Second',
    'Third',
    'Fourth',
    'Fifth',
    'Sixth',
    'Seventh',
    'Eighth',
    'Ninth',
    'Tenth',
    'Eleventh',
    'Twelfth',
    'Thirteenth',
    'Fourteenth',
    'Fifteenth',
    'Sixteenth',
    'Seventeenth',
    'Eighteenth',
    'Nineteenth',
    'Twentieth',
    'Twenty-First',
    'Twenty-Second',
    'Twenty-Third',
    'Twenty-Fourth',
    'Twenty-Fifth',
    'Twenty-Sixth',
    'Twenty-Seventh',
    'Twenty-Eighth',
    'Twenty-Ninth',
    'Thirtieth',
    'Thirty-First',
    'Thirty-Second',
    'Thirty-Third',
    'Thirty-Fourth',
  ];

  static const _fixed = {
    'christmas': 'The Nativity of the Lord',
    'mary_mother_of_god': 'Mary, the Holy Mother of God',
    'epiphany': 'The Epiphany of the Lord',
    'baptism_of_the_lord': 'The Baptism of the Lord',
    'holy_family': 'The Holy Family of Jesus, Mary and Joseph',
    'ash_wednesday': 'Ash Wednesday',
    'palm_sunday': 'Palm Sunday of the Passion of the Lord',
    'holy_thursday': 'Holy Thursday',
    'good_friday': 'Friday of the Passion of the Lord (Good Friday)',
    'holy_saturday': 'Holy Saturday',
    'easter_sunday': 'Easter Sunday of the Resurrection of the Lord',
    'divine_mercy_sunday':
        'Second Sunday of Easter (or Sunday of Divine Mercy)',
    'ascension_of_the_lord': 'The Ascension of the Lord',
    'pentecost_sunday': 'Pentecost Sunday',
    'most_holy_trinity': 'The Most Holy Trinity',
    'corpus_christi': 'The Most Holy Body and Blood of Christ',
    'sacred_heart_of_jesus': 'The Most Sacred Heart of Jesus',
    'christ_the_king': 'Our Lord Jesus Christ, King of the Universe',
  };

  @override
  String get cacheId => 'EnLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  String _ord(int n) => _ordinals[n];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return '$name of Holy Week';
    if (id.startsWith('easter_octave_')) {
      return '$name within the Octave of Easter';
    }
    if (id.startsWith('advent_')) {
      if (sunday) return '${_ord(w)} Sunday of Advent';
      return date.month == 12 && date.day >= 17
          ? '$name, December ${date.day}'
          : '$name of the ${_ord(w)} Week of Advent';
    }
    if (id.startsWith('christmas_octave_')) {
      return '$name within the Octave of Christmas';
    }
    if (id.startsWith('before_epiphany_')) return '$name before Epiphany';
    if (id.startsWith('after_epiphany_')) return '$name after Epiphany';
    if (id.startsWith('lent_')) {
      if (sunday) return '${_ord(w)} Sunday of Lent';
      return w == 0
          ? '$name after Ash Wednesday'
          : '$name of the ${_ord(w)} Week of Lent';
    }
    if (id.startsWith('easter_')) {
      return sunday
          ? '${_ord(w)} Sunday of Easter'
          : '$name of the ${_ord(w)} Week of Easter';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? '${_ord(w)} Sunday in Ordinary Time'
          : '$name of the ${_ord(w)} Week in Ordinary Time';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}
