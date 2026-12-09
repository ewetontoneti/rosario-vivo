import 'dart:async';
import 'dart:ui' show Locale;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/audio_port.dart';
import '../../l10n/app_localizations.dart';
import '../rosary/rosary_content.dart';
import '../rosary/rosary_script.dart';
import '../rosary/rosary_session.dart';
import '../rosary/step_label.dart';
import 'audio_prefs.dart';
import 'clips.dart';

enum AudioPlayback { idle, playing, paused }

/// Pausas entre uma oração e a próxima (divididas pela velocidade).
class AudioGaps {
  const AudioGaps({
    this.afterPrayer = const Duration(milliseconds: 600),
    this.afterAnnounce = const Duration(seconds: 2),
  });

  final Duration afterPrayer;

  /// Depois do anúncio do mistério: tempo de meditar.
  final Duration afterAnnounce;
}

final audioGapsProvider = Provider<AudioGaps>((_) => const AudioGaps());

/// Reza o terço em voz: toca o passo atual, espera a pausa e avança.
class RosaryAudioController extends Notifier<AudioPlayback> {
  /// Cada rodada do laço tem um número; uma rodada velha não avança nada.
  int _round = 0;

  /// Passo que o próprio controlador espera ver na sessão.
  int? _expected;

  @override
  AudioPlayback build() {
    final port = ref.watch(audioPortProvider);
    final sub = port.commands.listen(_onCommand);
    ref.onDispose(sub.cancel);
    ref.listen(rosarySessionProvider, (_, s) {
      // Toque, voltar, recomeçar ou tela de bloqueio mudaram o passo.
      if (state == AudioPlayback.playing && s?.index != _expected) {
        _restart();
      }
    });
    return AudioPlayback.idle;
  }

  RosaryAudioPort get _port => ref.read(audioPortProvider);

  void play() {
    if (state == AudioPlayback.playing) return;
    final s = ref.read(rosarySessionProvider);
    if (!_port.available || !ref.read(audioPrefsProvider).enabled) return;
    if (s == null || s.finished) return;
    state = AudioPlayback.playing;
    unawaited(_run());
  }

  void pause() {
    if (state != AudioPlayback.playing) return;
    state = AudioPlayback.paused;
    _round++;
    unawaited(_port.stopClip());
    final step = ref.read(rosarySessionProvider)?.current;
    if (step != null) _show(step, playing: false);
  }

  void toggle() => state == AudioPlayback.playing ? pause() : play();

  void stop() {
    if (state == AudioPlayback.idle) return;
    state = AudioPlayback.idle;
    _round++;
    unawaited(_port.stopClip());
    _port.clearNowPlaying();
  }

  void _restart() {
    _round++;
    unawaited(_port.stopClip());
    unawaited(_run());
  }

  void _onCommand(AudioCommand c) {
    final session = ref.read(rosarySessionProvider.notifier);
    switch (c) {
      case AudioCommand.play:
        play();
      case AudioCommand.pause:
        pause();
      case AudioCommand.next:
        session.next();
      case AudioCommand.previous:
        session.previous();
      case AudioCommand.stop:
        stop();
    }
  }

  Future<void> _run() async {
    final round = ++_round;
    bool alive() => round == _round && state == AudioPlayback.playing;
    while (true) {
      final s = ref.read(rosarySessionProvider);
      if (s == null || s.finished) {
        stop();
        return;
      }
      final step = s.current!;
      _expected = s.index;
      final prefs = ref.read(audioPrefsProvider);
      _show(step, playing: true);
      final ended = await _port.playClip(
        clipAsset(step, prefs.voice),
        speed: prefs.speed,
      );
      if (!alive()) return;
      if (!ended) {
        // Falhou ao tocar: pausa em vez de pular orações em silêncio.
        pause();
        return;
      }
      final gaps = ref.read(audioGapsProvider);
      final gap = step.announce ? gaps.afterAnnounce : gaps.afterPrayer;
      if (gap > Duration.zero) {
        await Future<void>.delayed(gap * (1 / prefs.speed));
        if (!alive()) return;
      }
      _expected = s.index + 1;
      ref.read(rosarySessionProvider.notifier).next();
    }
  }

  void _show(RosaryStep step, {required bool playing}) {
    final content = ref.read(rosaryContentProvider).value;
    final l = lookupAppLocalizations(const Locale('pt'));
    final title = content == null
        ? ''
        : step.announce
        ? content.mysteries(step.set!)[step.mystery! - 1].title
        : content.prayer(step.prayerId).title;
    _port.nowPlaying(
      title: title,
      subtitle: stepLabel(step, l),
      playing: playing,
    );
  }
}

final rosaryAudioProvider =
    NotifierProvider<RosaryAudioController, AudioPlayback>(
      RosaryAudioController.new,
    );
