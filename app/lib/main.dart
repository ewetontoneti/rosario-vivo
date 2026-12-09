import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/audio_port.dart';
import 'core/audio_port_real.dart';
import 'core/prefs.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    for (final (name, file) in [
      ('Atkinson Hyperlegible', 'OFL-Atkinson.txt'),
      ('Bricolage Grotesque', 'OFL-Bricolage.txt'),
    ]) {
      final text = await rootBundle.loadString('assets/fonts/$file');
      yield LicenseEntryWithLineBreaks([name], text);
    }
  });
  final prefs = await SharedPreferences.getInstance();
  // Se o áudio não iniciar, o terço segue só com o texto.
  RosaryAudioPort audio = const NoAudioPort();
  try {
    audio = await RealAudioPort.create().timeout(const Duration(seconds: 5));
  } catch (e) {
    debugPrint('Áudio indisponível: $e');
  }
  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        audioPortProvider.overrideWithValue(audio),
      ],
      child: const RosarioVivoApp(),
    ),
  );
}
