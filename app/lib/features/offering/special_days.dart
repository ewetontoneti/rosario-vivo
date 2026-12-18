import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import '../liturgy/dates.dart';

DateTime _utc(DateTime d) => DateTime.utc(d.year, d.month, d.day);

bool _sameDay(DateTime d, DateTime other) =>
    d.year == other.year && d.month == other.month && d.day == other.day;

/// Dias de silêncio: o app não pede nada (nem convite, nem link de oferta,
/// nem pedido de avaliação). Cinzas, Sexta e Sábado Santos e Finados.
bool isSilentDay(DateTime day) {
  final e = easter(day.year);
  return _sameDay(day, ashWednesday(day.year)) ||
      _sameDay(day, e.subtract(const Duration(days: 2))) ||
      _sameDay(day, e.subtract(const Duration(days: 1))) ||
      (day.month == 11 && day.day == 2);
}

/// Domingo de Ramos até o Domingo de Páscoa, sem a Sexta e o Sábado Santos.
bool _isHolyWeek(DateTime day) {
  final e = easter(day.year);
  final d = _utc(day);
  return !d.isBefore(e.subtract(const Duration(days: 7))) &&
      !d.isAfter(e) &&
      !isSilentDay(day);
}

/// Como cada país marca o Dia das Mães. Fontes e datas em
/// `docs/pesquisa/dias-especiais.md`. País fora da tabela: sem convite.
typedef _MothersRule = bool Function(DateTime d);

bool _nthSunday(DateTime d, int month, int n) =>
    d.month == month &&
    d.weekday == DateTime.sunday &&
    d.day > (n - 1) * 7 &&
    d.day <= n * 7;

bool _lastSunday(DateTime d, int month) =>
    d.month == month &&
    d.weekday == DateTime.sunday &&
    d.day + 7 > DateTime(d.year, month + 1, 0).day;

bool _fixed(DateTime d, int month, int day) => d.month == month && d.day == day;

_MothersRule _secondSundayOfMay = (d) => _nthSunday(d, 5, 2);

bool _motheringSunday(DateTime d) =>
    _sameDay(d, easter(d.year).subtract(const Duration(days: 21)));

/// França: último domingo de maio; se for a Pentecostes, passa ao 1º de junho.
bool _frenchMothersDay(DateTime d) {
  if (d.weekday != DateTime.sunday) return false;
  final lastMay = DateTime(d.year, 5, 31);
  final last = lastMay.subtract(Duration(days: lastMay.weekday % 7));
  final target = _sameDay(last, pentecost(d.year))
      ? last.add(const Duration(days: 7))
      : last;
  return _sameDay(d, target);
}

final Map<String, _MothersRule> _mothersDay = {
  'BR': _secondSundayOfMay,
  'US': _secondSundayOfMay,
  'PR': _secondSundayOfMay,
  'CO': _secondSundayOfMay,
  'PE': _secondSundayOfMay,
  'VE': _secondSundayOfMay,
  'EC': _secondSundayOfMay,
  'CL': _secondSundayOfMay,
  'HN': _secondSundayOfMay,
  'UY': _secondSundayOfMay,
  // Países de língua inglesa: 2º domingo de maio.
  'CA': _secondSundayOfMay,
  'AU': _secondSundayOfMay,
  'NZ': _secondSundayOfMay,
  'PH': _secondSundayOfMay,
  'IN': _secondSundayOfMay,
  'ZA': _secondSundayOfMay,
  'GH': _secondSundayOfMay,
  'UG': _secondSundayOfMay,
  'TZ': _secondSundayOfMay,
  'KE': _secondSundayOfMay,
  'ZM': _secondSundayOfMay,
  // Mothering Sunday: 4º domingo da Quaresma, 21 dias antes da Páscoa.
  'GB': _motheringSunday,
  'IE': _motheringSunday,
  'NG': _motheringSunday,
  // MW (15/10 "ou o dia útil seguinte") fica de fora: regra ambígua.
  // Países de língua portuguesa: 1º domingo de maio.
  'PT': (d) => _nthSunday(d, 5, 1),
  'AO': (d) => _nthSunday(d, 5, 1),
  'MZ': (d) => _nthSunday(d, 5, 1),
  'CV': (d) => _nthSunday(d, 5, 1),
  'ST': (d) => _nthSunday(d, 5, 1),
  // GW (sem fonte) e TL (só a Wikipedia, 3/11) ficam de fora.
  'ES': (d) => _nthSunday(d, 5, 1),
  // Países de língua francesa (fonte: Wikipedia, Mother's Day).
  'FR': _frenchMothersDay,
  'BE': _secondSundayOfMay,
  'CH': _secondSundayOfMay,
  'LU': (d) => _nthSunday(d, 6, 2),
  'HT': (d) => _lastSunday(d, 5),
  'CD': _secondSundayOfMay,
  'CI': _secondSundayOfMay,
  'GA': _secondSundayOfMay,
  'CG': _secondSundayOfMay,
  'CM': (d) => _lastSunday(d, 5),
  'MG': (d) => _lastSunday(d, 5),
  'SN': (d) => _lastSunday(d, 5),
  'BI': (d) => _fixed(d, 3, 8),
  'BF': (d) => _fixed(d, 3, 8),
  'BJ': (d) => _fixed(d, 5, 14),
  // RW e TG: sem fonte, ficam de fora.
  // Itália (fonte: Wikipedia, Mother's Day). SM (fontes divergem: 15/3 ou maio) e VA (sem fonte) ficam de fora.
  'IT': _secondSundayOfMay,
  // Polônia: 26/5, Dzień Matki (fonte: Wikipedia, Mother's Day, tabela "Dates around the world").
  'PL': (d) => _fixed(d, 5, 26),
  // Países de língua alemã (fonte: Wikipedia, Mother's Day): 2º domingo de maio.
  // CH e LU já estão acima (LU: 2º domingo de junho).
  'DE': _secondSundayOfMay,
  'AT': _secondSundayOfMay,
  'LI': _secondSundayOfMay,
  'AR': (d) => _nthSunday(d, 10, 3),
  'MX': (d) => _fixed(d, 5, 10),
  'GT': (d) => _fixed(d, 5, 10),
  'SV': (d) => _fixed(d, 5, 10),
  'PY': (d) => _fixed(d, 5, 15),
  'BO': (d) => _fixed(d, 5, 27),
  'NI': (d) => _fixed(d, 5, 30),
  'DO': (d) => _lastSunday(d, 5),
  'CR': (d) => _fixed(d, 8, 15),
  // Panamá (8/12) coincide com a Imaculada, que já tem o seu convite.
};

/// Se [day] é o Dia das Mães em [country] (código do calendário).
bool isMothersDay(String country, DateTime day) {
  final rule = _mothersDay[country];
  if (rule != null) return rule(day);
  // Plano 13: os países dos 8 idiomas novos têm a regra no arquivo do idioma
  // (`mothersDay` em idiomas/idioma_<código>.dart).
  for (final novo in kIdiomasNovos.values) {
    final r = novo.mothersDay[country];
    if (r != null) return r.matches(day);
  }
  return false;
}

/// Contexto de um dia: a data e, se já se sabe, o dia do 1º uso do app.
typedef _Ctx = ({
  DateTime day,
  DateTime? firstSeen,
  String country,
  String? language,
});

/// Regra de um dia especial: quando vale e o título do convite.
typedef _Rule = ({
  bool Function(_Ctx c) matches,
  String Function(AppLocalizations l) message,
});

/// Dias específicos, em ordem: vale a primeira que combinar. Para um dia
/// novo, basta somar uma regra aqui.
final List<_Rule> _specificRules = [
  (
    matches: (c) => c.day.month == 12 && (c.day.day == 24 || c.day.day == 25),
    message: (l) => l.offeringInviteChristmas,
  ),
  (
    // Padroeira do Brasil: só no calendário do Brasil.
    matches: (c) =>
        c.country == kBrazilCalendar &&
        c.language != 'pl' &&
        c.language != 'de' &&
        !kIdiomasNovos.containsKey(c.language) &&
        c.day.month == 10 &&
        c.day.day == 12,
    message: (l) => l.offeringInviteAparecida,
  ),
  (
    // Padroeira da Polônia (Częstochowa): só no calendário da Polônia e com
    // o app em polonês. A chave do convite da padroeira nomeia uma santa
    // diferente em cada idioma (em pl é Częstochowa).
    matches: (c) =>
        c.country == 'PL' &&
        c.language == 'pl' &&
        c.day.month == 8 &&
        c.day.day == 26,
    message: (l) => l.offeringInviteAparecida,
  ),
  (
    // Padroeira de língua alemã (Altötting): não há festa própria do santuário.
    // O dia é 15/8, Mariä Himmelfahrt, a grande peregrinação a Altötting (a
    // novena vai de 6 a 14/8). Só com o app em alemão, em qualquer calendário.
    matches: (c) => c.language == 'de' && c.day.month == 8 && c.day.day == 15,
    message: (l) => l.offeringInviteAparecida,
  ),
  (
    // Plano 13: padroeira de cada idioma novo (`patroness` em
    // idiomas/idioma_<código>.dart). A chave do convite nomeia a padroeira do
    // idioma, como no polonês e no alemão.
    matches: (c) {
      final p = kIdiomasNovos[c.language]?.patroness;
      return p != null &&
          c.day.month == p.month &&
          c.day.day == p.day &&
          (p.countries == null || p.countries!.contains(c.country));
    },
    message: (l) => l.offeringInviteAparecida,
  ),
  (
    matches: (c) => c.day.month == 1 && c.day.day == 1,
    message: (l) => l.offeringInviteNewYear,
  ),
  (
    matches: (c) => c.day.month == 10 && c.day.day == 7,
    message: (l) => l.offeringInviteRosaryDay,
  ),
  (
    matches: (c) => c.day.month == 5 && c.day.day == 13,
    message: (l) => l.offeringInviteFatima,
  ),
  (
    // Cada país tem o seu dia (tabela em `_mothersDay`); sem país na tabela,
    // sem convite.
    matches: (c) => isMothersDay(c.country, c.day),
    message: (l) => l.offeringInviteMothersDay,
  ),
  (
    matches: (c) => c.day.month == 12 && c.day.day == 8,
    message: (l) => l.offeringInviteImmaculate,
  ),
  (
    matches: (c) => _sameDay(c.day, pentecost(c.day.year)),
    message: (l) => l.offeringInvitePentecost,
  ),
  (
    // Só o 1º aniversário do 1º uso ("faz um ano").
    matches: (c) {
      final f = c.firstSeen;
      return f != null &&
          c.day.year == f.year + 1 &&
          c.day.month == f.month &&
          c.day.day == f.day;
    },
    message: (l) => l.offeringInviteAnniversary,
  ),
];

/// Períodos: valem só quando não há dia específico nem fim de novena.
final List<_Rule> _periodRules = [
  (matches: (c) => _isHolyWeek(c.day), message: (l) => l.offeringInviteEaster),
  (
    matches: (c) => c.day.month == 10,
    message: (l) => l.offeringInviteRosaryMonth,
  ),
  (matches: (c) => c.day.month == 5, message: (l) => l.offeringInviteMaryMonth),
];

bool _any(List<_Rule> rules, _Ctx c) => rules.any((r) => r.matches(c));

/// Dias em que o convite da oferta ganha uma mensagem própria. [firstSeen]
/// é o dia do 1º uso, para o aniversário.
bool isSpecialOfferDay(
  DateTime day, {
  DateTime? firstSeen,
  String country = kBrazilCalendar,
  String? language,
}) {
  final c = (
    day: day,
    firstSeen: firstSeen,
    country: country,
    language: language,
  );
  return _any(_specificRules, c) || _any(_periodRules, c);
}

/// Título do convite do dia especial, ou null nos outros dias. [country] é
/// o calendário em uso (padrão: Brasil). Prioridade:
/// dia específico, depois [novenaEnd] (fim de novena), depois período.
String? specialOfferMessage(
  DateTime day,
  AppLocalizations l, {
  DateTime? firstSeen,
  String? novenaEnd,
  String country = kBrazilCalendar,
}) {
  final c = (
    day: day,
    firstSeen: firstSeen,
    country: country,
    language: l.localeName,
  );
  for (final r in _specificRules) {
    if (r.matches(c)) return r.message(l);
  }
  if (novenaEnd != null) return novenaEnd;
  for (final r in _periodRules) {
    if (r.matches(c)) return r.message(l);
  }
  return null;
}
