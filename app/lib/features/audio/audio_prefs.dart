import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';

/// Vozes do terço (geradas na ElevenLabs): masculina (`leo`) e feminina
/// (`elena`); em cada idioma a pasta tem o seu prefixo (es_, en_, ptpt_).
enum RosaryVoice { leo, elena }

/// Velocidades oferecidas.
const kSpeeds = [0.8, 0.9, 1.0, 1.1, 1.25];

class AudioPrefs {
  const AudioPrefs({
    this.enabled = true,
    this.voice = RosaryVoice.leo,
    this.speed = 1.0,
  });

  final bool enabled;
  final RosaryVoice voice;
  final double speed;

  AudioPrefs copyWith({bool? enabled, RosaryVoice? voice, double? speed}) =>
      AudioPrefs(
        enabled: enabled ?? this.enabled,
        voice: voice ?? this.voice,
        speed: speed ?? this.speed,
      );
}

const _enabledKey = 'audio.ligado';
const _voiceKey = 'audio.voz';
const _speedKey = 'audio.velocidade';

class AudioPrefsNotifier extends Notifier<AudioPrefs> {
  @override
  AudioPrefs build() {
    final p = ref.watch(sharedPreferencesProvider);
    final voiceName = p.getString(_voiceKey);
    final speed = p.getDouble(_speedKey);
    return AudioPrefs(
      enabled: p.getBool(_enabledKey) ?? true,
      voice: RosaryVoice.values.firstWhere(
        (v) => v.name == voiceName,
        orElse: () => RosaryVoice.leo,
      ),
      speed: speed != null && kSpeeds.contains(speed) ? speed : 1.0,
    );
  }

  void setEnabled(bool v) {
    state = state.copyWith(enabled: v);
    ref.read(sharedPreferencesProvider).setBool(_enabledKey, v);
  }

  void setVoice(RosaryVoice v) {
    state = state.copyWith(voice: v);
    ref.read(sharedPreferencesProvider).setString(_voiceKey, v.name);
  }

  void setSpeed(double v) {
    if (!kSpeeds.contains(v)) return;
    state = state.copyWith(speed: v);
    ref.read(sharedPreferencesProvider).setDouble(_speedKey, v);
  }
}

final audioPrefsProvider = NotifierProvider<AudioPrefsNotifier, AudioPrefs>(
  AudioPrefsNotifier.new,
);
