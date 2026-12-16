import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';

import 'package:rosario_vivo/features/novenas/novena_progress.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fixed_clock.dart';

Map<String, dynamic> read(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

Finder listScroll() => find
    .descendant(of: find.byType(ListView), matching: find.byType(Scrollable))
    .first;

String two(int n) => n.toString().padLeft(2, '0');

String _fold(String s) {
  const from = 'áéíóúüñ';
  const to = 'aeiouun';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().split('')) {
    final i = from.indexOf(ch);
    b.write(i < 0 ? ch : to[i]);
  }
  return b.toString();
}

/// Palavras que identificam o santo no nome (sem artigos e títulos).
Set<String> _words(String s) {
  final stop = {
    'san',
    'santa',
    'santo',
    'santos',
    'beato',
    'beata',
    'beatos',
    'de',
    'del',
    'la',
    'las',
    'los',
    'y',
    'e',
    'virgen',
    'obispo',
    'presbítero',
    'mártir',
    'mártires',
    'religioso',
    'religiosa',
    'nuestra',
    'señora',
    'papa',
    'doctor',
    'doctora',
    'iglesia',
    'el',
    'compañeros',
    'abad',
    'apóstol',
    'diácono',
    'rey',
    'emperador',
    'monje',
    'bienaventurada',
  }.map(_fold).toSet();
  return {
    for (final w in _fold(s).split(RegExp(r'[^a-z]+')))
      if (w.length > 2 && !stop.contains(w)) w,
  };
}

void main() {
  final santos = read('assets/conteudo/es/santos.json');

  test(
    'es/santos.json tem as 366 chaves MMDD do português, todas com texto',
    () {
      final pt = read('assets/conteudo/santos.json');
      final mmdd = santos.keys.where((k) => !k.contains('.')).toSet();
      expect(mmdd, pt.keys.toSet());
      expect(mmdd.length, 366);
      for (final e in santos.entries) {
        expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
        expect((e.value['texto'] as String).trim().length, greaterThan(80));
      }
    },
  );

  test('todo santo próprio de todos os países tem texto', () {
    var n = 0;
    for (final f in Directory('assets/conteudo/calendarios').listSync()) {
      if (f is! File ||
          !f.path.endsWith('.json') ||
          !RegExp(r'^[A-Z]{2}\.json$').hasMatch(f.uri.pathSegments.last)) {
        continue;
      }
      final j = read(f.path);
      final code = j['codigo'] as String;
      // Os países só de língua inglesa são testados com os santos em inglês
      // (Tarefa 3 do plano do inglês).
      if (!kSpanishCountries.contains(code)) continue;
      for (final e in (j['propio'] as List? ?? const [])) {
        n++;
        final id = e['id'] as String;
        final mmdd = '${two(e['mes'] as int)}${two(e['dia'] as int)}';
        final own = santos['$code.$id'];
        if (own != null) {
          expect((own['texto'] as String).length, greaterThan(80));
          continue;
        }
        // Sem texto próprio: o MMDD tem de ser do mesmo santo.
        final nome = santos[mmdd]!['nome'] as String;
        expect(
          _words(e['nombre'] as String).intersection(_words(nome)),
          isNotEmpty,
          reason: '$code.$id ($mmdd): "$nome" não é o mesmo santo',
        );
      }
    }
    expect(n, greaterThan(150));
  });

  test('es/novenas.json: mesmos ids do pt mais guadalupe, 9 dias cada', () {
    final pt = read('assets/conteudo/novenas.json')['novenas'] as List;
    final es = read('assets/conteudo/es/novenas.json')['novenas'] as List;
    expect(
      [for (final n in es) n['id']],
      [for (final n in pt) n['id'], 'guadalupe'],
    );
    for (final n in es) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
  });

  test('novena de Guadalupe: 9 dias, de 3 a 11/12, festa 12/12', () async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'pref.language': 'es', 'pref.calendarCountry': 'MX'},
      ),
    );
    addTearDown(c.dispose);
    final novenas = await c.read(novenasProvider.future);
    final g = novenas.singleWhere((n) => n.id == 'guadalupe');
    expect(g.days.length, 9);
    expect(g.feast.feastIn(2026), DateTime.utc(2026, 12, 12));
    expect(g.feast.startIn(2026), DateTime.utc(2026, 12, 3));
    expect(g.title, contains('Guadalupe'));
    // Visível (dias 1 a 9) de 3 a 11/12; em 12/12 já é a festa e some.
    expect(calendarDay(DateTime.utc(2026, 12, 2), g.feast.startIn), isNull);
    expect(calendarDay(DateTime.utc(2026, 12, 3), g.feast.startIn), 1);
    expect(calendarDay(DateTime.utc(2026, 12, 11), g.feast.startIn), 9);
    expect(calendarDay(DateTime.utc(2026, 12, 12), g.feast.startIn), isNull);
  });

  test('novena do Brasil (Aparecida) não é oferecida fora do Brasil', () async {
    Future<List<String>> ids(Map<String, Object> prefs) async {
      final c = ProviderContainer(overrides: await testOverrides(prefs: prefs));
      addTearDown(c.dispose);
      return [for (final n in await c.read(novenasProvider.future)) n.id];
    }

    final mx = await ids({'pref.language': 'es', 'pref.calendarCountry': 'MX'});
    expect(mx, contains('guadalupe'));
    expect(mx, isNot(contains('nossa_senhora_aparecida')));
    final br = await ids({'pref.language': 'es', 'pref.calendarCountry': 'BR'});
    expect(br, contains('nossa_senhora_aparecida'));
    final pt = await ids({});
    expect(pt, contains('nossa_senhora_aparecida'));
    expect(pt, isNot(contains('guadalupe')));
    expect(pt.length, 15);
  });

  testWidgets('MX, 12/12: o cartão do santo mostra Guadalupe', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2026, 12, 12, 9)),
      prefs: {'pref.language': 'es', 'pref.calendarCountry': 'MX'},
    );
    expect(find.text('Nuestra Señora de Guadalupe'), findsWidgets);
    final txt = find.textContaining('Tepeyac');
    await t.scrollUntilVisible(txt, 300, scrollable: listScroll());
    expect(txt, findsOneWidget);
  });

  testWidgets('MX, 5/2: o cartão usa o texto próprio de Felipe de Jesús', (
    t,
  ) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 2, 5, 9)),
      prefs: {'pref.language': 'es', 'pref.calendarCountry': 'MX'},
    );
    final txt = find.textContaining('Nagasaki');
    await t.scrollUntilVisible(txt, 300, scrollable: listScroll());
    expect(txt, findsOneWidget);
    expect(find.textContaining('Águeda'), findsNothing);
  });

  testWidgets('ROMANO, 5/2: o cartão usa o texto geral (MMDD)', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 2, 5, 9)),
      prefs: {'pref.language': 'es', 'pref.calendarCountry': 'ROMANO'},
    );
    final txt = find.textContaining('Catania');
    await t.scrollUntilVisible(txt, 300, scrollable: listScroll());
    expect(txt, findsOneWidget);
  });
}
