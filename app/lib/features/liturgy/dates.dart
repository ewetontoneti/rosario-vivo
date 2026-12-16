/// Datas móveis, tempos, semanas e ciclos do ano litúrgico, como no Brasil.
/// Tudo em datas só de dia (UTC), sem fuso nem horário de verão.
/// Regras reescritas a partir do romcal (licença MIT).
library;

import 'calendar_rules.dart';

enum Season { advent, christmas, ordinary, lent, triduum, easter }

DateTime _d(int y, int m, int d) => DateTime.utc(y, m, d);
DateTime _plus(DateTime d, int days) => _d(d.year, d.month, d.day + days);
int _days(DateTime a, DateTime b) => b.difference(a).inDays;

/// Domingo = 1 ... sábado = 7.
int _weekday(DateTime d) => d.weekday % 7 + 1;

/// Páscoa pelo algoritmo de Meeus/Jones/Butcher (calendário gregoriano).
DateTime easter(int year) {
  final a = year % 19, b = year ~/ 100, c = year % 100;
  final d = b ~/ 4, e = b % 4, f = (b + 8) ~/ 25, g = (b - f + 1) ~/ 3;
  final h = (19 * a + b - d - g + 15) % 30;
  final i = c ~/ 4, k = c % 4;
  final l = (32 + 2 * e + 2 * i - h - k) % 7;
  final m = (a + 11 * h + 22 * l) ~/ 451;
  final month = (h + l - 7 * m + 114) ~/ 31;
  final day = (h + l - 7 * m + 114) % 31 + 1;
  return _d(year, month, day);
}

DateTime ashWednesday(int year) => _plus(easter(year), -46);
DateTime pentecost(int year) => _plus(easter(year), 49);

/// Ascensão: quinta-feira (40 dias depois da Páscoa) ou, onde foi levada ao
/// domingo, o 7º domingo da Páscoa.
DateTime ascension(int year, bool onSunday) =>
    _plus(easter(year), onSunday ? 42 : 39);

DateTime ascensionBr(int year) => ascension(year, true);

/// Epifania: 6/1 ou o domingo entre 2 e 8 de janeiro.
DateTime epiphany(int year, EpiphanyRule rule) {
  if (rule == EpiphanyRule.jan6) return _d(year, 1, 6);
  final jan2 = _d(year, 1, 2);
  return _plus(jan2, (8 - _weekday(jan2)) % 7);
}

/// Batismo do Senhor: domingo depois da Epifania; se a Epifania cai em 7 ou
/// 8/1, na segunda-feira seguinte.
DateTime baptism(int year, EpiphanyRule rule) {
  final ep = epiphany(year, rule);
  if (rule == EpiphanyRule.jan6) {
    // Domingo depois de 6/1.
    return _plus(ep, 8 - _weekday(ep));
  }
  return ep.day >= 7 ? _plus(ep, 1) : _plus(ep, 7);
}

/// Epifania no Brasil: domingo entre 2 e 8 de janeiro.
DateTime epiphanyBr(int year) => epiphany(year, EpiphanyRule.sundayJan2to8);

DateTime baptismBr(int year) => baptism(year, EpiphanyRule.sundayJan2to8);

/// 1º domingo do Advento: 4º domingo antes do Natal.
DateTime firstAdvent(int year) {
  final christmas = _d(year, 12, 25);
  final lastSunday = _plus(
    christmas,
    -((_weekday(christmas) - 1) == 0 ? 7 : _weekday(christmas) - 1),
  );
  return _plus(lastSunday, -21);
}

class LiturgicalTime {
  const LiturgicalTime({
    required this.season,
    required this.week,
    required this.weekday,
    required this.sundayCycle,
    required this.weekdayYear,
  });

  final Season season;
  final int week;

  /// Domingo = 1 ... sábado = 7.
  final int weekday;

  /// 'a', 'b' ou 'c'.
  final String sundayCycle;

  /// 1 (anos ímpares) ou 2 (anos pares).
  final int weekdayYear;
}

/// Semana contada a partir do domingo [start] (semana 1).
int _weekFrom(DateTime start, DateTime date) => _days(start, date) ~/ 7 + 1;

LiturgicalTime timeOf(DateTime date, {CalendarRules rules = brazilRules}) {
  final day = _d(date.year, date.month, date.day);
  final y = day.year;
  final adventThis = firstAdvent(y);
  // Ano civil em que termina o ano litúrgico.
  final endYear = day.isBefore(adventThis) ? y : y + 1;
  final cycle = const ['c', 'a', 'b'][endYear % 3];
  final weekdayYear = endYear.isOdd ? 1 : 2;
  final wd = _weekday(day);

  LiturgicalTime t(Season s, int week) => LiturgicalTime(
    season: s,
    week: week,
    weekday: wd,
    sundayCycle: cycle,
    weekdayYear: weekdayYear,
  );

  if (!day.isBefore(adventThis)) {
    if (day.isBefore(_d(y, 12, 25))) {
      return t(Season.advent, _weekFrom(adventThis, day));
    }
    return t(Season.christmas, 1);
  }
  final baptismDay = baptism(y, rules.epiphany);
  if (!day.isAfter(baptismDay)) return t(Season.christmas, 1);

  final ash = ashWednesday(y);
  final e = easter(y);
  if (day.isBefore(ash)) {
    // Semana 1 começa no dia seguinte ao Batismo; o domingo depois dele é o 2º.
    final firstSunday = _plus(baptismDay, 8 - _weekday(baptismDay));
    final week = day.isBefore(firstSunday)
        ? 1
        : _weekFrom(firstSunday, day) + 1;
    return t(Season.ordinary, week);
  }
  final holyThursday = _plus(e, -3);
  if (day.isBefore(holyThursday)) {
    // Cinzas a sábado = semana 0; 1º domingo da Quaresma abre a semana 1.
    final lent1 = _plus(ash, 4);
    final week = day.isBefore(lent1) ? 0 : _weekFrom(lent1, day);
    return t(Season.lent, week);
  }
  if (day.isBefore(e)) return t(Season.triduum, 1);
  final pent = pentecost(y);
  if (!day.isAfter(pent)) return t(Season.easter, _weekFrom(e, day));

  // Tempo Comum depois de Pentecostes: contado para trás a partir de
  // Cristo Rei (34ª semana).
  final christKing = _plus(adventThis, -7);
  final sundayOfWeek = _plus(day, -(wd - 1));
  final week = 34 - _days(sundayOfWeek, christKing) ~/ 7;
  return t(Season.ordinary, week);
}
