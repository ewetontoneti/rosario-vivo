import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/app.dart';
import 'package:rosario_vivo/core/assets.dart';
import 'package:rosario_vivo/core/brightness_port.dart';
import 'package:rosario_vivo/core/clock.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/core/prefs.dart';
import 'package:rosario_vivo/core/review_port.dart';
import 'package:rosario_vivo/core/share_port.dart';
import 'package:rosario_vivo/core/screen_awake.dart';
import 'package:rosario_vivo/features/home_widget/widget_sync.dart';
import 'package:rosario_vivo/features/reminders/notifier_port.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rosario_vivo/features/offering/offering_providers.dart';

import 'fake_billing.dart';
import 'fake_brightness.dart';
import 'fake_home_widget.dart';
import 'fake_notifier.dart';
import 'fake_screen_awake.dart';
import 'fake_share_review.dart';
import 'fixed_clock.dart';

/// Hoje nos testes: quarta, 9/12/2026, 10h.
final kTestNow = DateTime(2026, 12, 9, 10);

/// Overrides padrão. [prefs] são os valores iniciais gravados no aparelho.
Future<List<Override>> testOverrides({
  Map<String, Object> prefs = const {},
  Clock? clock,
  FakeScreenAwake? awake,
  FakeBrightness? brightness,
  FakeNotifier? notifier,
  FakeBilling? billing,
  FakeHomeWidget? homeWidget,
  FakeSharePort? share,
  FakeReviewPort? review,
  Future<String> Function(String key)? assetLoader,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sp = await SharedPreferences.getInstance();
  return [
    sharedPreferencesProvider.overrideWithValue(sp),
    // O celular dos testes fala português do Brasil.
    deviceLocaleProvider.overrideWithValue(const Locale('pt', 'BR')),
    clockProvider.overrideWithValue(clock ?? FixedClock(kTestNow)),
    screenAwakeProvider.overrideWithValue(awake ?? FakeScreenAwake()),
    brightnessProvider.overrideWithValue(brightness ?? FakeBrightness()),
    notifierProvider.overrideWithValue(notifier ?? FakeNotifier()),
    billingProvider.overrideWithValue(billing ?? FakeBilling()),
    homeWidgetPortProvider.overrideWithValue(homeWidget ?? FakeHomeWidget()),
    sharePortProvider.overrideWithValue(share ?? FakeSharePort()),
    reviewPortProvider.overrideWithValue(review ?? FakeReviewPort()),
    // Lê os arquivos reais do projeto de forma síncrona.
    assetTextLoaderProvider.overrideWithValue(
      assetLoader ?? (key) => Future.sync(() => File(key).readAsStringSync()),
    ),
  ];
}

/// Monta o app inteiro.
Future<void> pumpApp(
  WidgetTester t, {
  Map<String, Object> prefs = const {},
  Clock? clock,
  FakeScreenAwake? awake,
  FakeBrightness? brightness,
  FakeNotifier? notifier,
  FakeBilling? billing,
  FakeHomeWidget? homeWidget,
  FakeSharePort? share,
  FakeReviewPort? review,
  Future<String> Function(String key)? assetLoader,
  List<Override> extra = const [],
}) async {
  final overrides = await testOverrides(
    prefs: prefs,
    clock: clock,
    awake: awake,
    brightness: brightness,
    notifier: notifier,
    billing: billing,
    homeWidget: homeWidget,
    share: share,
    review: review,
    assetLoader: assetLoader,
  );
  addTearDown(() => t.pumpWidget(const SizedBox()));
  await t.pumpWidget(
    ProviderScope(
      overrides: [...overrides, ...extra],
      child: const RosarioVivoApp(),
    ),
  );
  await t.pumpAndSettle();
}
