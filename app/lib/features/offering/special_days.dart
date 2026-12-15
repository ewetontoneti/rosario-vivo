import '../../l10n/app_localizations.dart';
import '../liturgy/dates.dart';

/// Domingo de Ramos até o Domingo de Páscoa (inclusive).
bool _isHolyWeek(DateTime day) {
  final e = easter(day.year);
  final d = DateTime.utc(day.year, day.month, day.day);
  return !d.isBefore(e.subtract(const Duration(days: 7))) && !d.isAfter(e);
}

/// Regra de um dia especial: quando vale e o título do convite.
typedef _Rule = ({
  bool Function(DateTime day) matches,
  String Function(AppLocalizations l) message,
});

/// Em ordem: vale a primeira que combinar. Para um dia novo, basta somar
/// uma regra aqui.
final List<_Rule> _rules = [
  (
    matches: (d) => d.month == 12 && (d.day == 24 || d.day == 25),
    message: (l) => l.offeringInviteChristmas,
  ),
  (matches: _isHolyWeek, message: (l) => l.offeringInviteEaster),
  (
    matches: (d) => d.month == 10 && d.day == 12,
    message: (l) => l.offeringInviteAparecida,
  ),
  (
    matches: (d) => d.month == 1 && d.day == 1,
    message: (l) => l.offeringInviteNewYear,
  ),
];

/// Dias em que o convite da oferta ganha uma mensagem própria.
bool isSpecialOfferDay(DateTime day) => _rules.any((r) => r.matches(day));

/// Título do convite do dia especial, ou null nos outros dias.
String? specialOfferMessage(DateTime day, AppLocalizations l) {
  for (final r in _rules) {
    if (r.matches(day)) return r.message(l);
  }
  return null;
}
