import 'dates.dart';
import 'labels.dart';

/// Textos do calendário litúrgico em francês (formas do Missel romain e da
/// AELF: «1er dimanche de l’Avent», «Lundi de la 3e semaine du temps
/// ordinaire»).
class FrLabels implements LiturgyLabels {
  /// [saintNames] vem de `assets/conteudo/fr/santoral_names.json` (e, no
  /// Canadá, de `calendarios/CA.fr.names.json`, que traduz o próprio do
  /// `CA.json`, escrito em inglês).
  const FrLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Dimanche',
    'Lundi',
    'Mardi',
    'Mercredi',
    'Jeudi',
    'Vendredi',
    'Samedi',
  ];

  static const _fixed = {
    'christmas': 'Nativité du Seigneur',
    'mary_mother_of_god': 'Sainte Marie, Mère de Dieu',
    'epiphany': 'Épiphanie du Seigneur',
    'baptism_of_the_lord': 'Baptême du Seigneur',
    'holy_family': 'La Sainte Famille de Jésus, Marie et Joseph',
    'ash_wednesday': 'Mercredi des Cendres',
    'palm_sunday': 'Dimanche des Rameaux et de la Passion du Seigneur',
    'holy_thursday': 'Jeudi saint',
    'good_friday': 'Vendredi saint, Passion du Seigneur',
    'holy_saturday': 'Samedi saint',
    'easter_sunday': 'Dimanche de Pâques, Résurrection du Seigneur',
    'divine_mercy_sunday':
        '2e dimanche de Pâques (ou dimanche de la Divine Miséricorde)',
    'ascension_of_the_lord': 'Ascension du Seigneur',
    'pentecost_sunday': 'Dimanche de la Pentecôte',
    'most_holy_trinity': 'La Sainte Trinité',
    'corpus_christi': 'Le Saint Sacrement du Corps et du Sang du Christ',
    'sacred_heart_of_jesus': 'Le Sacré-Cœur de Jésus',
    'christ_the_king': 'Notre Seigneur Jésus Christ, Roi de l’univers',
  };

  @override
  String get cacheId => 'FrLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  /// «1re», «2e»... (feminino, para «semaine»).
  String _week(int n) => n == 1 ? '1re' : '${n}e';

  /// «1er», «2e»... (masculino, para «dimanche»).
  String _sun(int n) => n == 1 ? '1er' : '${n}e';

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return '$name saint';
    if (id.startsWith('easter_octave_')) return '$name dans l’octave de Pâques';
    if (id.startsWith('advent_')) {
      if (sunday) return '${_sun(w)} dimanche de l’Avent';
      return date.month == 12 && date.day >= 17
          ? '$name ${date.day} décembre'
          : '$name de la ${_week(w)} semaine de l’Avent';
    }
    if (id.startsWith('christmas_octave_')) {
      return '$name dans l’octave de Noël';
    }
    if (id.startsWith('before_epiphany_')) return '$name avant l’Épiphanie';
    if (id.startsWith('after_epiphany_')) return '$name après l’Épiphanie';
    if (id.startsWith('lent_')) {
      if (sunday) return '${_sun(w)} dimanche de Carême';
      return w == 0
          ? '$name après les Cendres'
          : '$name de la ${_week(w)} semaine de Carême';
    }
    if (id.startsWith('easter_')) {
      return sunday
          ? '${_sun(w)} dimanche de Pâques'
          : '$name de la ${_week(w)} semaine de Pâques';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? '${_sun(w)} dimanche du temps ordinaire'
          : '$name de la ${_week(w)} semaine du temps ordinaire';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}
