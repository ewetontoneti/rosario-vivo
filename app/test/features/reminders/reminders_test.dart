import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:rosario_vivo/core/clock.dart';
import 'package:rosario_vivo/core/prefs.dart';
import 'package:rosario_vivo/core/assets.dart';
import 'package:rosario_vivo/features/novenas/novena_progress.dart';
import 'package:rosario_vivo/features/reminders/notifier_port.dart';
import 'package:rosario_vivo/features/reminders/reminder_settings.dart';
import 'package:rosario_vivo/features/reminders/reminder_sync.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'dart:io';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_notifier.dart';
import '../../helpers/fixed_clock.dart';

Future<(ProviderContainer, FakeNotifier)> make(
  DateTime now, {
  Map<String, Object> prefs = const {},
  bool granted = true,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sp = await SharedPreferences.getInstance();
  final fake = FakeNotifier(granted: granted);
  final c = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(sp),
      clockProvider.overrideWithValue(FixedClock(now)),
      notifierProvider.overrideWithValue(fake),
      assetTextLoaderProvider.overrideWithValue(
        (key) => Future.sync(() => File(key).readAsStringSync()),
      ),
    ],
  );
  addTearDown(c.dispose);
  return (c, fake);
}

String hm(Scheduled s) => hmAt(s.at);
String hmAt(tz.TZDateTime d) =>
    '${d.month}/${d.day} ${d.hour}:${d.minute.toString().padLeft(2, '0')}';

void main() {
  setUpAll(() {
    tzdata.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('America/Sao_Paulo'));
  });

  test('off_by_default', () async {
    final (c, fake) = await make(DateTime(2027, 6, 5, 9));
    await c.read(reminderSyncProvider).run();
    expect(fake.scheduled, isEmpty);
  });

  test('rosary_daily', () async {
    final (c, fake) = await make(DateTime(2027, 6, 5, 21));
    c.read(reminderSettingsProvider.notifier).setRosary(true);
    await c.read(reminderSyncProvider).run();
    final r = fake.inRange(kRosaryNotifBase);
    expect(r.map(hm), [for (var d = 6; d <= 12; d++) '6/$d 20:00']);
    expect(r.first.route, '/terco');
  });

  test('angelus', () async {
    final (c, fake) = await make(DateTime(2027, 6, 5, 9));
    c.read(reminderSettingsProvider.notifier).setAngelus(true);
    await c.read(reminderSyncProvider).run();
    final a = fake.inRange(kAngelusNotifBase);
    expect(a.length, 7);
    expect(hmAt(a.first.at), '6/5 12:00');
    expect(a.first.route, '/oracoes/oracao/angelus');
    // Tempo Pascal (2027: Páscoa 28/3): Rainha do Céu.
    final (c2, fake2) = await make(DateTime(2027, 4, 10, 9));
    c2.read(reminderSettingsProvider.notifier).setAngelus(true);
    await c2.read(reminderSyncProvider).run();
    expect(
      fake2.inRange(kAngelusNotifBase).first.route,
      '/oracoes/oracao/regina_caeli',
    );
  });

  test('novena_daily', () async {
    final (c, fake) = await make(
      DateTime(2027, 6, 5, 9),
      prefs: {'novena.andamento': 'santo_antonio|6|2027-06-05'},
    );
    c.read(reminderSettingsProvider.notifier).setNovena(true);
    await c.read(reminderSyncProvider).run();
    final n = fake.inRange(kNovenaNotifBase);
    // Rezou hoje o dia 6: faltam 3 dias (6, 7 e 8 de junho).
    expect(n.map(hm), ['6/6 20:00', '6/7 20:00', '6/8 20:00']);
    expect(n.first.route, '/oracoes/novenas/santo_antonio');
    c.read(novenaProgressProvider.notifier).stop();
    await c.read(reminderSyncProvider).run();
    expect(fake.inRange(kNovenaNotifBase), isEmpty);
  });

  test('novena_start', () async {
    final (c, fake) = await make(DateTime(2027, 5, 1, 8));
    c.read(reminderSettingsProvider.notifier).setNovenaStart(true);
    await c.read(reminderSyncProvider).run();
    final s = fake.inRange(kNovenaStartNotifBase);
    // Fátima (13/5) começa 4/5; Espírito Santo (Pentecostes 16/5) começa 7/5.
    expect(s.map(hm), ['5/4 9:00', '5/7 9:00']);
    expect(s.last.route, '/oracoes/novenas/espirito_santo');
  });

  test('year_turn', () async {
    final (c, fake) = await make(DateTime(2027, 12, 28, 8));
    c.read(reminderSettingsProvider.notifier).setRosary(true);
    await c.read(reminderSyncProvider).run();
    expect(fake.inRange(kRosaryNotifBase).map(hm), [
      '12/28 20:00',
      '12/29 20:00',
      '12/30 20:00',
      '12/31 20:00',
      '1/1 20:00',
      '1/2 20:00',
      '1/3 20:00',
    ]);
  });

  test('each_off', () async {
    final (c, fake) = await make(DateTime(2027, 6, 5, 9));
    final s = c.read(reminderSettingsProvider.notifier)
      ..setRosary(true)
      ..setAngelus(true);
    await c.read(reminderSyncProvider).run();
    s.setRosary(false);
    await c.read(reminderSyncProvider).run();
    expect(fake.inRange(kRosaryNotifBase), isEmpty);
    expect(fake.inRange(kAngelusNotifBase).length, 7);
  });

  test('no_permission_no_schedule', () async {
    final (c, fake) = await make(DateTime(2027, 6, 5, 9), granted: false);
    c.read(reminderSettingsProvider.notifier).setRosary(true);
    await c.read(reminderSyncProvider).run();
    expect(fake.scheduled, isEmpty);
  });

  testWidgets('screen_turn_on_asks_permission', (t) async {
    final fake = FakeNotifier(granted: false, grantOnRequest: false);
    await pumpApp(t, notifier: fake);
    await t.tap(find.text('Eu').last);
    await t.pumpAndSettle();
    await t.scrollUntilVisible(
      find.text('Lembretes'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await t.tap(find.text('Lembretes'));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('lembrete-terco')));
    await t.pumpAndSettle();
    expect(fake.requests, 1);
    expect(
      t
          .widget<SwitchListTile>(find.byKey(const ValueKey('lembrete-terco')))
          .value,
      isFalse,
    );
    expect(find.textContaining('permita as notificações'), findsOneWidget);
  });

  Future<void> resume(WidgetTester t) async {
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await t.pumpAndSettle();
  }

  testWidgets('permissao_retirada_depois_mostra_aviso_e_religa', (t) async {
    final fake = FakeNotifier(granted: true);
    await pumpApp(t, notifier: fake, prefs: {'lembretes.terco': true});
    GoRouter.of(t.element(find.byType(Scaffold).last)).go('/eu/lembretes');
    await t.pumpAndSettle();
    const aviso = 'Os avisos do Rosário Vivo estão desligados no celular';
    expect(find.textContaining(aviso), findsNothing);

    // A pessoa tira a permissão nos ajustes do celular e volta ao app.
    fake.granted = false;
    fake.grantOnRequest = false;
    await resume(t);
    expect(find.textContaining(aviso), findsOneWidget);
    // O lembrete continua ligado (é a escolha da pessoa).
    expect(
      t
          .widget<SwitchListTile>(find.byKey(const ValueKey('lembrete-terco')))
          .value,
      isTrue,
    );

    // Recusou de novo: explica onde permitir, sem travar.
    await t.tap(find.text('Permitir avisos'));
    await t.pumpAndSettle();
    expect(find.textContaining('permita as notificações'), findsOneWidget);
    expect(find.textContaining(aviso), findsOneWidget);

    // Agora permite: o aviso some e os lembretes voltam a ser agendados.
    fake.grantOnRequest = true;
    fake.scheduled.clear();
    await t.tap(find.text('Permitir avisos'));
    await t.pumpAndSettle();
    expect(find.textContaining(aviso), findsNothing);
    expect(fake.inRange(3000), isNotEmpty);
  });

  test('rainha_do_ceu_bordas_do_tempo_pascal', () async {
    // 2027: Páscoa 28/3, Pentecostes 16/5.
    Future<List<String>> routes(DateTime now) async {
      final (c, fake) = await make(now);
      c.read(reminderSettingsProvider.notifier).setAngelus(true);
      await c.read(reminderSyncProvider).run();
      return [
        for (final s in fake.inRange(kAngelusNotifBase))
          '${hm(s)} ${s.route.split('/').last}',
      ];
    }

    final pascoa = await routes(DateTime(2027, 3, 26, 13));
    expect(pascoa.take(3), [
      '3/27 12:00 angelus', // Sábado Santo
      '3/28 12:00 regina_caeli', // Domingo de Páscoa
      '3/29 12:00 regina_caeli',
    ]);
    final pentecostes = await routes(DateTime(2027, 5, 15, 13));
    expect(pentecostes.take(2), [
      '5/16 12:00 regina_caeli', // Pentecostes ainda é tempo pascal
      '5/17 12:00 angelus',
    ]);
  });

  testWidgets('toque_no_aviso_com_app_aberto_abre_a_tela', (t) async {
    final fake = FakeNotifier(granted: true);
    await pumpApp(t, notifier: fake);
    fake.tap('/oracoes/oracao/regina_caeli');
    await t.pumpAndSettle();
    expect(find.text('Rainha do Céu (Regina Caeli)'), findsWidgets);
    fake.tap('/oracoes/novenas/santo_antonio');
    await t.pumpAndSettle();
    expect(find.text('Começar a novena'), findsOneWidget);
    fake.tap('/terco');
    await t.pumpAndSettle();
    expect(find.text('Rezar o terço'), findsOneWidget);
  });

  testWidgets('aviso_que_abriu_o_app_abre_a_tela', (t) async {
    final fake = FakeNotifier(
      granted: true,
      launch: '/oracoes/novenas/santo_antonio',
    );
    await pumpApp(t, notifier: fake);
    expect(find.text('Começar a novena'), findsOneWidget);
  });
}
