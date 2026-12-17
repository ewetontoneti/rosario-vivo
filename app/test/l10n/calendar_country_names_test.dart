import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/l10n/app_localizations.dart';
import 'package:rosario_vivo/l10n/app_localizations_de.dart';
import 'package:rosario_vivo/l10n/app_localizations_en.dart';
import 'package:rosario_vivo/l10n/app_localizations_es.dart';
import 'package:rosario_vivo/l10n/app_localizations_fr.dart';
import 'package:rosario_vivo/l10n/app_localizations_it.dart';
import 'package:rosario_vivo/l10n/app_localizations_pl.dart';
import 'package:rosario_vivo/l10n/app_localizations_pt.dart';

void main() {
  final all = {
    ...kSpanishCountries,
    ...kEnglishCountries,
    ...kPortugueseCountries,
    ...kFrenchCountries,
    ...kItalianCountries,
    ...kPolishCountries,
    ...kGermanCountries,
  };
  final langs = <String, AppLocalizations>{
    'pt': AppLocalizationsPt(),
    'ptPT': AppLocalizationsPtPt(),
    'es': AppLocalizationsEs(),
    'en': AppLocalizationsEn(),
    'fr': AppLocalizationsFr(),
    'it': AppLocalizationsIt(),
    'pl': AppLocalizationsPl(),
    'de': AppLocalizationsDe(),
  };
  for (final e in langs.entries) {
    test('nomes dos países do calendário em ${e.key}', () {
      for (final c in all) {
        final name = e.value.calendarCountryName(c);
        expect(name, isNotEmpty, reason: c);
        expect(name, isNot(c), reason: '${e.key} $c');
      }
    });
  }
}
