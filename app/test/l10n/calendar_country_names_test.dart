import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/l10n/app_localizations.dart';
import 'package:rosario_vivo/l10n/app_localizations_de.dart';
import 'package:rosario_vivo/l10n/app_localizations_en.dart';
import 'package:rosario_vivo/l10n/app_localizations_es.dart';
import 'package:rosario_vivo/l10n/app_localizations_fr.dart';
import 'package:rosario_vivo/l10n/app_localizations_hr.dart';
import 'package:rosario_vivo/l10n/app_localizations_hu.dart';
import 'package:rosario_vivo/l10n/app_localizations_id.dart';
import 'package:rosario_vivo/l10n/app_localizations_it.dart';
import 'package:rosario_vivo/l10n/app_localizations_ko.dart';
import 'package:rosario_vivo/l10n/app_localizations_lt.dart';
import 'package:rosario_vivo/l10n/app_localizations_nl.dart';
import 'package:rosario_vivo/l10n/app_localizations_pl.dart';
import 'package:rosario_vivo/l10n/app_localizations_pt.dart';
import 'package:rosario_vivo/l10n/app_localizations_sk.dart';
import 'package:rosario_vivo/l10n/app_localizations_vi.dart';

void main() {
  final all = {
    ...kSpanishCountries,
    ...kEnglishCountries,
    ...kPortugueseCountries,
    ...kFrenchCountries,
    ...kItalianCountries,
    ...kPolishCountries,
    ...kGermanCountries,
    ...kNewLanguageCountries,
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
    'id': AppLocalizationsId(),
    'vi': AppLocalizationsVi(),
    'ko': AppLocalizationsKo(),
    'hu': AppLocalizationsHu(),
    'nl': AppLocalizationsNl(),
    'hr': AppLocalizationsHr(),
    'sk': AppLocalizationsSk(),
    'lt': AppLocalizationsLt(),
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
