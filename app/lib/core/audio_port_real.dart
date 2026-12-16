import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';

import 'audio_port.dart';

/// Áudio de verdade: just_audio toca; audio_service mantém tocando com a
/// tela apagada e liga a tela de bloqueio e o fone; audio_session cuida
/// das ligações e do fone desconectado.
class RealAudioPort extends BaseAudioHandler implements RosaryAudioPort {
  RealAudioPort._();

  /// Pode lançar erro: quem chama cai para [NoAudioPort].
  static Future<RosaryAudioPort> create({required String channelName}) async {
    final session = await AudioSession.instance;
    // Como .speech(), mas o Android abaixa o volume (em vez de pausar) para
    // avisos curtos, como o GPS ou uma notificação.
    await session.configure(
      const AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playback,
        avAudioSessionMode: AVAudioSessionMode.spokenAudio,
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.speech,
          usage: AndroidAudioUsage.media,
        ),
        androidAudioFocusGainType: AndroidAudioFocusGainType.gain,
        androidWillPauseWhenDucked: false,
      ),
    );
    final port = await AudioService.init(
      builder: RealAudioPort._,
      config: AudioServiceConfig(
        androidNotificationChannelId: 'app.rosariovivo.audio',
        androidNotificationChannelName: channelName,
        // Continua em primeiro plano na pausa (ligação): voltar a tocar com
        // a tela apagada não é bloqueado pelo Android 12+.
        androidStopForegroundOnPause: false,
      ),
    );
    port._listen(session);
    return port;
  }

  // As interrupções são tratadas aqui (viram comandos), não pelo player.
  final _player = AudioPlayer(handleInterruptions: false);
  final _music = AudioPlayer(handleInterruptions: false);
  final _commands = StreamController<AudioCommand>.broadcast();
  Completer<bool>? _current;
  static const _musicVolume = 0.26;
  int _musicGen = 0;
  bool _ducked = false;
  bool _pausedByInterruption = false;

  /// O terço está rezando em voz (inclui a pausa curta entre orações).
  bool _active = false;

  void _listen(AudioSession session) {
    _player.processingStateStream.listen(
      (s) {
        if (s == ProcessingState.completed) _finish(true);
      },
      // Erro do player: o trecho termina como "não tocou" e o terço pausa.
      onError: (Object _) => _finish(false),
    );
    _music.playbackEventStream.listen((_) {}, onError: (Object _) {});
    _player.playbackEventStream.listen(
      (_) {},
      onError: (Object _) => _finish(false),
    );
    session.interruptionEventStream.listen((e) {
      if (e.type == AudioInterruptionType.duck) {
        _player.setVolume(e.begin ? 0.3 : 1.0);
        _ducked = e.begin;
        _music.setVolume(e.begin ? _musicVolume / 3 : _musicVolume);
      } else if (e.begin) {
        if (_active) {
          _pausedByInterruption = true;
          _commands.add(AudioCommand.pause);
        }
      } else {
        if (_pausedByInterruption && e.type == AudioInterruptionType.pause) {
          _commands.add(AudioCommand.play);
        }
        _pausedByInterruption = false;
      }
    });
    session.becomingNoisyEventStream.listen(
      (_) => _commands.add(AudioCommand.pause),
    );
  }

  void _finish(bool ended) {
    final c = _current;
    _current = null;
    if (c != null && !c.isCompleted) c.complete(ended);
  }

  @override
  bool get available => true;

  @override
  Future<bool> playClip(String asset, {required double speed}) async {
    _finish(false);
    final c = _current = Completer<bool>();
    try {
      await _player.setAsset(asset);
      await _player.setSpeed(speed);
      // play() volta logo sem tocar quando o sistema nega o áudio (ex.: no
      // meio de uma ligação); aí o trecho termina como "não tocou".
      unawaited(
        _player.play().then((_) {
          if (identical(_current, c) &&
              !_player.playing &&
              _player.processingState != ProcessingState.completed) {
            _finish(false);
          }
        }),
      );
    } catch (_) {
      if (identical(_current, c)) _finish(false);
    }
    return c.future;
  }

  @override
  Future<void> stopClip() async {
    _finish(false);
    await _player.stop();
  }

  @override
  Future<void> startMusic(String asset) async {
    // Um stopMusic (ou outro startMusic) durante os awaits cancela este.
    final gen = ++_musicGen;
    try {
      await _music.setAsset(asset);
      if (gen != _musicGen) return;
      await _music.setLoopMode(LoopMode.one);
      if (gen != _musicGen) return;
      await _music.setVolume(_ducked ? _musicVolume / 3 : _musicVolume);
      if (gen != _musicGen) return;
      unawaited(_music.play().catchError((Object _) {}));
    } catch (_) {
      // A voz nunca para por causa da música.
    }
  }

  @override
  Future<void> stopMusic() async {
    _musicGen++;
    try {
      await _music.stop();
    } catch (_) {}
  }

  @override
  void nowPlaying({
    required String title,
    required String subtitle,
    required bool playing,
  }) {
    _active = playing;
    mediaItem.add(MediaItem(id: 'terco', title: title, album: subtitle));
    playbackState.add(
      PlaybackState(
        controls: [
          MediaControl.skipToPrevious,
          playing ? MediaControl.pause : MediaControl.play,
          MediaControl.skipToNext,
        ],
        androidCompactActionIndices: const [0, 1, 2],
        processingState: AudioProcessingState.ready,
        playing: playing,
      ),
    );
  }

  @override
  void clearNowPlaying() {
    _active = false;
    playbackState.add(
      PlaybackState(processingState: AudioProcessingState.idle),
    );
  }

  @override
  Stream<AudioCommand> get commands => _commands.stream;

  // Tela de bloqueio, notificação e fone.
  @override
  Future<void> play() async => _commands.add(AudioCommand.play);

  @override
  Future<void> pause() async => _commands.add(AudioCommand.pause);

  @override
  Future<void> skipToNext() async => _commands.add(AudioCommand.next);

  @override
  Future<void> skipToPrevious() async => _commands.add(AudioCommand.previous);

  @override
  Future<void> stop() async => _commands.add(AudioCommand.stop);
}
