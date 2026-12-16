import 'dart:async';

import 'package:rosario_vivo/features/reminders/notifier_port.dart';
import 'package:timezone/timezone.dart' as tz;

class Scheduled {
  Scheduled(this.id, this.at, this.title, this.body, this.route);
  final int id;
  final tz.TZDateTime at;
  final String title;
  final String body;
  final String route;
}

/// Avisador falso: guarda o que foi agendado.
class FakeNotifier implements NotifierPort {
  FakeNotifier({this.granted = false, this.grantOnRequest = true, this.launch});
  bool granted;

  /// Rota do aviso que "abriu o app".
  String? launch;
  bool grantOnRequest;
  int requests = 0;
  final scheduled = <int, Scheduled>{};
  final cancelled = <int>[];
  final _taps = StreamController<String>.broadcast();

  @override
  Future<bool> requestPermission() async {
    requests++;
    if (grantOnRequest) granted = true;
    return granted;
  }

  @override
  Future<bool> permissionGranted() async => granted;

  @override
  Future<void> cancel(int id) async {
    cancelled.add(id);
    scheduled.remove(id);
  }

  @override
  Future<void> schedule({
    required int id,
    required tz.TZDateTime at,
    required String title,
    required String body,
    required String route,
  }) async => scheduled[id] = Scheduled(id, at, title, body, route);

  @override
  Future<String?> launchRoute() async => launch;

  @override
  Stream<String> get taps => _taps.stream;

  void tap(String route) => _taps.add(route);

  List<Scheduled> inRange(int from) =>
      (scheduled.values.where((s) => s.id >= from && s.id < from + 100).toList()
        ..sort((a, b) => a.at.compareTo(b.at)));
}
