import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Lê um arquivo de texto do app. Nos testes, lê direto do disco (o
/// rootBundle real não termina dentro do relógio falso dos testes de tela).
final assetTextLoaderProvider = Provider<Future<String> Function(String)>(
  (ref) => rootBundle.loadString,
);
