import 'dart:math' as math;

import 'package:flutter/painting.dart';

/// Razão de contraste WCAG entre duas cores.
double contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}
