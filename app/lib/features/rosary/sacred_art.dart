import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import 'rosary_content.dart';

/// Crédito de uma obra de arte sacra (domínio público).
class ArtCredit {
  const ArtCredit({
    required this.titulo,
    required this.autor,
    required this.ano,
    required this.acervo,
    required this.fonte,
    required this.licenca,
  });

  factory ArtCredit.fromJson(Map<String, dynamic> j) => ArtCredit(
    titulo: j['titulo'] as String,
    autor: j['autor'] as String,
    ano: j['ano'] as String,
    acervo: j['acervo'] as String,
    fonte: j['fonte'] as String,
    licenca: j['licenca'] as String,
  );

  final String titulo;
  final String autor;
  final String ano;
  final String acervo;
  final String fonte;
  final String licenca;
}

/// Caminho da pintura de cada mistério.
String artAsset(MysterySet s, int n) => 'assets/arte/${s.name}_$n.jpg';

/// Chave da obra em creditos.json.
String artKey(MysterySet s, int n) => '${s.name}_$n';

final sacredArtCreditsProvider = FutureProvider<Map<String, ArtCredit>>((
  ref,
) async {
  final raw = await ref.read(assetTextLoaderProvider)(
    'assets/arte/creditos.json',
  );
  final json = jsonDecode(raw) as Map<String, dynamic>;
  return {
    for (final e in json.entries)
      e.key: ArtCredit.fromJson(e.value as Map<String, dynamic>),
  };
});
