import 'dates.dart';
import 'labels.dart';

/// Textos do calendário litúrgico em espanhol (nomes do Calendario Romano
/// General em espanhol).
class EsLabels implements LiturgyLabels {
  /// [saintNames] vem de `assets/conteudo/es/santoral_nombres.json`.
  const EsLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Domingo',
    'Lunes',
    'Martes',
    'Miércoles',
    'Jueves',
    'Viernes',
    'Sábado',
  ];

  static const _months = [
    'enero',
    'febrero',
    'marzo',
    'abril',
    'mayo',
    'junio',
    'julio',
    'agosto',
    'septiembre',
    'octubre',
    'noviembre',
    'diciembre',
  ];

  static const _fixed = {
    'christmas': 'Natividad del Señor',
    'mary_mother_of_god': 'Santa María, Madre de Dios',
    'epiphany': 'Epifanía del Señor',
    'baptism_of_the_lord': 'Bautismo del Señor',
    'holy_family': 'La Sagrada Familia de Jesús, María y José',
    'ash_wednesday': 'Miércoles de Ceniza',
    'palm_sunday': 'Domingo de Ramos en la Pasión del Señor',
    'holy_thursday': 'Jueves Santo',
    'good_friday': 'Viernes Santo en la Pasión del Señor',
    'holy_saturday': 'Sábado Santo',
    'easter_sunday': 'Domingo de Pascua de la Resurrección del Señor',
    'divine_mercy_sunday': '2.º Domingo de Pascua o de la Divina Misericordia',
    'ascension_of_the_lord': 'La Ascensión del Señor',
    'pentecost_sunday': 'Domingo de Pentecostés',
    'most_holy_trinity': 'Santísima Trinidad',
    'corpus_christi': 'Santísimo Cuerpo y Sangre de Cristo',
    'sacred_heart_of_jesus': 'Sacratísimo Corazón de Jesús',
    'christ_the_king': 'Nuestro Señor Jesucristo, Rey del Universo',
  };

  @override
  String get cacheId => 'EsLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return '$name de la Semana Santa';
    if (id.startsWith('easter_octave_')) return '$name de la Octava de Pascua';
    if (id.startsWith('advent_')) {
      if (sunday) return '$w.º Domingo de Adviento';
      return date.month == 12 && date.day >= 17
          ? '$name, ${date.day} de ${_months[date.month - 1]}'
          : '$name de la $w.ª semana de Adviento';
    }
    if (id.startsWith('christmas_octave_')) {
      return '$name de la Octava de Navidad';
    }
    if (id.startsWith('before_epiphany_')) return '$name antes de la Epifanía';
    if (id.startsWith('after_epiphany_')) {
      return '$name después de la Epifanía';
    }
    if (id.startsWith('lent_')) {
      if (sunday) return '$w.º Domingo de Cuaresma';
      return w == 0
          ? '$name después de Ceniza'
          : '$name de la $w.ª semana de Cuaresma';
    }
    if (id.startsWith('easter_')) {
      return sunday
          ? '$w.º Domingo de Pascua'
          : '$name de la $w.ª semana de Pascua';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? '$w.º Domingo del Tiempo Ordinario'
          : '$name de la $w.ª semana del Tiempo Ordinario';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}
