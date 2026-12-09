import 'package:flutter/painting.dart';

/// Paleta do Rosário Vivo (spec 8.9).
abstract final class RvColors {
  static const azulManto = Color(0xFF1F3A5F);
  static const rosa = Color(0xFFB84A62);
  static const dourado = Color(0xFFD4A64A);
  static const creme = Color(0xFFFBF6EE);

  /// Texto do tema claro (contraste ≥ 7 sobre [creme]).
  static const tinta = Color(0xFF13243B);

  /// Fundo do tema escuro.
  static const noite = Color(0xFF0F1A2B);

  /// Tema sépia.
  static const sepia = Color(0xFFF4ECD8);
  static const sepiaTinta = Color(0xFF3B2F20);
}
