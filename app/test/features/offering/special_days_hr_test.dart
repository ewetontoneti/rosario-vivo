import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';
import 'package:rosario_vivo/l10n/app_localizations_de.dart';
import 'package:rosario_vivo/l10n/app_localizations_hr.dart';
import 'package:rosario_vivo/l10n/app_localizations_pt.dart';

void main() {
  final hr = AppLocalizationsHr();
  String? m(DateTime d, String c) => specialOfferMessage(d, hr, country: c);

  test('Majčin dan: 2. nedjelja svibnja na Hrvatskoj i u BiH', () {
    // 2026: 10/5; 2027: 9/5; 2028: 14/5.
    for (final c in ['HR', 'BA']) {
      expect(isMothersDay(c, DateTime(2026, 5, 10)), isTrue, reason: c);
      expect(isMothersDay(c, DateTime(2027, 5, 9)), isTrue, reason: c);
      expect(isMothersDay(c, DateTime(2028, 5, 14)), isTrue, reason: c);
      expect(isMothersDay(c, DateTime(2027, 5, 2)), isFalse, reason: c);
      expect(isMothersDay(c, DateTime(2027, 5, 16)), isFalse, reason: c);
      expect(m(DateTime(2027, 5, 9), c), hr.offeringInviteMothersDay);
      expect(
        isSpecialOfferDay(DateTime(2027, 5, 9), country: c, language: 'hr'),
        isTrue,
      );
    }
  });

  test('padroeira: Majka Božja Bistrička em 13/7, só em hr e em HR/BA', () {
    for (final c in ['HR', 'BA']) {
      expect(m(DateTime(2027, 7, 13), c), hr.offeringInviteAparecida);
      expect(
        isSpecialOfferDay(DateTime(2027, 7, 13), country: c, language: 'hr'),
        isTrue,
      );
    }
    expect(
      m(DateTime(2027, 7, 13), 'ROMANO'),
      isNot(hr.offeringInviteAparecida),
    );
    expect(hr.offeringInviteAparecida, contains('Bistričk'));
    // 12/10 sem Aparecida em croata.
    for (final c in ['BR', 'HR', 'BA']) {
      expect(m(DateTime(2027, 10, 12), c), isNot(hr.offeringInviteAparecida));
    }
    // Os outros idiomas não ganham o convite de 13/7.
    for (final l in [AppLocalizationsPt(), AppLocalizationsDe()]) {
      expect(
        specialOfferMessage(DateTime(2027, 7, 13), l, country: 'HR'),
        isNot(l.offeringInviteAparecida),
      );
    }
  });
}
