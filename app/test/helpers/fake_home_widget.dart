import 'dart:async';

import 'package:rosario_vivo/features/home_widget/widget_sync.dart';

/// Atalho da tela inicial falso: guarda o que foi gravado.
class FakeHomeWidget implements HomeWidgetPort {
  FakeHomeWidget({this.launch});
  Uri? launch;
  final saved = <String, String>{};
  final saves = <String>[];
  int updates = 0;
  final _clicks = StreamController<Uri?>.broadcast();

  @override
  Future<void> save(String key, String value) async {
    saved[key] = value;
    if (key == 'dias') saves.add(value);
  }

  @override
  Future<void> update() async => updates++;

  @override
  Future<Uri?> initialLaunch() async => launch;

  @override
  Stream<Uri?> get clicks => _clicks.stream;

  void click(Uri uri) => _clicks.add(uri);
}
