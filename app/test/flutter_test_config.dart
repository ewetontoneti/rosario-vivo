import 'dart:async';

import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Roda antes de cada arquivo de teste: inicia os fusos horários, como o
/// app faz ao abrir, para os avisos não falharem com "LateInitializationError".
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  tzdata.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation('America/Sao_Paulo'));
  await testMain();
}
