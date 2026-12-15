import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pedidos que chegam de fora do app: tela de bloqueio, fone, ligação.
enum AudioCommand { play, pause, next, previous, stop }

/// Tudo o que o terço precisa do sistema de áudio.
abstract class RosaryAudioPort {
  /// false quando o áudio não pôde ser iniciado: o terço fica só no texto.
  bool get available;

  /// Toca até o fim. true = terminou; false = parado antes ([stopClip]).
  Future<bool> playClip(String asset, {required double speed});

  Future<void> stopClip();

  /// Música de fundo, bem baixinho e em repetição. Erros ficam aqui dentro:
  /// a voz nunca para por causa da música.
  Future<void> startMusic(String asset);

  Future<void> stopMusic();

  /// Mostra na tela de bloqueio e na notificação o que está tocando.
  void nowPlaying({
    required String title,
    required String subtitle,
    required bool playing,
  });

  void clearNowPlaying();

  /// Tela de bloqueio, fone e ligações (começo → pause; fim que permite
  /// voltar → play); fone desconectado → pause.
  Stream<AudioCommand> get commands;
}

/// Sem áudio (falhou ao iniciar, ou nos testes que não usam áudio).
class NoAudioPort implements RosaryAudioPort {
  const NoAudioPort();

  @override
  bool get available => false;

  @override
  Future<bool> playClip(String asset, {required double speed}) async => false;

  @override
  Future<void> stopClip() async {}

  @override
  Future<void> startMusic(String asset) async {}

  @override
  Future<void> stopMusic() async {}

  @override
  void nowPlaying({
    required String title,
    required String subtitle,
    required bool playing,
  }) {}

  @override
  void clearNowPlaying() {}

  @override
  Stream<AudioCommand> get commands => const Stream.empty();
}

/// Sobrescrito no main com a porta de verdade.
final audioPortProvider = Provider<RosaryAudioPort>(
  (ref) => const NoAudioPort(),
);
