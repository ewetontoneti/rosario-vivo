import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';

String read(String name) => File('assets/conteudo/$name').readAsStringSync();
int words(String s) =>
    s.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
final protestant = RegExp(r'\d+:\d+');

void main() {
  final book = parsePrayerBook(read('oracoes.json'));
  final novenas = parseNovenas(read('novenas.json'));

  test('every_terco_prayer_matches', () {
    final terco = jsonDecode(read('terco.json'))['oracoes'] as List;
    var shared = 0;
    for (final o in terco) {
      final p = book.byId[o['id']];
      if (p == null) continue;
      shared++;
      expect(p.text, o['texto'], reason: o['id'] as String);
    }
    expect(shared, greaterThanOrEqualTo(7));
  });

  test('prayer_book_shape', () {
    expect(book.prayers.length, inInclusiveRange(55, 65));
    expect(book.byId.length, book.prayers.length, reason: 'ids repetidos');
    final cats = {for (final c in book.categories) c.id};
    for (final p in book.prayers) {
      expect(cats, contains(p.category), reason: p.id);
      expect(p.text.trim(), isNotEmpty, reason: p.id);
      expect(protestant.hasMatch(p.text), isFalse, reason: p.id);
    }
    for (final c in book.categories) {
      expect(book.inCategory(c.id), isNotEmpty, reason: c.id);
    }
    for (final id in ['angelus', 'regina_caeli', 'sao_jose', 'sao_miguel']) {
      expect(book.byId, contains(id));
    }
  });

  test('novenas_shape', () {
    expect(novenas.length, 15);
    for (final n in novenas) {
      expect(n.days.length, 9, reason: n.id);
      expect(n.opening.trim(), isNotEmpty);
      expect(n.closingPrayer.trim(), isNotEmpty);
      for (final c in n.closing) {
        expect(book.byId, contains(c), reason: '${n.id}: $c');
      }
      for (final d in n.days) {
        expect(protestant.hasMatch(d.text), isFalse, reason: n.id);
      }
    }
  });

  test('novena_dates', () {
    final n = {for (final x in novenas) x.id: x};
    expect(
      n['nossa_senhora_aparecida']!.feast.startIn(2027),
      DateTime.utc(2027, 10, 3),
    );
    expect(n['natal']!.feast.startIn(2027), DateTime.utc(2027, 12, 16));
    expect(n['espirito_santo']!.feast.startIn(2027), DateTime.utc(2027, 5, 7));
    expect(
      n['sagrado_coracao']!.feast.startIn(2027),
      DateTime.utc(2027, 5, 26),
    );
  });

  test('saints_cover_every_day_including_feb_29', () {
    final saints = parseSaints(read('santos.json'));
    // 2028 é bissexto: percorre os 366 dias, inclusive 29/02.
    var day = DateTime.utc(2028, 1, 1);
    var count = 0;
    while (day.year == 2028) {
      final s = saints.forDate(day);
      expect(s, isNotNull, reason: 'sem santo em ${day.month}/${day.day}');
      expect(s!.name.trim(), isNotEmpty);
      expect(s.text.trim(), isNotEmpty);
      count++;
      day = day.add(const Duration(days: 1));
    }
    expect(count, 366);
  });

  test('saints_cover_santoral', () {
    final raw = jsonDecode(read('santos.json')) as Map<String, dynamic>;
    final santoral = jsonDecode(read('santoral.json')) as List;
    for (final e in santoral) {
      if (e['mes'] == null) continue;
      final k =
          '${e['mes'].toString().padLeft(2, '0')}'
          '${e['dia'].toString().padLeft(2, '0')}';
      expect(raw, contains(k), reason: e['nome'] as String);
    }
    for (final MapEntry(:key, :value) in raw.entries) {
      final m = int.parse(key.substring(0, 2)), d = int.parse(key.substring(2));
      final date = DateTime.utc(2028, m, d); // 2028 é bissexto
      expect(date.month == m && date.day == d, isTrue, reason: key);
      expect(
        words(value['texto'] as String),
        inInclusiveRange(40, 160),
        reason: key,
      );
      expect(
        protestant.hasMatch(value['texto'] as String),
        isFalse,
        reason: key,
      );
    }
  });
}
