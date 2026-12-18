import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/app.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/core/prefs.dart';
import 'package:rosario_vivo/l10n/app_localizations_de.dart';
import 'package:rosario_vivo/l10n/app_localizations_fr.dart';
import 'package:rosario_vivo/l10n/app_localizations_it.dart';
import 'package:rosario_vivo/l10n/app_localizations_pl.dart';
import 'package:rosario_vivo/l10n/app_localizations_pt.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rosario_vivo/features/reminders/notifier_port.dart';
import 'package:rosario_vivo/features/reminders/reminder_sync.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../helpers/app_harness.dart';
import '../../helpers/fake_home_widget.dart';
import '../../helpers/fake_notifier.dart';

ProviderContainer _container(WidgetTester t) =>
    ProviderScope.containerOf(t.element(find.byType(RosarioVivoApp)));

void main() {
  setUpAll(() {
    tzdata.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('America/Sao_Paulo'));
  });

  test('o lembrete sai no idioma atual do app', () async {
    final fake = FakeNotifier(granted: true);
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'lembretes.terco': true, 'pref.language': 'es'},
        notifier: fake,
      ),
    );
    addTearDown(c.dispose);
    await c.read(reminderSyncProvider).run();
    expect(fake.scheduled[3000]!.title, 'Hora del rosario');
  });

  testWidgets('reminders_resync_on_language_change', (t) async {
    final fake = FakeNotifier(granted: true);
    await pumpApp(t, prefs: {'lembretes.terco': true}, notifier: fake);
    expect(fake.scheduled[3000]!.title, 'Hora do terço');

    await _container(t).read(localeChoicesProvider).setLanguage(AppLanguage.es);
    await t.pumpAndSettle();

    expect(fake.scheduled[3000]!.title, 'Hora del rosario');
    expect(
      fake.scheduled.values.every((s) => s.title == 'Hora del rosario'),
      isTrue,
    );
  });

  testWidgets('reminders_resync_on_language_change para inglês', (t) async {
    final fake = FakeNotifier(granted: true);
    await pumpApp(t, prefs: {'lembretes.terco': true}, notifier: fake);
    await _container(t).read(localeChoicesProvider).setLanguage(AppLanguage.en);
    await t.pumpAndSettle();
    expect(fake.scheduled[3000]!.title, 'Time for the rosary');
    expect(
      fake.scheduled.values.every((s) => s.title == 'Time for the rosary'),
      isTrue,
    );
  });

  testWidgets('reminders_resync_on_language_change para pt-PT', (t) async {
    final fake = FakeNotifier(granted: true);
    await pumpApp(t, prefs: {'lembretes.terco': true}, notifier: fake);
    await _container(
      t,
    ).read(localeChoicesProvider).setLanguage(AppLanguage.ptPT);
    await t.pumpAndSettle();
    final pt = AppLocalizationsPtPt();
    expect(fake.scheduled[3000]!.title, pt.reminderRosaryTitle);
    expect(fake.scheduled[3000]!.body, pt.reminderRosaryBody);
    expect(fake.scheduled.values.every((s) => s.title.isNotEmpty), isTrue);
  });

  testWidgets('reminders_resync_on_language_change para francês', (t) async {
    final fake = FakeNotifier(granted: true);
    await pumpApp(t, prefs: {'lembretes.terco': true}, notifier: fake);
    await _container(t).read(localeChoicesProvider).setLanguage(AppLanguage.fr);
    await t.pumpAndSettle();
    final fr = AppLocalizationsFr();
    expect(fake.scheduled[3000]!.title, fr.reminderRosaryTitle);
    expect(fake.scheduled[3000]!.body, fr.reminderRosaryBody);
    expect(
      fake.scheduled.values.every((s) => s.title == fr.reminderRosaryTitle),
      isTrue,
    );
  });

  testWidgets('reminders_resync_on_language_change para italiano', (t) async {
    final fake = FakeNotifier(granted: true);
    await pumpApp(t, prefs: {'lembretes.terco': true}, notifier: fake);
    await _container(t).read(localeChoicesProvider).setLanguage(AppLanguage.it);
    await t.pumpAndSettle();
    final it = AppLocalizationsIt();
    expect(fake.scheduled[3000]!.title, it.reminderRosaryTitle);
    expect(fake.scheduled[3000]!.body, it.reminderRosaryBody);
    expect(
      fake.scheduled.values.every((s) => s.title == it.reminderRosaryTitle),
      isTrue,
    );
  });

  testWidgets('reminders_resync_on_language_change para polonês', (t) async {
    final fake = FakeNotifier(granted: true);
    await pumpApp(t, prefs: {'lembretes.terco': true}, notifier: fake);
    await _container(t).read(localeChoicesProvider).setLanguage(AppLanguage.pl);
    await t.pumpAndSettle();
    final pl = AppLocalizationsPl();
    expect(fake.scheduled[3000]!.title, pl.reminderRosaryTitle);
    expect(fake.scheduled[3000]!.body, pl.reminderRosaryBody);
    expect(
      fake.scheduled.values.every((s) => s.title == pl.reminderRosaryTitle),
      isTrue,
    );
  });

  testWidgets('reminders_resync_on_language_change para alemão', (t) async {
    final fake = FakeNotifier(granted: true);
    await pumpApp(t, prefs: {'lembretes.terco': true}, notifier: fake);
    await _container(t).read(localeChoicesProvider).setLanguage(AppLanguage.de);
    await t.pumpAndSettle();
    final de = AppLocalizationsDe();
    expect(fake.scheduled[3000]!.title, de.reminderRosaryTitle);
    expect(fake.scheduled[3000]!.body, de.reminderRosaryBody);
    expect(
      fake.scheduled.values.every((s) => s.title == de.reminderRosaryTitle),
      isTrue,
    );
  });

  testWidgets('o atalho da tela inicial vai para o inglês', (t) async {
    final widget = FakeHomeWidget();
    await pumpApp(t, homeWidget: widget);
    await _container(t).read(localeChoicesProvider).setLanguage(AppLanguage.en);
    await t.pumpAndSettle();
    expect(widget.saved['dias'], contains('Mysteries'));
    expect(widget.saved['dias'], isNot(contains('Mistérios')));
  });

  testWidgets('o atalho da tela inicial troca de idioma na hora', (t) async {
    final widget = FakeHomeWidget();
    await pumpApp(t, homeWidget: widget);
    expect(widget.saved['dias'], contains('Mistérios'));

    await _container(t).read(localeChoicesProvider).setLanguage(AppLanguage.es);
    await t.pumpAndSettle();

    expect(widget.saved['dias'], contains('Misterios'));
    expect(widget.saved['dias'], isNot(contains('Mistérios')));
  });

  test('o avisador acompanha o idioma sem ser recriado', () async {
    SharedPreferences.setMockInitialValues({});
    final sp = await SharedPreferences.getInstance();
    final c = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sp),
        deviceLocaleProvider.overrideWithValue(const Locale('pt', 'BR')),
      ],
    );
    addTearDown(c.dispose);
    final port = c.read(notifierProvider) as FlutterLocalNotifier;
    expect(port.channelName(), 'Lembretes de oração');
    await c.read(localeChoicesProvider).setLanguage(AppLanguage.es);
    expect(identical(c.read(notifierProvider), port), isTrue);
    expect(port.channelName(), 'Recordatorios de oración');
  });
}
