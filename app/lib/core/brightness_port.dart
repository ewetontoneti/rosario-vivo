import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:screen_brightness/screen_brightness.dart';

/// Brilho da tela só dentro do app (modo igreja).
abstract class BrightnessPort {
  Future<void> dim();
  Future<void> restore();
}

class ScreenBrightnessPort implements BrightnessPort {
  const ScreenBrightnessPort();

  @override
  Future<void> dim() async {
    try {
      await ScreenBrightness.instance.setApplicationScreenBrightness(0.15);
    } catch (e) {
      debugPrint('Brilho: $e');
    }
  }

  @override
  Future<void> restore() async {
    try {
      await ScreenBrightness.instance.resetApplicationScreenBrightness();
    } catch (e) {
      debugPrint('Brilho: $e');
    }
  }
}

final brightnessProvider = Provider<BrightnessPort>(
  (ref) => const ScreenBrightnessPort(),
);

/// Brilho baixo compartilhado entre telas (oração e concluído): baixa no
/// primeiro pedido e só restaura quando a última tela soltar, seja qual for
/// a ordem em que as telas abrem e fecham.
class Dimmer {
  Dimmer(this._port);
  final BrightnessPort _port;
  int _holds = 0;

  void hold() {
    if (_holds++ == 0) _port.dim();
  }

  void release() {
    if (_holds == 0) return;
    if (--_holds == 0) _port.restore();
  }
}

final dimmerProvider = Provider<Dimmer>(
  (ref) => Dimmer(ref.watch(brightnessProvider)),
);
