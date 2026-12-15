import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/link_port.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_link_port.dart';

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
}
