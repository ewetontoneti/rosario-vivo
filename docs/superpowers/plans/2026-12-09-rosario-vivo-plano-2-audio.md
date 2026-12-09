# Rosário Vivo — Plano 2: áudio do terço — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** O terço reza sozinho em voz (masculina ou feminina, à escolha), avançando as contas com o áudio, com a tela apagada, pelo fone e pela tela de bloqueio, voltando depois de uma ligação, com velocidade ajustável e os modos carro e dormir.

**Architecture:** Os arquivos de áudio já existem em `app/assets/audio/<voz>/<id>.mp3` (gerados por `tool/audio/gerar_voz.py`, um por oração e um por anúncio de mistério). Um **controlador** em Dart percorre a sessão do terço que já existe (`rosarySessionProvider`): toca o arquivo do passo atual, espera uma pausa curta e chama `next()`. Tudo o que é do sistema (tocar, tela de bloqueio, fone, ligação) fica atrás de uma **porta** (`RosaryAudioPort`), com a versão real em just_audio + audio_service + audio_session e uma versão falsa nos testes.

**Tech Stack:** o do Plano 1 + `just_audio`, `audio_service`, `audio_session` (versões que o `flutter pub add` resolver; consultar a documentação no Context7 antes de usar a API).

**Spec:** `C:/appcatolico/docs/superpowers/specs/2026-12-09-rosario-vivo-design.md` (seções 8.2 e 8.6), mais as decisões do dono de 09/12/2026 registradas abaixo.

**Decisões do dono que mudam o design (09/12/2026):**
- A gravação recebida não era um terço (era uma novena de um santuário). O áudio vem de **vozes geradas na ElevenLabs** (plano pago com licença comercial), não de gravação humana. Isso troca, só para o áudio do terço, o "sem IA / nunca voz sintética" do design. A voz robótica do próprio celular continua proibida.
- Duas vozes: **Leo Antonio** (masculina, `leo`) e **Elena Vinter** (feminina, `elena`). A pessoa escolhe.
- O app **avisa** que as vozes são geradas por computador.

## Global Constraints
- Tudo do Plano 1 continua valendo (sem anúncio, sem conta, sem internet para rezar, nenhuma oração paga, textos em `app_pt.arb`, `enableFeedback: false`, letras mínimas).
- Nunca usar a voz sintética do celular (sem `flutter_tts`).
- O áudio vai dentro do app; nada é baixado.
- O texto na tela sempre acompanha o áudio: o passo mostrado é o passo que está tocando.
- **Modo igreja = sem som.** Ligar o modo igreja para o áudio; o botão de tocar some.
- Se o áudio falhar ao iniciar (no `main` ou ao tocar), o app abre e o terço funciona só com texto. Nunca trava.
- Pausas entre orações: 600 ms depois de cada oração; 2 s depois do anúncio de um mistério (tempo de meditar). As pausas escalam com a velocidade (divididas por ela).
- Velocidades: 0,8 / 0,9 / 1,0 / 1,1 / 1,25. Padrão 1,0, voz `leo`, áudio ligado.
- Push no GitHub ao fim de cada tarefa. APK de teste só no fim do plano.
- Na Play Console, o serviço de mídia exige a declaração "serviço em primeiro plano: reprodução de mídia". Fica anotado para o Plano 6 (lançamento), com vídeo mostrando o terço tocando com a tela apagada.

## Review Focus
1. Ligação no meio de uma Ave-Maria: o áudio pausa; ao fim da ligação, continua na mesma oração e não pula conta (Task 3, teste `interruption_pauses_and_resumes_same_step`).
2. Toque na tela para avançar enquanto o áudio toca: avança uma conta só, o áudio recomeça no novo passo e não há avanço dobrado (Task 3, teste `manual_next_while_playing_advances_once`).
3. Ligar o modo igreja com o áudio tocando: o som para na hora (Task 4, teste `church_mode_stops_audio`).
4. Falha do sistema de áudio ao abrir o app: o app abre, o botão de tocar não aparece e o terço anda por toque (Task 2, teste `audio_init_failure_falls_back_to_text`).
5. Fim do terço no modo dormir: o áudio para, nada mais toca e a tela fica escura (Task 5, teste `sleep_mode_stops_at_end_and_stays_dark`).

---

### Task 1 (Tarefa 1): Arquivos de áudio, preferências de voz e velocidade

**Files:**
- Create: `app/lib/features/audio/audio_prefs.dart`, `app/lib/features/audio/clips.dart`
- Modify: `app/pubspec.yaml` (assets `assets/audio/leo/` e `assets/audio/elena/`)
- Test: `app/test/features/audio/clips_test.dart`, `app/test/features/audio/audio_prefs_test.dart`

**Interfaces:**
- Produces:
  - `enum RosaryVoice { leo, elena }`
  - `class AudioPrefs { final bool enabled; final RosaryVoice voice; final double speed; }` com `copyWith`.
  - `const kSpeeds = [0.8, 0.9, 1.0, 1.1, 1.25];`
  - `audioPrefsProvider` (`NotifierProvider<AudioPrefsNotifier, AudioPrefs>`) com `setEnabled(bool)`, `setVoice(RosaryVoice)`, `setSpeed(double)`; grava em `audio.ligado`, `audio.voz`, `audio.velocidade`. Valor gravado inválido → padrão.
  - `String clipAsset(RosaryStep step, RosaryVoice voice)` → `assets/audio/<voz>/<id>.mp3`, em que `id` é `misterio_<conjunto>_<n>` no anúncio e `step.prayerId` nos outros passos.

- [ ] **Step 1: Testes que falham**
  - `every_step_has_a_file`: para cada `RosaryKind`, cada `MysterySet` e as duas vozes, `File('app/' + clipAsset(...))`, ou o caminho relativo usado pelo harness, existe para todos os passos de `buildRosary(kind, set, const RosaryOptions())`.
  - `clip_asset_names`: anúncio do 3º doloroso com `elena` → `assets/audio/elena/misterio_dolorosos_3.mp3`; Ave-Maria com `leo` → `assets/audio/leo/ave_maria.mp3`.
  - `prefs_default_and_persist`: padrão `(enabled: true, voice: leo, speed: 1.0)`; depois de `setVoice(elena)` e `setSpeed(0.9)`, um novo container lê `elena` e `0.9`; `audio.velocidade: 7.0` gravado → `1.0`.
- [ ] **Step 2:** rodar e ver falhar.
- [ ] **Step 3:** implementar e registrar os assets.
- [ ] **Step 4:** `flutter test` todo verde e `flutter analyze` limpo.
- [ ] **Step 5:** commit `feat(audio): arquivos das vozes e preferências` e push. O commit inclui `app/assets/audio/**` e `tool/audio/gerar_voz.py`.

### Task 2 (Tarefa 2): Porta de áudio, versão real e configuração das plataformas

**Files:**
- Create: `app/lib/core/audio_port.dart` (porta + `NoAudioPort`), `app/lib/core/audio_port_real.dart` (just_audio + audio_service + audio_session)
- Modify: `app/lib/main.dart`, `app/android/app/src/main/AndroidManifest.xml`, `app/android/app/src/main/kotlin/**/MainActivity.kt`, `app/ios/Runner/Info.plist`
- Test: `app/test/helpers/fake_audio_port.dart`, `app/test/core/audio_port_test.dart`

**Interfaces:**
- Produces:
  ```dart
  enum AudioCommand { play, pause, next, previous, stop }
  abstract class RosaryAudioPort {
    bool get available;                       // false no NoAudioPort
    /// Toca até o fim. true = terminou; false = parado antes (stopClip).
    Future<bool> playClip(String asset, {required double speed});
    Future<void> stopClip();
    void nowPlaying({required String title, required String subtitle, required bool playing});
    void clearNowPlaying();
    /// Tela de bloqueio, fone, ligação (begin → pause; fim que permite voltar → play), fone desconectado → pause.
    Stream<AudioCommand> get commands;
  }
  final audioPortProvider = Provider<RosaryAudioPort>((_) => const NoAudioPort());
  ```
  - `FakeAudioPort` (testes): grava os assets tocados; `finishClip()` completa o `playClip` atual com true; `emit(AudioCommand)`; `available` configurável.
- [ ] **Step 1: Teste que falha** `audio_init_failure_falls_back_to_text`: com `audioPortProvider` = `NoAudioPort`, abrir o terço → o botão `Key('audio-toggle')` não existe e o toque em `tap-next` avança.
- [ ] **Step 2:** no `main`, `AudioService.init` (canal `app.rosariovivo.audio`, nome "Terço em áudio", `androidStopForegroundOnPause: true`) dentro de `try/catch`; em caso de erro, `NoAudioPort` e `debugPrint`. Sessão de áudio `AudioSessionConfiguration.speech()`. O handler do audio_service repassa play, pause, skipToNext, skipToPrevious e stop para `commands`.
- [ ] **Step 3:** Android: `WAKE_LOCK`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MEDIA_PLAYBACK`; serviço `com.ryanheise.audioservice.AudioService` com `foregroundServiceType="mediaPlayback"`; `MediaButtonReceiver`; `MainActivity` estende `AudioServiceActivity`. iOS: `UIBackgroundModes` → `audio`. Copiar o XML exato da documentação do audio_service (Context7).
- [ ] **Step 4:** `flutter test`, `flutter analyze` e `flutter build apk --debug` passam.
- [ ] **Step 5:** commit `feat(audio): porta de áudio com tela de bloqueio e fone` e push.

### Task 3 (Tarefa 3): Controlador: o terço anda sozinho com a voz

**Files:**
- Create: `app/lib/features/audio/rosary_audio.dart`
- Test: `app/test/features/audio/rosary_audio_test.dart`

**Interfaces:**
- Consumes: `rosarySessionProvider` (`next`, `previous`), `audioPrefsProvider`, `clipAsset`, `audioPortProvider`, `rosaryContentProvider` (título no `nowPlaying`), `stepLabel`.
- Produces:
  - `enum AudioPlayback { idle, playing, paused }`
  - `rosaryAudioProvider` (`NotifierProvider<RosaryAudioController, AudioPlayback>`) com `play()`, `pause()`, `toggle()`, `stop()`.
  - `audioGapsProvider` (`Provider<AudioGaps>`, com `afterPrayer` 600 ms e `afterAnnounce` 2 s; nos testes, `Duration.zero`).
- Regras: o laço toca o passo atual. Se `playClip` devolver true e o estado ainda for `playing` na mesma "rodada", espera a pausa e chama `next()`. Uma mudança de passo feita fora do controlador (toque, voltar, tela de bloqueio) para o clipe e recomeça no passo novo, com um contador de rodada para não avançar duas vezes. No fim do terço vai para `idle` e chama `clearNowPlaying()`. Os comandos da porta mapeiam assim: play→`play()`, pause→`pause()`, next→`session.next()`, previous→`session.previous()`, stop→`stop()`.

- [ ] **Step 1: Testes que falham** (com `FakeAudioPort` e pausas zero):
  - `plays_and_advances`: sessão no índice 0, `play()` → tocou `sinal.mp3`; `finishClip()` → índice 1 e tocou o passo 1.
  - `pause_keeps_step`: `pause()` no meio → `stopClip` chamado, índice igual, estado `paused`; `play()` → toca o mesmo arquivo de novo.
  - `manual_next_while_playing_advances_once`: tocando no índice 5, `session.next()` → índice 6 (não 7), toca o passo 6.
  - `interruption_pauses_and_resumes_same_step`: `emit(pause)` → `paused`, mesmo índice; `emit(play)` → toca o mesmo passo.
  - `finishes_at_end`: sessão no último passo, `finishClip()` → `finished`, estado `idle`, `clearNowPlaying` chamado.
  - `uses_voice_and_speed`: com `elena` e 0.9 → arquivo de `elena`, `speed: 0.9`.
- [ ] **Step 2:** ver falhar. **Step 3:** implementar. **Step 4:** tudo verde e análise limpa.
- [ ] **Step 5:** commit `feat(audio): terço anda sozinho com a voz` e push.

### Task 4 (Tarefa 4): Botões na tela e ajustes de voz

**Files:**
- Modify: `app/lib/features/rosary/prayer_screen.dart`, `app/lib/features/rosary/rosary_options_screen.dart`, `app/lib/features/me/me_screen.dart`, `app/lib/l10n/app_pt.arb`
- Test: `app/test/features/audio/audio_ui_test.dart`

- Tela de oração: botão grande tocar/pausar (`Key('audio-toggle')`, rótulos "Rezar com voz" e "Pausar") entre "Voltar" e "Modo igreja". Some se `!port.available`, se `!prefs.enabled` ou no modo igreja. Ligar o modo igreja chama `stop()`. Fechar a tela de oração **não** para o áudio, porque ele continua em segundo plano; quem para é o botão ou a tela de bloqueio. Ao terminar o terço, a tela de concluído aparece como hoje.
- Ajustes do terço, seção "Voz": interruptor "Rezar com voz"; escolha "Voz masculina (Leo)" / "Voz feminina (Elena)", cada uma com botão "Ouvir" que toca `gloria.mp3` daquela voz; velocidade com as 5 opções ("Mais devagar" … "Mais rápido"); nota fixa: "As vozes são geradas por computador."
- Eu → Créditos: "Vozes do terço: Leo Antonio e Elena Vinter, geradas com ElevenLabs."

- [ ] **Step 1: Testes que falham:** `church_mode_stops_audio` (tocando → toque em "Modo igreja" → `stopClip` chamado, botão some); `toggle_button_plays_and_pauses`; `options_change_voice_and_speed` (escolher Elena e 0,9 → preferências gravadas; "Ouvir" toca `assets/audio/elena/gloria.mp3`); `credits_mention_generated_voices`; letra 2,0 em 360 dp sem estouro na tela de oração com o botão novo.
- [ ] **Step 2–4:** falhar, implementar, tudo verde e análise limpa.
- [ ] **Step 5:** commit `feat(audio): botão de voz, escolha da voz e velocidade` e push.

### Task 5 (Tarefa 5): Modos carro e dormir

**Files:**
- Create: `app/lib/features/rosary/rosary_mode.dart`
- Modify: `app/lib/features/rosary/prayer_screen.dart`, `app/lib/features/rosary/rosary_done_screen.dart`, `app/lib/l10n/app_pt.arb`
- Test: `app/test/features/audio/modes_test.dart`

**Interfaces:**
- Produces: `enum RosaryMode { normal, carro, dormir }` e `rosaryModeProvider` (gravado em `terco.modo`; vale também com o modo igreja desligado). Menu de modos na barra da tela de oração (`Key('mode-menu')`), com Normal, Carro e Dormir. Só aparece com áudio disponível e ligado.
- Carro: liga a voz ao abrir a tela de oração, texto da oração 1,4× maior e tela sempre acesa.
- Dormir: liga a voz ao abrir, fundo preto com brilho baixo (usa o `Dimmer` do Plano 1), não força a tela acesa. No fim, o áudio para e a tela de concluído fica escura.

- [ ] **Step 1: Testes que falham:** `car_mode_autoplays_and_enlarges` (abrir a oração no modo carro → tocou o passo atual, escala 1,4 no texto e `keepOn(true)`); `sleep_mode_stops_at_end_and_stays_dark` (último passo no modo dormir, `finishClip()` → nada mais toca, `dimmed` true na tela de concluído); `mode_persists`.
- [ ] **Step 2–4:** falhar, implementar, tudo verde e análise limpa.
- [ ] **Step 5:** commit `feat(terco): modos carro e dormir` e push.

### Task 6 (Tarefa 6): Revisão, APK e teste no aparelho

- [ ] **Step 1:** revisor novo no ramo inteiro (superpowers:requesting-code-review), corrigir o que for importante.
- [ ] **Step 2:** `flutter build apk --debug` → `C:/appcatolico/apk-teste/Rosario-Vivo-teste-plano-2.apk`.
- [ ] **Step 3:** roteiro para o dono testar no celular: tocar o terço e apagar a tela; pausar pela tela de bloqueio e pelo fone sem fio; receber uma ligação no meio; trocar a voz e a velocidade; modo carro; modo dormir até o fim.
- [ ] **Step 4:** atualizar a memória `catolico-pesquisa.md` e lembrar o dono de **cancelar a assinatura da ElevenLabs** antes da renovação (US$ 6).
