import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rosario_vivo/l10n/app_localizations_en.dart';
import 'package:rosario_vivo/l10n/app_localizations_es.dart';
import 'package:rosario_vivo/l10n/app_localizations_pt.dart';

void main() {
  test('mysteryOrdinal em inglês usa ordinal por extenso', () {
    final en = AppLocalizationsEn();
    expect(en.mysteryOrdinal('1', 'gozosos'), 'First Joyful Mystery');
    expect(en.mysteryOrdinal('3', 'gozosos'), 'Third Joyful Mystery');
    expect(en.mysteryOrdinal('4', 'dolorosos'), 'Fourth Sorrowful Mystery');
    expect(en.mysteryOrdinal('5', 'gloriosos'), 'Fifth Glorious Mystery');
  });

  test('mysteryOrdinal em pt e es não muda', () {
    expect(
      AppLocalizationsPt().mysteryOrdinal('2', 'dolorosos'),
      '2º Mistério Doloroso',
    );
    expect(
      AppLocalizationsEs().mysteryOrdinal('2', 'dolorosos'),
      '2.º Misterio Doloroso',
    );
  });

  test('datas curtas em inglês são inequívocas (MMM d)', () async {
    await initializeDateFormatting('en');
    final d = DateTime(2026, 12, 3);
    expect(DateFormat('EEE, MMM d', 'en').format(d), 'Thu, Dec 3');
    expect(DateFormat('MMM d', 'en').format(d), 'Dec 3');
  });

  test('pubspec empacota as pastas de conteúdo de cada idioma', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final dir in ['es', 'en']) {
      expect(pubspec, contains('- assets/conteudo/$dir/'));
    }
  });
}
