import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/dates.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

void main() {
  test('easter_known', () {
    expect(easter(2026), d(2026, 4, 5));
    expect(easter(2027), d(2027, 3, 28));
    expect(easter(2028), d(2028, 4, 16));
    expect(easter(2029), d(2029, 4, 1));
    expect(easter(2030), d(2030, 4, 21));
  });

  test('easter_extremes', () {
    expect(easter(2285), d(2285, 3, 22));
    expect(easter(2038), d(2038, 4, 25));
  });

  test('brazil_moveable_2027', () {
    expect(epiphanyBr(2027), d(2027, 1, 3));
    expect(ascensionBr(2027), d(2027, 5, 9));
    expect(ashWednesday(2027), d(2027, 2, 10));
    expect(pentecost(2027), d(2027, 5, 16));
    expect(firstAdvent(2027), d(2027, 11, 28));
  });

  test('baptism_monday_after_late_epiphany', () {
    expect(epiphanyBr(2029), d(2029, 1, 7));
    expect(baptismBr(2029), d(2029, 1, 8));
    final t = timeOf(d(2029, 1, 9));
    expect(t.season, Season.ordinary);
    expect(t.week, 1);
    expect(t.weekday, 3);
    expect(timeOf(d(2029, 1, 8)).season, Season.christmas);
  });

  test('cycles', () {
    final a = timeOf(d(2026, 12, 9));
    expect(a.sundayCycle, 'b');
    expect(a.weekdayYear, 1);
    final b = timeOf(d(2026, 6, 10));
    expect(b.sundayCycle, 'a');
    expect(b.weekdayYear, 2);
  });

  test('ordinary_week_after_pentecost', () {
    final t = timeOf(d(2027, 5, 17));
    expect(t.season, Season.ordinary);
    expect(t.week, 7);
    final k = timeOf(d(2027, 11, 21));
    expect(k.week, 34);
    expect(k.weekday, 1);
    expect(timeOf(d(2027, 11, 27)).week, 34);
  });

  test('ordinary_before_lent', () {
    // Batismo 2027 = 10/1; 2ª-feira 11/1 = 1ª semana; domingo 17/1 = 2º.
    expect(timeOf(d(2027, 1, 11)).week, 1);
    expect(timeOf(d(2027, 1, 17)).week, 2);
    expect(timeOf(d(2027, 2, 9)).season, Season.ordinary);
  });

  test('lent_and_triduum', () {
    final cinzas = timeOf(d(2027, 2, 10));
    expect(cinzas.season, Season.lent);
    expect(cinzas.week, 0);
    expect(cinzas.weekday, 4);
    final ramos = timeOf(d(2027, 3, 21));
    expect(ramos.season, Season.lent);
    expect(ramos.week, 6);
    expect(ramos.weekday, 1);
    expect(timeOf(d(2027, 3, 24)).season, Season.lent);
    expect(timeOf(d(2027, 3, 25)).season, Season.triduum);
    expect(timeOf(d(2027, 3, 26)).season, Season.triduum);
    final pascoa = timeOf(d(2027, 3, 28));
    expect(pascoa.season, Season.easter);
    expect(pascoa.week, 1);
    expect(pascoa.weekday, 1);
    expect(timeOf(d(2027, 5, 16)).season, Season.easter);
    expect(timeOf(d(2027, 5, 16)).week, 8);
  });

  test('advent_and_christmas', () {
    final a = timeOf(d(2026, 12, 9));
    expect(a.season, Season.advent);
    expect(a.week, 2);
    expect(a.weekday, 4);
    expect(timeOf(d(2026, 12, 25)).season, Season.christmas);
    expect(timeOf(d(2027, 1, 3)).season, Season.christmas);
  });
}
