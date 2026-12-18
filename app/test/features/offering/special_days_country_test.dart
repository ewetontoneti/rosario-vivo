import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';
import 'package:rosario_vivo/l10n/app_localizations_de.dart';
import 'package:rosario_vivo/l10n/app_localizations_es.dart';
import 'package:rosario_vivo/l10n/app_localizations_fr.dart';
import 'package:rosario_vivo/l10n/app_localizations_it.dart';
import 'package:rosario_vivo/l10n/app_localizations_en.dart';
import 'package:rosario_vivo/l10n/app_localizations_pl.dart';
import 'package:rosario_vivo/l10n/app_localizations_pt.dart';

void main() {
  final pt = AppLocalizationsPt();
  final es = AppLocalizationsEs();

  String? msg(DateTime d, String country, {bool spanish = true}) =>
      specialOfferMessage(d, spanish ? es : pt, country: country);

  test('Aparecida só com o calendário do Brasil', () {
    final d = DateTime(2027, 10, 12);
    expect(specialOfferMessage(d, pt), pt.offeringInviteAparecida);
    expect(msg(d, 'BR', spanish: false), pt.offeringInviteAparecida);
    for (final c in ['MX', 'AR', 'ES', 'ROMANO', 'US']) {
      expect(msg(d, c), isNot(es.offeringInviteAparecida), reason: c);
      // Fora do Brasil cai no convite do mês do Rosário.
      expect(msg(d, c), es.offeringInviteRosaryMonth, reason: c);
    }
  });

  test('Aparecida não dispara com o app em polonês', () {
    final pl = AppLocalizationsPl();
    final d = DateTime(2027, 10, 12);
    expect(
      specialOfferMessage(d, pl, country: 'BR'),
      isNot(pl.offeringInviteAparecida),
    );
  });

  test('Dia das Mães por país (tabela com fontes)', () {
    // 2027: 1º domingo de maio = 2/5; 2º = 9/5; último = 30/5;
    // 3º domingo de outubro = 17/10.
    final cases = <String, DateTime>{
      'BR': DateTime(2027, 5, 9),
      'US': DateTime(2027, 5, 9),
      'CO': DateTime(2027, 5, 9),
      'PE': DateTime(2027, 5, 9),
      'VE': DateTime(2027, 5, 9),
      'EC': DateTime(2027, 5, 9),
      'CL': DateTime(2027, 5, 9),
      'HN': DateTime(2027, 5, 9),
      'UY': DateTime(2027, 5, 9),
      'PR': DateTime(2027, 5, 9),
      'ES': DateTime(2027, 5, 2),
      'MX': DateTime(2027, 5, 10),
      'GT': DateTime(2027, 5, 10),
      'SV': DateTime(2027, 5, 10),
      'PY': DateTime(2027, 5, 15),
      'BO': DateTime(2027, 5, 27),
      'NI': DateTime(2027, 5, 30),
      'DO': DateTime(2027, 5, 30),
      'AR': DateTime(2027, 10, 17),
      'CR': DateTime(2027, 8, 15),
    };
    for (final e in cases.entries) {
      final l = e.key == 'BR' ? pt : es;
      expect(
        specialOfferMessage(e.value, l, country: e.key),
        l.offeringInviteMothersDay,
        reason: '${e.key} ${e.value}',
      );
    }
  });

  test('Dia das Mães: dias errados e países sem data não convidam', () {
    final mx = DateTime(2027, 5, 9); // domingo, mas no México é 10/5
    expect(msg(mx, 'MX'), isNot(es.offeringInviteMothersDay));
    expect(msg(DateTime(2027, 5, 2), 'AR'), isNot(es.offeringInviteMothersDay));
    // Sem país conhecido (calendário romano, Guiné Equatorial): sem convite.
    for (final c in ['ROMANO', 'GQ', 'XX']) {
      expect(
        msg(DateTime(2027, 5, 9), c),
        isNot(es.offeringInviteMothersDay),
        reason: c,
      );
      expect(
        msg(DateTime(2027, 10, 17), c),
        isNot(es.offeringInviteMothersDay),
        reason: c,
      );
    }
    // Panamá: 8/12 já é a Imaculada (não repete).
    expect(msg(DateTime(2027, 12, 8), 'PA'), es.offeringInviteImmaculate);
  });

  test('sem país o comportamento é o do Brasil (como antes)', () {
    expect(
      specialOfferMessage(DateTime(2027, 5, 9), pt),
      pt.offeringInviteMothersDay,
    );
    expect(isSpecialOfferDay(DateTime(2027, 5, 9)), isTrue);
    expect(isSpecialOfferDay(DateTime(2027, 5, 9), country: 'ES'), isTrue);
  });

  test('textos em espanhol, curtos e sem culpa', () {
    for (final s in [es.offeringInviteMothersDay, es.offeringInviteAparecida]) {
      expect(s.length, lessThan(110));
    }
  });

  test('Dia das Mães em países de língua inglesa', () {
    for (final c in [
      'US',
      'CA',
      'AU',
      'NZ',
      'PH',
      'IN',
      'ZA',
      'GH',
      'UG',
      'TZ',
      'KE',
      'ZM',
    ]) {
      expect(isMothersDay(c, DateTime(2027, 5, 9)), isTrue, reason: c);
      expect(isMothersDay(c, DateTime(2027, 5, 2)), isFalse, reason: c);
    }
    // Mothering Sunday 2027: Páscoa 28/3 menos 21 dias = 7/3.
    for (final c in ['GB', 'IE', 'NG']) {
      expect(isMothersDay(c, DateTime(2027, 3, 7)), isTrue, reason: c);
      expect(isMothersDay(c, DateTime(2027, 5, 9)), isFalse, reason: c);
    }
    expect(isMothersDay('MW', DateTime(2027, 5, 9)), isFalse);
  });

  test('Dia da Mãe em países de língua portuguesa: 1º domingo de maio', () {
    for (final c in ['PT', 'AO', 'MZ', 'CV', 'ST']) {
      expect(isMothersDay(c, DateTime(2027, 5, 2)), isTrue, reason: c);
      expect(isMothersDay(c, DateTime(2027, 5, 9)), isFalse, reason: c);
    }
    // Sem fonte conferida: sem convite.
    for (final c in ['GW', 'TL']) {
      expect(isMothersDay(c, DateTime(2027, 5, 2)), isFalse, reason: c);
    }
  });

  test('Dia das Mães nos países de língua francesa', () {
    final fr = AppLocalizationsFr();
    bool is_(String c, DateTime d) =>
        specialOfferMessage(d, fr, country: c) == fr.offeringInviteMothersDay;
    // 2027: Pentecostes em 16/5; último domingo de maio = 30/5.
    expect(is_('FR', DateTime(2027, 5, 30)), isTrue);
    expect(is_('FR', DateTime(2027, 5, 9)), isFalse);
    // Ano em que coincide:
    // 2039: Pentecostes = 29/5 (último domingo) -> 1º domingo de junho = 5/6.
    expect(is_('FR', DateTime(2039, 5, 29)), isFalse);
    expect(is_('FR', DateTime(2039, 6, 5)), isTrue);
    for (final c in ['BE', 'CH', 'CA']) {
      expect(is_(c, DateTime(2027, 5, 9)), isTrue, reason: c);
    }
    expect(is_('LU', DateTime(2027, 6, 13)), isTrue);
    expect(is_('LU', DateTime(2027, 5, 9)), isFalse);
    expect(is_('HT', DateTime(2027, 5, 30)), isTrue);
    expect(is_('BF', DateTime(2027, 3, 8)), isTrue);
    expect(is_('BJ', DateTime(2027, 5, 14)), isTrue);
    for (final c in ['RW', 'TG']) {
      expect(is_(c, DateTime(2027, 5, 9)), isFalse, reason: c);
    }
  });

  test('Dia das Mães na Itália (e CH em italiano); SM e VA sem convite', () {
    final it = AppLocalizationsIt();
    bool is_(String c, DateTime d) =>
        specialOfferMessage(d, it, country: c) == it.offeringInviteMothersDay;
    expect(is_('IT', DateTime(2027, 5, 9)), isTrue);
    expect(is_('IT', DateTime(2027, 5, 2)), isFalse);
    expect(is_('CH', DateTime(2027, 5, 9)), isTrue);
    for (final c in ['SM', 'VA']) {
      expect(is_(c, DateTime(2027, 5, 9)), isFalse, reason: c);
    }
  });

  test('Dia das Mães na Polônia (26/5) e padroeira de Częstochowa em 26/8', () {
    final pl = AppLocalizationsPl();
    String? m(DateTime d, String c) => specialOfferMessage(d, pl, country: c);
    expect(m(DateTime(2027, 5, 26), 'PL'), pl.offeringInviteMothersDay);
    expect(m(DateTime(2027, 5, 25), 'PL'), isNot(pl.offeringInviteMothersDay));
    expect(m(DateTime(2027, 8, 26), 'PL'), pl.offeringInviteAparecida);
    expect(m(DateTime(2027, 8, 26), 'ES'), isNot(pl.offeringInviteAparecida));
    expect(m(DateTime(2027, 10, 12), 'PL'), isNot(pl.offeringInviteAparecida));
  });

  test('26/8 no calendário PL: só em polonês; pt, en e it sem convite', () {
    final d = DateTime(2027, 8, 26);
    expect(
      specialOfferMessage(d, AppLocalizationsPl(), country: 'PL'),
      AppLocalizationsPl().offeringInviteAparecida,
    );
    for (final l in [pt, AppLocalizationsEn(), AppLocalizationsIt()]) {
      expect(
        specialOfferMessage(d, l, country: 'PL'),
        isNull,
        reason: l.localeName,
      );
    }
  });

  test('alemão: 15/8 fala da Assunção em Altötting; 12/10 sem Aparecida', () {
    final de = AppLocalizationsDe();
    String? m(DateTime d, String c) => specialOfferMessage(d, de, country: c);
    for (final c in ['DE', 'AT', 'LI', 'CH', 'ROMANO']) {
      expect(m(DateTime(2027, 8, 15), c), de.offeringInviteAparecida, reason: c);
    }
    expect(de.offeringInviteAparecida, contains('Himmelfahrt'));
    expect(de.offeringInviteAparecida, contains('Altötting'));
    // Altötting não tem festa própria: 15/8 não é "a festa de Altötting".
    expect(de.offeringInviteAparecida, isNot(contains('Fest')));
    expect(m(DateTime(2027, 10, 12), 'BR'), isNot(de.offeringInviteAparecida));
    expect(m(DateTime(2027, 10, 12), 'DE'), isNot(de.offeringInviteAparecida));
    expect(m(DateTime(2027, 8, 26), 'DE'), isNot(de.offeringInviteAparecida));
  });

  test('convite de 15/8 só em alemão (nos outros idiomas não aparece)', () {
    final de = AppLocalizationsDe();
    for (final l in [pt, es, AppLocalizationsPl()]) {
      for (final c in ['BR', 'DE', 'PL', 'ES']) {
        expect(
          specialOfferMessage(DateTime(2027, 8, 15), l, country: c),
          isNot(de.offeringInviteAparecida),
          reason: '${l.localeName} $c',
        );
        expect(
          specialOfferMessage(DateTime(2027, 8, 15), l, country: c),
          isNot(l.offeringInviteAparecida),
          reason: '${l.localeName} $c',
        );
      }
    }
  });

  test('Dia das Mães em DE, AT, CH e LI (2º domingo de maio) e LU (junho)', () {
    for (final c in ['DE', 'AT', 'CH', 'LI']) {
      expect(isMothersDay(c, DateTime(2027, 5, 9)), isTrue, reason: c);
      expect(isMothersDay(c, DateTime(2027, 5, 16)), isFalse, reason: c);
      expect(isMothersDay(c, DateTime(2027, 6, 13)), isFalse, reason: c);
    }
    expect(isMothersDay('LU', DateTime(2027, 6, 13)), isTrue);
    expect(isMothersDay('LU', DateTime(2027, 5, 9)), isFalse);
    final de = AppLocalizationsDe();
    expect(
      specialOfferMessage(DateTime(2027, 5, 9), de, country: 'DE'),
      de.offeringInviteMothersDay,
    );
  });

  test('convite de 15/8 em alemão: texto curto, sem alegação sem fonte', () {
    final de = AppLocalizationsDe();
    expect(
      de.offeringInviteAparecida,
      'Heute ist Mariä Himmelfahrt. Muttergottes von Altötting, bitte für uns! '
      'Möchtest du Rosario Vivo helfen?',
    );
  });
}
