import 'package:rosario_vivo/core/brightness_port.dart';

/// Brilho falso: conta os pedidos.
class FakeBrightness implements BrightnessPort {
  int dims = 0;
  int restores = 0;
  bool get dimmed => dims > restores;

  @override
  Future<void> dim() async => dims++;

  @override
  Future<void> restore() async => restores++;
}
