import 'dates.dart';
import 'labels.dart';

/// Textos do calendário litúrgico em italiano (formas do Messale Romano e da
/// «Liturgia del giorno» da CEI: «I Domenica di Avvento», «Lunedì della
/// I settimana del Tempo Ordinario», «XXXIII Domenica del Tempo Ordinario»).
class ItLabels implements LiturgyLabels {
  /// [saintNames] vem de `assets/conteudo/it/santoral_names.json` (e, na
  /// Suíça, de `calendarios/CH.it.names.json`, que traduz o próprio do
  /// `CH.json`, escrito em francês, e nomeia o próprio de Lugano).
  const ItLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Domenica',
    'Lunedì',
    'Martedì',
    'Mercoledì',
    'Giovedì',
    'Venerdì',
    'Sabato',
  ];

  static const _fixed = {
    'christmas': 'Natale del Signore',
    'mary_mother_of_god': 'Maria Santissima Madre di Dio',
    'epiphany': 'Epifania del Signore',
    'baptism_of_the_lord': 'Battesimo del Signore',
    'holy_family': 'Santa Famiglia di Gesù, Maria e Giuseppe',
    'ash_wednesday': 'Mercoledì delle Ceneri',
    'palm_sunday': 'Domenica delle Palme e della Passione del Signore',
    'holy_thursday': 'Giovedì santo',
    'good_friday': 'Venerdì santo, Passione del Signore',
    'holy_saturday': 'Sabato santo',
    'easter_sunday': 'Domenica di Pasqua, Risurrezione del Signore',
    'divine_mercy_sunday':
        'II Domenica di Pasqua (o della Divina Misericordia)',
    'ascension_of_the_lord': 'Ascensione del Signore',
    'pentecost_sunday': 'Domenica di Pentecoste',
    'most_holy_trinity': 'Santissima Trinità',
    'corpus_christi': 'Santissimo Corpo e Sangue di Cristo',
    'sacred_heart_of_jesus': 'Sacratissimo Cuore di Gesù',
    'christ_the_king': 'Nostro Signore Gesù Cristo Re dell’universo',
  };

  static const _roman = [
    '', 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X', //
    'XI', 'XII', 'XIII', 'XIV', 'XV', 'XVI', 'XVII', 'XVIII', 'XIX', 'XX',
    'XXI', 'XXII', 'XXIII', 'XXIV', 'XXV', 'XXVI', 'XXVII', 'XXVIII',
    'XXIX', 'XXX', 'XXXI', 'XXXII', 'XXXIII', 'XXXIV',
  ];

  @override
  String get cacheId => 'ItLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  /// Semanas e domingos em algarismos romanos, como na CEI.
  String _n(int n) => _roman[n];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return '$name santo';
    if (id.startsWith('easter_octave_')) return '$name fra l’ottava di Pasqua';
    if (id.startsWith('advent_')) {
      if (sunday) return '${_n(w)} Domenica di Avvento';
      return date.month == 12 && date.day >= 17
          ? '$name ${date.day} dicembre'
          : '$name della ${_n(w)} settimana di Avvento';
    }
    if (id.startsWith('christmas_octave_')) {
      return '$name fra l’ottava di Natale';
    }
    if (id.startsWith('before_epiphany_')) return '$name prima dell’Epifania';
    if (id.startsWith('after_epiphany_')) return '$name dopo l’Epifania';
    if (id.startsWith('lent_')) {
      if (sunday) return '${_n(w)} Domenica di Quaresima';
      return w == 0
          ? '$name dopo le Ceneri'
          : '$name della ${_n(w)} settimana di Quaresima';
    }
    if (id.startsWith('easter_')) {
      return sunday
          ? '${_n(w)} Domenica di Pasqua'
          : '$name della ${_n(w)} settimana di Pasqua';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? '${_n(w)} Domenica del Tempo Ordinario'
          : '$name della ${_n(w)} settimana del Tempo Ordinario';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}
