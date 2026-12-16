import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tzdata;

import 'app.dart';
import 'core/audio_port.dart';
import 'core/audio_port_real.dart';
import 'core/locale_choice.dart';
import 'core/prefs.dart';
import 'features/reminders/reminder_sync.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  await migrateLegacyLocale(prefs, PlatformDispatcher.instance.locale);
  // Textos que nascem antes da primeira tela, no idioma do app.
  final strings = lookupAppLocalizations(
    Locale(
      resolveLanguage(
        device: PlatformDispatcher.instance.locale,
        manual: manualLanguage(prefs.getString(kPrefLanguage)),
      ).name,
    ),
  );
  LicenseRegistry.addLicense(() async* {
    for (final (name, file) in [
      ('Atkinson Hyperlegible', 'OFL-Atkinson.txt'),
      ('Bricolage Grotesque', 'OFL-Bricolage.txt'),
    ]) {
      final text = await rootBundle.loadString('assets/fonts/$file');
      yield LicenseEntryWithLineBreaks([name], text);
    }
    yield LicenseEntryWithLineBreaks([
      strings.sleepMusicLicense,
    ], await rootBundle.loadString('assets/musica/CREDITOS.md'));
  });
  // Se o áudio não iniciar, o terço segue só com o texto.
  RosaryAudioPort audio = const NoAudioPort();
  try {
    audio = await RealAudioPort.create(
      channelName: strings.audioChannelName,
    ).timeout(const Duration(seconds: 5));
  } catch (e) {
    debugPrint('Áudio indisponível: $e');
  }
  // Fusos horários: os lembretes seguem a hora local do aparelho.
  tzdata.initializeTimeZones();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      audioPortProvider.overrideWithValue(audio),
    ],
  );
  await applyDeviceTimezone(container.read(deviceTimezoneProvider));
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const RosarioVivoApp(),
    ),
  );
}
