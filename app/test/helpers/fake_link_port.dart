import 'package:rosario_vivo/core/link_port.dart';

/// Abridor de links falso: só lembra o que foi pedido.
class FakeLinkPort implements LinkPort {
  final opened = <Uri>[];
  bool result = true;

  @override
  Future<bool> open(Uri uri) async {
    opened.add(uri);
    return result;
  }
}
