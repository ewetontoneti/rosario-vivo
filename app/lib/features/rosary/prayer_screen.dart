import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/content_error.dart';
import '../../core/audio_port.dart';
import '../../core/brightness_port.dart';
import '../../core/screen_awake.dart';
import '../../l10n/app_localizations.dart';
import '../audio/audio_prefs.dart';
import '../audio/rosary_audio.dart';
import 'beads_view.dart';
import 'church_mode.dart';
import 'mystery_picture.dart';
import 'rosary_content.dart';
import 'rosary_mode.dart';
import 'rosary_session.dart';
import 'step_label.dart';

/// Reza o terço: um toque em qualquer lugar passa para a próxima oração.
class PrayerScreen extends ConsumerStatefulWidget {
  const PrayerScreen({super.key});

  @override
  ConsumerState<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends ConsumerState<PrayerScreen> {
  late final ScreenAwake _awake;
  late final Dimmer _dimmer;
  bool _dimmed = false;

  @override
  void initState() {
    super.initState();
    _awake = ref.read(screenAwakeProvider);
    _dimmer = ref.read(dimmerProvider);
    _applyMode();
    // Carro e dormir já começam rezando em voz.
    if (_mode() != RosaryMode.normal) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !ref.read(churchModeProvider)) {
          ref.read(rosaryAudioProvider.notifier).play();
        }
      });
    }
  }

  /// Igreja e dormir baixam o brilho; dormir deixa a tela apagar.
  /// Carro e dormir só valem quando há voz; sem voz, a tela é a normal.
  RosaryMode _mode() =>
      ref.read(audioPortProvider).available &&
          ref.read(audioPrefsProvider).enabled
      ? ref.read(rosaryModeProvider)
      : RosaryMode.normal;

  void _applyMode() {
    final mode = _mode();
    _awake.keepOn(mode != RosaryMode.dormir);
    _setDim(ref.read(churchModeProvider) || mode == RosaryMode.dormir);
  }

  /// Baixa o brilho; desligar (ou sair da tela) restaura.
  void _setDim(bool on) {
    if (on == _dimmed) return;
    _dimmed = on;
    on ? _dimmer.hold() : _dimmer.release();
  }

  @override
  void dispose() {
    _awake.keepOn(false);
    _setDim(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    ref.listen(churchModeProvider, (_, on) {
      _applyMode();
      // Modo igreja é sem som.
      if (on) ref.read(rosaryAudioProvider.notifier).stop();
    });
    ref.listen(rosaryModeProvider, (_, m) {
      _applyMode();
      if (m != RosaryMode.normal) ref.read(rosaryAudioProvider.notifier).play();
    });
    ref.listen(audioPrefsProvider.select((p) => p.enabled), (_, _) {
      _applyMode();
    });
    final voiceOk =
        ref.watch(audioPortProvider).available &&
        ref.watch(audioPrefsProvider).enabled;
    final mode = voiceOk ? ref.watch(rosaryModeProvider) : RosaryMode.normal;
    final playback = ref.watch(rosaryAudioProvider);
    final showAudio =
        ref.watch(audioPortProvider).available &&
        ref.watch(audioPrefsProvider).enabled &&
        !ref.watch(churchModeProvider);
    // Cores escuras no modo igreja e no modo dormir.
    final churchOn = ref.watch(churchModeProvider);
    final church = churchOn || mode == RosaryMode.dormir;
    final session = ref.watch(rosarySessionProvider);
    final contentAsync = ref.watch(rosaryContentProvider);
    final content = contentAsync.value;
    final step = session?.current;
    if (session == null || step == null || content == null) {
      // Sem terço ou sem os textos: nunca deixa a tela vazia sem saída.
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: l.close,
            icon: const Icon(Icons.close),
            onPressed: () => context.go('/terco'),
          ),
        ),
        body: contentAsync.hasError
            ? ContentError(onRetry: () => ref.invalidate(rosaryContentProvider))
            : const SizedBox.shrink(),
      );
    }
    final n = ref.read(rosarySessionProvider.notifier);
    final base = Theme.of(context).textTheme;
    final text = church
        ? base.apply(
            bodyColor: ChurchColors.text,
            displayColor: ChurchColors.text,
          )
        : base;
    final label = stepLabel(step, l);
    final Widget body;
    if (step.announce) {
      final m = content.mysteries(step.set!)[step.mystery! - 1];
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (mode == RosaryMode.normal && !churchOn)
            MysteryPicture(set: step.set!, number: step.mystery!),
          Text(m.title, style: text.headlineMedium),
          const SizedBox(height: 12),
          Text(m.reference, style: text.titleMedium),
        ],
      );
    } else {
      final p = content.prayer(step.prayerId);
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(p.title, style: text.headlineSmall),
          const SizedBox(height: 16),
          Text(
            p.text,
            style: text.titleLarge?.copyWith(
              height: 1.5,
              color: church ? ChurchColors.text : null,
            ),
          ),
        ],
      );
    }
    return Scaffold(
      backgroundColor: church ? ChurchColors.background : null,
      appBar: AppBar(
        backgroundColor: church ? ChurchColors.background : null,
        foregroundColor: church ? ChurchColors.text : null,
        leading: IconButton(
          tooltip: l.close,
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/terco'),
        ),
        title: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis),
        actions: [
          if (showAudio)
            PopupMenuButton<RosaryMode>(
              key: const Key('mode-menu'),
              tooltip: l.modeMenu,
              icon: const Icon(Icons.more_vert),
              initialValue: mode,
              onSelected: ref.read(rosaryModeProvider.notifier).set,
              itemBuilder: (_) => [
                for (final (m, label) in [
                  (RosaryMode.normal, l.modeNormal),
                  (RosaryMode.carro, l.modeCar),
                  (RosaryMode.dormir, l.modeSleep),
                ])
                  PopupMenuItem(value: m, child: Text(label)),
              ],
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Semantics(
                label: l.tapForNext,
                button: true,
                onTap: n.next,
                child: GestureDetector(
                  key: const Key('tap-next'),
                  behavior: HitTestBehavior.opaque,
                  onTap: n.next,
                  child: SingleChildScrollView(
                    key: const Key('prayer-scroll'),
                    padding: const EdgeInsets.all(24),
                    child: SizedBox(
                      width: double.infinity,
                      child: mode == RosaryMode.carro
                          ? MediaQuery(
                              data: MediaQuery.of(context).copyWith(
                                textScaler: TextScaler.linear(
                                  MediaQuery.textScalerOf(context).scale(1) *
                                      1.4,
                                ),
                              ),
                              child: body,
                            )
                          : body,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: BeadsView(step: step, muted: church),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              // Letra grande: os botões descem para uma segunda linha.
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 12,
                runSpacing: 8,
                children: [
                  Tooltip(
                    message: l.backOnePrayer,
                    child: OutlinedButton.icon(
                      onPressed: session.index == 0 ? null : n.previous,
                      icon: const Icon(Icons.arrow_back),
                      label: Text(l.back),
                    ),
                  ),
                  if (showAudio)
                    FilledButton.icon(
                      key: const Key('audio-toggle'),
                      onPressed: ref.read(rosaryAudioProvider.notifier).toggle,
                      icon: Icon(
                        playback == AudioPlayback.playing
                            ? Icons.pause
                            : Icons.play_arrow,
                      ),
                      label: Text(
                        playback == AudioPlayback.playing
                            ? l.audioPause
                            : l.audioPlay,
                      ),
                    ),
                  TextButton.icon(
                    style: church
                        ? TextButton.styleFrom(
                            foregroundColor: ChurchColors.text,
                          )
                        : null,
                    onPressed: ref.read(churchModeProvider.notifier).toggle,
                    icon: Icon(
                      churchOn ? Icons.dark_mode : Icons.dark_mode_outlined,
                    ),
                    label: Text(l.churchMode),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
