import 'dates.dart';
import 'labels.dart';

/// Textos do calendário litúrgico em polonês (formas do Mszał Rzymski e dos
/// sites de leituras: «I Niedziela Adwentu», «Poniedziałek 1 tygodnia
/// zwykłego», «XXXIII Niedziela zwykła», «Środa Popielcowa»).
class PlLabels implements LiturgyLabels {
  /// [saintNames] vem de `assets/conteudo/pl/santoral_names.json`. O próprio da
  /// Polônia já tem o `nombre` em polonês no `PL.json`.
  const PlLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Niedziela',
    'Poniedziałek',
    'Wtorek',
    'Środa',
    'Czwartek',
    'Piątek',
    'Sobota',
  ];

  static const _fixed = {
    'christmas': 'Narodzenie Pańskie',
    'mary_mother_of_god': 'Świętej Bożej Rodzicielki Maryi',
    'epiphany': 'Objawienie Pańskie',
    'baptism_of_the_lord': 'Chrzest Pański',
    'holy_family': 'Świętej Rodziny Jezusa, Maryi i Józefa',
    'ash_wednesday': 'Środa Popielcowa',
    'palm_sunday': 'Niedziela Palmowa Męki Pańskiej',
    'holy_thursday': 'Wielki Czwartek',
    'good_friday': 'Wielki Piątek Męki Pańskiej',
    'holy_saturday': 'Wielka Sobota',
    'easter_sunday': 'Niedziela Zmartwychwstania Pańskiego (Wielkanoc)',
    'divine_mercy_sunday':
        'II Niedziela Wielkanocna, czyli Miłosierdzia Bożego',
    'ascension_of_the_lord': 'Wniebowstąpienie Pańskie',
    'pentecost_sunday': 'Zesłanie Ducha Świętego',
    'most_holy_trinity': 'Najświętszej Trójcy',
    'corpus_christi': 'Najświętszego Ciała i Krwi Chrystusa',
    'sacred_heart_of_jesus': 'Najświętszego Serca Pana Jezusa',
    'christ_the_king': 'Jezusa Chrystusa Króla Wszechświata',
  };

  static const _roman = [
    '', 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X', //
    'XI', 'XII', 'XIII', 'XIV', 'XV', 'XVI', 'XVII', 'XVIII', 'XIX', 'XX',
    'XXI', 'XXII', 'XXIII', 'XXIV', 'XXV', 'XXVI', 'XXVII', 'XXVIII',
    'XXIX', 'XXX', 'XXXI', 'XXXII', 'XXXIII', 'XXXIV',
  ];

  static const _months = [
    '', 'stycznia', 'lutego', 'marca', 'kwietnia', 'maja', 'czerwca', //
    'lipca', 'sierpnia', 'września', 'października', 'listopada', 'grudnia',
  ];

  @override
  String get cacheId => 'PlLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  /// Domingos em algarismos romanos, como no Mszał; semanas em algarismos
  /// arábicos ("Poniedziałek 1 tygodnia zwykłego").
  String _n(int n) => _roman[n];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) {
      // "Wielki Poniedziałek", "Wielki Wtorek", "Wielka Środa".
      return t.weekday == 4 ? 'Wielka $name' : 'Wielki $name';
    }
    if (id.startsWith('easter_octave_')) {
      return t.weekday == 2
          ? 'Poniedziałek Wielkanocny'
          : '$name w oktawie Wielkanocy';
    }
    if (id.startsWith('advent_')) {
      if (sunday) return '${_n(w)} Niedziela Adwentu';
      return date.month == 12 && date.day >= 17
          ? '$name ${date.day} ${_months[date.month]}'
          : '$name $w tygodnia Adwentu';
    }
    if (id.startsWith('christmas_octave_')) {
      return '$name w oktawie Narodzenia Pańskiego';
    }
    if (id.startsWith('before_epiphany_')) {
      return t.weekday == 1
          ? 'II Niedziela po Narodzeniu Pańskim'
          : '$name przed Objawieniem Pańskim';
    }
    if (id.startsWith('after_epiphany_')) {
      return '$name po Objawieniu Pańskim';
    }
    if (id.startsWith('lent_')) {
      if (sunday) return '${_n(w)} Niedziela Wielkiego Postu';
      return w == 0 ? '$name po Popielcu' : '$name $w tygodnia Wielkiego Postu';
    }
    if (id.startsWith('easter_')) {
      return sunday
          ? '${_n(w)} Niedziela Wielkanocna'
          : '$name $w tygodnia wielkanocnego';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? '${_n(w)} Niedziela zwykła'
          : '$name $w tygodnia zwykłego';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}
