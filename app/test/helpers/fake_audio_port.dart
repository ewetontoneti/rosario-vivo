import 'dart:async';

import 'package:rosario_vivo/core/audio_port.dart';

/// Porta de áudio falsa: grava o que tocou e deixa o teste decidir quando
/// cada trecho termina.
class FakeAudioPort implements RosaryAudioPort {
  FakeAudioPort({this.available = true});

  @override
  final bool available;

  final played = <String>[];
  final speeds = <double>[];
  int stops = 0;
  int clears = 0;
  String? title;
  String? subtitle;
  bool? showingPlaying;

  /// Música de fundo tocando agora (null = parada) e todas as que já começaram.
  String? music;
  final musicStarts = <String>[];
  Completer<bool>? _current;
  final _commands = StreamController<AudioCommand>.broadcast();

  bool get isPlaying => _current != null && !_current!.isCompleted;

  @override
  Future<bool> playClip(String asset, {required double speed}) {
    _current?.isCompleted == false ? _current!.complete(false) : null;
    played.add(asset);
    speeds.add(speed);
    return (_current = Completer<bool>()).future;
  }

  /// O trecho atual chega ao fim.
  void finishClip() => _current?.complete(true);

  @override
  Future<void> stopClip() async {
    stops++;
    if (isPlaying) _current!.complete(false);
  }

  @override
  Future<void> startMusic(String asset) async {
    music = asset;
    musicStarts.add(asset);
  }

  @override
  Future<void> stopMusic() async => music = null;

  @override
  void nowPlaying({
    required String title,
    required String subtitle,
    required bool playing,
  }) {
    this.title = title;
    this.subtitle = subtitle;
    showingPlaying = playing;
  }

  @override
  void clearNowPlaying() => clears++;

  @override
  Stream<AudioCommand> get commands => _commands.stream;

  void emit(AudioCommand c) => _commands.add(c);
}
