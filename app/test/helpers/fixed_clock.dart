import 'package:rosario_vivo/core/clock.dart';

/// Relógio controlado pelo teste.
class FixedClock implements Clock {
  FixedClock(this.value);
  DateTime value;

  @override
  DateTime now() => value;
}
