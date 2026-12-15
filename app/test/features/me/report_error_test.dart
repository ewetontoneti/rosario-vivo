import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/link_port.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../helpers/app_harness.dart';
import '../../helpers/fake_link_port.dart';
import '../../helpers/fake_notifier.dart';

Future<void> tapReport(WidgetTester t, FakeLinkPort link) async {
  await pumpApp(t, extra: [linkPortProvider.overrideWithValue(link)]);
  await t.tap(find.text('Eu'));
  await t.pumpAndSettle();
  final item = find.text('Reportar um erro');
  await t.scrollUntilVisible(
    item,
    300,
    scrollable: find.byType(Scrollable).first,
  );
  await t.ensureVisible(item);
  await t.pumpAndSettle();
  await t.tap(item);
  await t.pumpAndSettle();
}

void main() {
  testWidgets('report_error_opens_mail', (t) async {
    final link = FakeLinkPort();
    await tapReport(t, link);
    expect(link.opened.single.scheme, 'mailto');
    expect(find.textContaining('Escreva para'), findsNothing);
  });

  testWidgets('report_error_without_mail_app_shows_address', (t) async {
    final link = FakeLinkPort()..result = false;
    await tapReport(t, link);
    expect(
      find.text('Escreva para contato@tonetisistemas.com.br'),
      findsOneWidget,
    );
  });

  Future<void> openEu(WidgetTester t) async {
    await pumpApp(t);
    await t.tap(find.text('Eu'));
    await t.pumpAndSettle();
    await t.dragUntilVisible(
      find.text('Reportar um erro'),
      find.byType(Scrollable).first,
      const Offset(0, -200),
    );
  }

  testWidgets('avaliar_o_app_some_no_iphone', (t) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    try {
      await openEu(t);
      expect(find.text('Avaliar o app'), findsNothing);
      expect(find.text('Compartilhar o Rosário Vivo'), findsOneWidget);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('avaliar_o_app_aparece_no_android', (t) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      await openEu(t);
      expect(find.text('Avaliar o app'), findsOneWidget);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('abrir_o_app_cancela_o_aviso_antigo_do_teste', (t) async {
    final notifier = FakeNotifier();
    notifier.scheduled[3900] = Scheduled(
      3900,
      tz.TZDateTime.now(tz.UTC),
      'a',
      'b',
      '/',
    );
    await pumpApp(t, notifier: notifier);
    expect(notifier.cancelled, contains(3900));
    expect(notifier.scheduled.containsKey(3900), isFalse);
  });
}
