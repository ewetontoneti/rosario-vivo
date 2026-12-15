import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/supporter/supporter.dart';
import 'package:rosario_vivo/features/supporter/trial_reminder.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../helpers/fake_notifier.dart';

void main() {
  final now = tz.TZDateTime(tz.UTC, 2026, 12, 9, 10);
  final exp = DateTime.utc(2026, 12, 16, 10);

  test('em teste e vai renovar: avisa 2 dias antes do fim', () async {
    final n = FakeNotifier();
    await syncTrialReminder(
      n,
      Supporter(active: true, inTrial: true, willRenew: true, expiresAt: exp),
      now,
    );
    final s = n.scheduled[kTrialEndingNotifId]!;
    expect(kTrialEndingNotifId, 3900);
    expect(s.at.toUtc(), DateTime.utc(2026, 12, 14, 10));
    expect(s.title, 'Seu teste do Apoiador acaba em 2 dias');
    expect(
      s.body,
      'Se não quiser continuar, cancele na loja. Nenhuma oração vai ficar trancada.',
    );
    expect(s.route, '/eu/apoiador');
  });

  test('teste sem renovação cancela o aviso', () async {
    final n = FakeNotifier();
    await syncTrialReminder(
      n,
      Supporter(active: true, inTrial: true, willRenew: true, expiresAt: exp),
      now,
    );
    expect(n.scheduled, isNotEmpty);
    await syncTrialReminder(
      n,
      Supporter(active: true, inTrial: true, expiresAt: exp),
      now,
    );
    expect(n.scheduled, isEmpty);
  });

  test('fora do teste cancela o aviso', () async {
    final n = FakeNotifier();
    await syncTrialReminder(
      n,
      Supporter(active: true, inTrial: true, willRenew: true, expiresAt: exp),
      now,
    );
    await syncTrialReminder(
      n,
      Supporter(active: true, willRenew: true, expiresAt: DateTime.utc(2027)),
      now,
    );
    expect(n.scheduled, isEmpty);
  });

  test('aviso que cairia no passado não é agendado', () async {
    final n = FakeNotifier();
    await syncTrialReminder(
      n,
      Supporter(
        active: true,
        inTrial: true,
        willRenew: true,
        expiresAt: DateTime.utc(2026, 12, 10, 10),
      ),
      now,
    );
    expect(n.scheduled, isEmpty);
  });
}
