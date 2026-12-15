import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';

/// Músicas suaves (piano) que tocam baixinho sob a voz no modo dormir.
enum SleepTrack { suave1, suave2, suave3 }

String sleepTrackAsset(SleepTrack t) =>
    'assets/musica/suave_${t.index + 1}.mp3';

class SleepMusicPrefs {
  const SleepMusicPrefs({this.enabled = true, this.track = SleepTrack.suave1});

  final bool enabled;
  final SleepTrack track;

  SleepMusicPrefs copyWith({bool? enabled, SleepTrack? track}) =>
      SleepMusicPrefs(
        enabled: enabled ?? this.enabled,
        track: track ?? this.track,
      );
}

const _enabledKey = 'dormir.musica';
const _trackKey = 'dormir.faixa';

class SleepMusicPrefsNotifier extends Notifier<SleepMusicPrefs> {
  @override
  SleepMusicPrefs build() {
    final p = ref.watch(sharedPreferencesProvider);
    final name = p.getString(_trackKey);
    return SleepMusicPrefs(
      enabled: p.getBool(_enabledKey) ?? true,
      track: SleepTrack.values.firstWhere(
        (t) => t.name == name,
        orElse: () => SleepTrack.suave1,
      ),
    );
  }

  void setEnabled(bool v) {
    state = state.copyWith(enabled: v);
    ref.read(sharedPreferencesProvider).setBool(_enabledKey, v);
  }

  void setTrack(SleepTrack t) {
    state = state.copyWith(track: t);
    ref.read(sharedPreferencesProvider).setString(_trackKey, t.name);
  }
}

final sleepMusicPrefsProvider =
    NotifierProvider<SleepMusicPrefsNotifier, SleepMusicPrefs>(
      SleepMusicPrefsNotifier.new,
    );
