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

/// Contexto de um dia: a data e, se já se sabe, o dia do 1º uso do app.
typedef _Ctx = ({DateTime day, DateTime? firstSeen});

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
    matches: (c) => c.day.month == 10 && c.day.day == 12,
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
    // 2º domingo de maio.
    matches: (c) =>
        c.day.month == 5 &&
        c.day.weekday == DateTime.sunday &&
        c.day.day >= 8 &&
        c.day.day <= 14,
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
bool isSpecialOfferDay(DateTime day, {DateTime? firstSeen}) {
  final c = (day: day, firstSeen: firstSeen);
  return _any(_specificRules, c) || _any(_periodRules, c);
}

/// Título do convite do dia especial, ou null nos outros dias. Prioridade:
/// dia específico, depois [novenaEnd] (fim de novena), depois período.
String? specialOfferMessage(
  DateTime day,
  AppLocalizations l, {
  DateTime? firstSeen,
  String? novenaEnd,
}) {
  final c = (day: day, firstSeen: firstSeen);
  for (final r in _specificRules) {
    if (r.matches(c)) return r.message(l);
  }
  if (novenaEnd != null) return novenaEnd;
  for (final r in _periodRules) {
    if (r.matches(c)) return r.message(l);
  }
  return null;
}
