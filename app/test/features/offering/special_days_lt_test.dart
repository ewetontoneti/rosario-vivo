import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';
import 'package:rosario_vivo/l10n/app_localizations_de.dart';
import 'package:rosario_vivo/l10n/app_localizations_lt.dart';
import 'package:rosario_vivo/l10n/app_localizations_pt.dart';

void main() {
  final lt = AppLocalizationsLt();
  String? m(DateTime d, String c) => specialOfferMessage(d, lt, country: c);

  test('Motinos diena: 1º domingo de maio na Lituânia', () {
    // 2026: 3/5; 2027: 2/5; 2028: 7/5 (docs/pesquisa/lt/dias-especiais-lt.md).
    expect(isMothersDay('LT', DateTime(2026, 5, 3)), isTrue);
    expect(isMothersDay('LT', DateTime(2027, 5, 2)), isTrue);
    expect(isMothersDay('LT', DateTime(2028, 5, 7)), isTrue);
    expect(isMothersDay('LT', DateTime(2027, 5, 9)), isFalse);
    expect(isMothersDay('LT', DateTime(2027, 4, 25)), isFalse);
    expect(m(DateTime(2027, 5, 2), 'LT'), lt.offeringInviteMothersDay);
    expect(
      isSpecialOfferDay(DateTime(2027, 5, 2), country: 'LT', language: 'lt'),
      isTrue,
    );
  });

  test('padroeira: Aušros Vartų Gailestingumo Motina em 16/11, em lt', () {
    expect(m(DateTime(2027, 11, 16), 'LT'), lt.offeringInviteAparecida);
    expect(
      isSpecialOfferDay(DateTime(2027, 11, 16), country: 'LT', language: 'lt'),
      isTrue,
    );
    expect(lt.offeringInviteAparecida, contains('Aušros Vartų'));
    expect(lt.offeringInviteAparecida, isNot(contains('Aparecid')));
    // 12/10 sem Aparecida em lituano.
    for (final c in ['BR', 'LT', 'ROMANO']) {
      expect(m(DateTime(2027, 10, 12), c), isNot(lt.offeringInviteAparecida));
    }
    // Os outros idiomas não ganham o convite de 16/11.
    for (final l in [AppLocalizationsPt(), AppLocalizationsDe()]) {
      expect(
        specialOfferMessage(DateTime(2027, 11, 16), l, country: 'LT'),
        isNot(l.offeringInviteAparecida),
      );
    }
  });
}
