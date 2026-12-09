import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/app.dart';
import 'package:rosario_vivo/core/assets.dart';
import 'package:rosario_vivo/core/clock.dart';
import 'package:rosario_vivo/core/prefs.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fixed_clock.dart';

/// Hoje nos testes: quarta, 9/12/2026, 10h.
final kTestNow = DateTime(2026, 12, 9, 10);

/// Overrides padrão. [prefs] são os valores iniciais gravados no aparelho.
Future<List<Override>> testOverrides({
  Map<String, Object> prefs = const {},
  Clock? clock,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sp = await SharedPreferences.getInstance();
  return [
    sharedPreferencesProvider.overrideWithValue(sp),
    clockProvider.overrideWithValue(clock ?? FixedClock(kTestNow)),
    // Lê os arquivos reais do projeto de forma síncrona.
    assetTextLoaderProvider.overrideWithValue(
      (key) => Future.sync(() => File(key).readAsStringSync()),
    ),
  ];
}

/// Monta o app inteiro.
Future<void> pumpApp(
  WidgetTester t, {
  Map<String, Object> prefs = const {},
  Clock? clock,
  List<Override> extra = const [],
}) async {
  final overrides = await testOverrides(prefs: prefs, clock: clock);
  addTearDown(() => t.pumpWidget(const SizedBox()));
  await t.pumpWidget(
    ProviderScope(
      overrides: [...overrides, ...extra],
      child: const RosarioVivoApp(),
    ),
  );
  await t.pumpAndSettle();
}
