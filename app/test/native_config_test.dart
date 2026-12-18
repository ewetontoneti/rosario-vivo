import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

void main() {
  test('creditos_das_vozes_por_idioma', () {
    final es = lookupAppLocalizations(const Locale('es')).creditsVoices;
    expect(es, contains('Martin Alvarez'));
    expect(es, contains('Tatiana Martin'));
    expect(es, isNot(contains('Leo Antonio')));
    final pt = lookupAppLocalizations(const Locale('pt')).creditsVoices;
    expect(pt, contains('Leo Antonio'));
  });

  test('ios_declara_idiomas', () {
    final s = File('ios/Runner/Info.plist').readAsStringSync();
    expect(s, contains('<key>CFBundleLocalizations</key>'));
    expect(
      RegExp(
        r'CFBundleLocalizations</key>\s*<array>\s*<string>pt</string>\s*<string>es</string>',
      ).hasMatch(s),
      isTrue,
    );
  });

  test('android_widget_tem_textos_em_espanhol', () {
    final s = File(
      'android/app/src/main/res/values-es/strings.xml',
    ).readAsStringSync();
    for (final k in [
      'terco_widget_hoje',
      'terco_widget_gozosos',
      'terco_widget_desc',
    ]) {
      expect(s, contains(k));
    }
  });

  test('ios_declara_ingles', () {
    expect(
      File('ios/Runner/Info.plist').readAsStringSync(),
      matches(
        RegExp(
          r'CFBundleLocalizations</key>\s*<array>[\s\S]*?<string>en</string>',
        ),
      ),
    );
  });

  test('android_widget_tem_textos_em_ingles', () {
    final s = File(
      'android/app/src/main/res/values-en/strings.xml',
    ).readAsStringSync();
    for (final k in [
      'terco_widget_hoje',
      'terco_widget_gozosos',
      'terco_widget_desc',
    ]) {
      expect(s, contains(k));
    }
  });

  test('ios_declara_portugues_de_portugal', () {
    expect(
      File('ios/Runner/Info.plist').readAsStringSync(),
      matches(
        RegExp(
          r'CFBundleLocalizations</key>\s*<array>[\s\S]*?<string>pt-PT</string>',
        ),
      ),
    );
  });

  test('android_widget_tem_textos_em_portugues_de_portugal', () {
    final s = File(
      'android/app/src/main/res/values-pt-rPT/strings.xml',
    ).readAsStringSync();
    for (final k in [
      'terco_widget_hoje',
      'terco_widget_gozosos',
      'terco_widget_desc',
    ]) {
      expect(s, contains(k));
    }
  });

  test('ios_declara_frances', () {
    expect(
      File('ios/Runner/Info.plist').readAsStringSync(),
      matches(
        RegExp(
          r'CFBundleLocalizations</key>\s*<array>[\s\S]*?<string>fr</string>',
        ),
      ),
    );
  });

  test('android_widget_tem_textos_em_frances', () {
    final s = File(
      'android/app/src/main/res/values-fr/strings.xml',
    ).readAsStringSync();
    for (final k in [
      'terco_widget_hoje',
      'terco_widget_gozosos',
      'terco_widget_desc',
    ]) {
      expect(s, contains(k));
    }
  });

  test('ios_declara_italiano', () {
    expect(
      File('ios/Runner/Info.plist').readAsStringSync(),
      matches(
        RegExp(
          r'CFBundleLocalizations</key>\s*<array>[\s\S]*?<string>it</string>',
        ),
      ),
    );
  });

  test('android_widget_tem_textos_em_italiano', () {
    final s = File(
      'android/app/src/main/res/values-it/strings.xml',
    ).readAsStringSync();
    for (final k in [
      'terco_widget_hoje',
      'terco_widget_gozosos',
      'terco_widget_desc',
    ]) {
      expect(s, contains(k));
    }
  });

  test('ios_declara_polones', () {
    expect(
      File('ios/Runner/Info.plist').readAsStringSync(),
      matches(
        RegExp(
          r'CFBundleLocalizations</key>\s*<array>[\s\S]*?<string>pl</string>',
        ),
      ),
    );
  });

  test('android_widget_tem_textos_em_polones', () {
    final s = File(
      'android/app/src/main/res/values-pl/strings.xml',
    ).readAsStringSync();
    for (final k in [
      'terco_widget_hoje',
      'terco_widget_gozosos',
      'terco_widget_desc',
    ]) {
      expect(s, contains(k));
    }
  });

  test('ios_declara_alemao', () {
    expect(
      File('ios/Runner/Info.plist').readAsStringSync(),
      matches(
        RegExp(
          r'CFBundleLocalizations</key>\s*<array>[\s\S]*?<string>de</string>',
        ),
      ),
    );
  });

  test('android_widget_tem_textos_em_alemao', () {
    final s = File(
      'android/app/src/main/res/values-de/strings.xml',
    ).readAsStringSync();
    for (final k in [
      'terco_widget_hoje',
      'terco_widget_gozosos',
      'terco_widget_desc',
    ]) {
      expect(s, contains(k));
    }
  });
}
