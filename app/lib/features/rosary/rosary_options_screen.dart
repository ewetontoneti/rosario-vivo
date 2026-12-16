import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/audio_port.dart';
import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import '../audio/audio_prefs.dart';
import '../audio/clips.dart';
import '../audio/rosary_audio.dart';
import '../audio/sleep_music.dart';
import 'rosary_script.dart';
import 'rosary_session.dart';

/// Ajustes do terço: cada parte liga e desliga.
class RosaryOptionsScreen extends ConsumerWidget {
  const RosaryOptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final o = ref.watch(rosaryOptionsProvider);
    final n = ref.read(rosaryOptionsProvider.notifier);
    RosaryOptions copy({
      bool? oferecimento,
      bool? abertura,
      bool? oMeuJesus,
      bool? agradecimento,
      bool? salveRainha,
    }) => RosaryOptions(
      oferecimento: oferecimento ?? o.oferecimento,
      abertura: abertura ?? o.abertura,
      oMeuJesus: oMeuJesus ?? o.oMeuJesus,
      agradecimento: agradecimento ?? o.agradecimento,
      salveRainha: salveRainha ?? o.salveRainha,
    );
    return Scaffold(
      appBar: AppBar(title: Text(l.rosaryOptionsTitle)),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text(l.optOferecimento),
            value: o.oferecimento,
            onChanged: (v) => n.set(copy(oferecimento: v)),
          ),
          SwitchListTile(
            title: Text(l.optAbertura),
            value: o.abertura,
            onChanged: (v) => n.set(copy(abertura: v)),
          ),
          SwitchListTile(
            title: Text(l.optOMeuJesus),
            value: o.oMeuJesus,
            onChanged: (v) => n.set(copy(oMeuJesus: v)),
          ),
          SwitchListTile(
            title: Text(l.optAgradecimento),
            value: o.agradecimento,
            onChanged: (v) => n.set(copy(agradecimento: v)),
          ),
          SwitchListTile(
            title: Text(l.optSalveRainha),
            value: o.salveRainha,
            onChanged: (v) => n.set(copy(salveRainha: v)),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(l.optAppliesNext),
          ),
          if (ref.watch(audioReadyProvider)) ...[
            const Divider(),
            const _VoiceSection(),
          ],
        ],
      ),
    );
  }
}

/// Voz do terço: ligar, escolher a voz (com amostra) e a velocidade.
class _VoiceSection extends ConsumerWidget {
  const _VoiceSection();

  static String _speedLabel(double v) =>
      '${v == 1.0 ? '1' : v.toString().replaceAll('.', ',')}×';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final p = ref.watch(audioPrefsProvider);
    final n = ref.read(audioPrefsProvider.notifier);
    final text = Theme.of(context).textTheme;
    void preview(RosaryVoice v) {
      ref.read(rosaryAudioProvider.notifier).pause();
      ref
          .read(audioPortProvider)
          .playClip(
            voiceSampleAsset(v, ref.read(appLanguageProvider)),
            speed: p.speed,
          );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text(l.voiceSection, style: text.titleMedium),
        ),
        SwitchListTile(
          title: Text(l.audioEnabled),
          value: p.enabled,
          onChanged: n.setEnabled,
        ),
        RadioGroup<RosaryVoice>(
          groupValue: p.voice,
          onChanged: (v) {
            if (v != null) n.setVoice(v);
          },
          child: Column(
            children: [
              for (final (v, label) in [
                (RosaryVoice.leo, l.voiceMale),
                (RosaryVoice.elena, l.voiceFemale),
              ])
                RadioListTile<RosaryVoice>(
                  value: v,
                  title: Text(label),
                  secondary: IconButton(
                    key: Key('preview-${v.name}'),
                    tooltip: l.voicePreview,
                    icon: const Icon(Icons.play_circle_outline),
                    onPressed: () => preview(v),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text(l.speedTitle, style: text.titleSmall),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final v in kSpeeds)
                ChoiceChip(
                  label: Text(_speedLabel(v)),
                  selected: p.speed == v,
                  onSelected: (_) => n.setSpeed(v),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text(l.speedHint, style: text.bodySmall),
        ),
        const Divider(),
        const _SleepMusicSection(),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(l.voicesGenerated, style: text.bodySmall),
        ),
      ],
    );
  }
}

/// Música suave do modo dormir: ligar e escolher a faixa.
class _SleepMusicSection extends ConsumerWidget {
  const _SleepMusicSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final p = ref.watch(sleepMusicPrefsProvider);
    final n = ref.read(sleepMusicPrefsProvider.notifier);
    final names = {
      SleepTrack.suave1: l.sleepTrack1,
      SleepTrack.suave2: l.sleepTrack2,
      SleepTrack.suave3: l.sleepTrack3,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          title: Text(l.sleepMusicTitle),
          subtitle: Text(l.sleepMusicHint),
          value: p.enabled,
          onChanged: n.setEnabled,
        ),
        RadioGroup<SleepTrack>(
          groupValue: p.track,
          onChanged: (v) {
            if (v != null) n.setTrack(v);
          },
          child: Column(
            children: [
              for (final t in SleepTrack.values)
                RadioListTile<SleepTrack>(
                  value: t,
                  enabled: p.enabled,
                  title: Text(names[t]!),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
