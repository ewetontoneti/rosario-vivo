import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';
import 'package:rosario_vivo/l10n/app_localizations_de.dart';
import 'package:rosario_vivo/l10n/app_localizations_pt.dart';
import 'package:rosario_vivo/l10n/app_localizations_sk.dart';

void main() {
  final sk = AppLocalizationsSk();
  String? m(DateTime d, String c) => specialOfferMessage(d, sk, country: c);

  test('Deň matiek: 2. nedeľa mája na Slovensku', () {
    // 2026: 10/5; 2027: 9/5; 2028: 14/5 (docs/pesquisa/sk/dias-especiais-sk.md).
    expect(isMothersDay('SK', DateTime(2026, 5, 10)), isTrue);
    expect(isMothersDay('SK', DateTime(2027, 5, 9)), isTrue);
    expect(isMothersDay('SK', DateTime(2028, 5, 14)), isTrue);
    expect(isMothersDay('SK', DateTime(2027, 5, 2)), isFalse);
    expect(isMothersDay('SK', DateTime(2027, 5, 16)), isFalse);
    expect(m(DateTime(2027, 5, 9), 'SK'), sk.offeringInviteMothersDay);
    expect(
      isSpecialOfferDay(DateTime(2027, 5, 9), country: 'SK', language: 'sk'),
      isTrue,
    );
  });

  test('padroeira: Sedembolestná Panna Mária em 15/9, em sk', () {
    expect(m(DateTime(2027, 9, 15), 'SK'), sk.offeringInviteAparecida);
    expect(
      isSpecialOfferDay(DateTime(2027, 9, 15), country: 'SK', language: 'sk'),
      isTrue,
    );
    expect(sk.offeringInviteAparecida, contains('Sedembolestn'));
    expect(sk.offeringInviteAparecida, isNot(contains('Aparecid')));
    // 12/10 sem Aparecida em eslovaco.
    for (final c in ['BR', 'SK', 'ROMANO']) {
      expect(m(DateTime(2027, 10, 12), c), isNot(sk.offeringInviteAparecida));
    }
    // Os outros idiomas não ganham o convite de 15/9.
    for (final l in [AppLocalizationsPt(), AppLocalizationsDe()]) {
      expect(
        specialOfferMessage(DateTime(2027, 9, 15), l, country: 'SK'),
        isNot(l.offeringInviteAparecida),
      );
    }
  });
}
