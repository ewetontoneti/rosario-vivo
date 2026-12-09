import 'package:rosario_vivo/core/screen_awake.dart';

/// Tela acesa falsa: só lembra o último pedido.
class FakeScreenAwake implements ScreenAwake {
  bool? on;

  @override
  void keepOn(bool value) => on = value;
}
