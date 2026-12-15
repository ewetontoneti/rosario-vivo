# Rosário Vivo — Plano 5B (tudo liberado, só a oferta, e os últimos extras) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Tirar a assinatura "Apoiador" (tudo fica grátis para todos, só a oferta avulsa continua) e entregar os três recursos que faltam: arte sacra nos 20 mistérios, música suave no modo dormir e o atalho do terço na tela inicial do Android.

**Architecture:** A pasta `lib/features/supporter/` vira `lib/features/offering/`, só com a oferta avulsa (porta da loja com `tips()`/`buyTip()`, RevenueCat para produtos de consumo, convite semanal no fim do terço). Imagens e músicas são arquivos do app (`assets/arte/`, `assets/musica/`) com créditos; a tela de oração ganha `MysteryPicture`. A música é um segundo player na porta de áudio, ligado por uma regra única no `RosaryAudioController`. O atalho usa o pacote `home_widget`: o Dart grava os próximos 7 dias e um `AppWidgetProvider` em Kotlin escolhe o dia de hoje.

**Tech Stack:** Flutter 3.44.6, Riverpod 3, go_router, just_audio/audio_service, shared_preferences, purchases_flutter ^12.1.0, `home_widget` (versão estável atual), Kotlin.

**Spec:** `docs/superpowers/specs/2026-12-09-rosario-vivo-design.md` — com a **mudança decidida pelo dono em 15/12/2026**: não há mais assinatura Apoiador; todos os recursos são grátis; a receita vem só da oferta avulsa (R$ 5, R$ 10, R$ 20, R$ 50), que pode ser feita quantas vezes a pessoa quiser. A Task 1 registra essa mudança no spec.

## Global Constraints

- App em `C:\appcatolico\app`; ramo `plano-5b` (de `plano-5`, 4ca29d4). Commits terminam com `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.
- PC com pouca memória: testes sempre `flutter test --concurrency=1 <arquivos>`; nunca dois comandos `flutter` ao mesmo tempo.
- Todo texto visível em português do Brasil, em `lib/l10n/app_pt.arb` (rodar `flutter gen-l10n` depois).
- Nada trancado: nenhum cadeado, nenhum portão, nenhum teste grátis, nenhuma assinatura no app.
- Oferta: produtos `oferta_5`, `oferta_10`, `oferta_20`, `oferta_50`, de consumo (compráveis várias vezes). Não dá nada em troca, só agradece. Convite fora da tela da oferta: só o cartão no fim do terço, pela regra do `OfferThrottle` (nunca na 1ª semana; no máximo 1 vez a cada 7 dias), nunca no modo igreja nem no dormir.
- Arte sacra: pinturas antigas em domínio público, sem violência explícita nem nudez. Música: gravações CC0 ou domínio público (gravação e composição), créditos guardados.
- iPhone: o atalho da tela inicial fica para o Plano 6 (precisa de alvo de extensão no Xcode); o código Dart do atalho só age no Android.
- `flutter analyze` sem avisos e `dart format` limpo ao fim de cada tarefa.

## Review Focus

1. Quem tinha escolhido uma cor de destaque antes (chave `tela.cor`) continua vendo a cor escolhida, agora sem depender de apoio (Task 1 testa `cor_escolhida_vale_para_todos`).
2. Loja fora do ar na tela da oferta → mensagem clara e botão "Tentar de novo", nunca tela vazia (Task 1 mantém/ajusta o teste existente).
3. Ligação ou fone desconectado no modo dormir → voz e música param juntas e voltam juntas (Task 5 testa `music_segue_pause_e_play`).
4. Letra grande (escala 2.0) no anúncio do mistério com pintura → sem estouro de layout (Task 3 testa `mystery_picture_letra_grande`).
5. Atalho com o app sem abrir há mais de 7 dias → mostra o mistério pelo dia da semana, nunca fica vazio (Task 6: fallback no Kotlin + teste `widget_days_sete_dias`).

---

### Task 1: Tudo liberado, só a oferta avulsa

**Files:**
- Move: `app/lib/features/supporter/` → `app/lib/features/offering/`; `app/test/features/supporter/` → `app/test/features/offering/`
- Delete: `supporter_screen.dart`, `supporter_gate.dart`, `trial_reminder.dart`, `supporter.dart` (o que restar útil — `TipAmount`, `TipOffer`, `PurchaseOutcome` — vai para `offering/offering.dart`), testes `supporter_screen_test.dart`, `trial_reminder_test.dart`, `unlock_flow_test.dart` (e partes de `supporter_test.dart` sobre assinatura)
- Rename: `supporter_invite_card.dart` → `offering_invite_card.dart` (`OfferingInviteCard`); `supporter_providers.dart` → `offering_providers.dart`
- Modify: `billing_port.dart`, `revenuecat_billing.dart`, `tip_screen.dart`, `offer_throttle.dart` (só mover)
- Modify: `app/lib/app.dart` (tirar aviso do teste grátis e o filtro de cor), `app/lib/core/router.dart` (tirar `/eu/apoiador`), `me_screen.dart`, `today_screen.dart`, `month_screen.dart`, `life_plan_screen.dart`, `rosary_done_screen.dart`, `app/lib/l10n/app_pt.arb` (apagar chaves sem uso)
- Modify: `test/helpers/app_harness.dart`, `test/helpers/fake_billing.dart`, `test/features/life_plan/life_plan_test.dart`, `test/features/liturgy/month_screen_test.dart`, `test/features/me/accent_test.dart`
- Modify: `docs/superpowers/specs/2026-12-09-rosario-vivo-design.md` (nota da mudança nas seções 7 e 8.10)

**Interfaces:**
- Produces: `enum TipAmount { five('oferta_5'), ten('oferta_10'), twenty('oferta_20'), fifty('oferta_50') }`; `abstract class BillingPort { Future<List<TipOffer>> tips(); Future<PurchaseOutcome> buyTip(TipAmount amount); }` (sem `status/changes/offers/buy/restore`); `NoStoreBilling`, `RevenueCatBilling` (configura RevenueCat e só busca/compra os produtos `nonSubscription`), `DebugSupporterBilling` apagado; `billingProvider` em `offering_providers.dart`; `FakeBilling` só com tips; parâmetro `billing` de `pumpApp` mantido.
- Removed (ninguém mais pode usar): `isSupporterProvider`, `supporterProvider`, `SupporterExtra`, `ensureSupporter`, `SupporterLock`, rota `/eu/apoiador`, notificação 3900.

- [ ] **Step 1: Ajustar/escrever os testes primeiro.**
  - `accent_test.dart` → `cor_escolhida_vale_para_todos`: escolher "Verde" sem nenhuma compra → tema usa o acento verde; `tela.cor` gravado.
  - `month_screen_test.dart` → `mes_inteiro_aberto_para_todos`: Hoje → "Ver o mês inteiro" abre `/hoje/mes/...` direto, sem cadeado (`find.byIcon(Icons.lock_outline)` vazio).
  - `life_plan_test.dart` → `plano_de_vida_aberto_para_todos`: Eu → "Plano de Vida" abre a tela direto.
  - `offering/tip_screen_test.dart` (novo ou ajustado): 4 valores na ordem 5, 10, 20, 50 com os preços do `FakeBilling`; comprar → mensagem de agradecimento (`tipThanks`); loja vazia → `storeUnavailable` + botão "Tentar de novo"; texto de cima é `tipIntro`.
  - `offering/offering_invite_test.dart`: no fim do terço, depois de 7 dias de uso, aparece o cartão com `offeringInviteTitle`; o botão leva a `/eu/oferta`; não aparece de novo antes de 7 dias; nunca no modo igreja/dormir.
  - `me_screen` (no teste existente da aba Eu ou novo): não existe "Seja Apoiador"; existe "Fazer uma oferta"; não há nenhum `Icons.lock_outline` na aba.
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Implementar.** Textos novos/ajustados: `tipTitle` "Fazer uma oferta"; `tipIntro` "O Rosário Vivo é grátis, sem anúncio e sem cadastro, para todos. Se ele te ajuda a rezar, você pode ajudar com uma oferta, do valor que quiser, quantas vezes quiser."; `offeringInviteTitle` "O Rosário Vivo te ajudou hoje?"; `offeringInviteBody` "Ele é grátis e sem anúncio. Uma oferta ajuda a mantê-lo assim."; `offeringInviteOpen` "Fazer uma oferta". Manter na tela da oferta os links de Termos e Privacidade (`kSiteUrl`). Apagar do arb as chaves do Apoiador que ficarem sem uso. Na aba Eu, "Fazer uma oferta" fica onde estava "Seja Apoiador", com ícone `Icons.volunteer_activism`.
- [ ] **Step 4: Registrar a mudança no spec** (seções 7 e 8.10: "Decisão do dono em 15/12/2026: sem assinatura; tudo grátis; só oferta avulsa de R$ 5, 10, 20 e 50, repetível").
- [ ] **Step 5: Rodar a suíte toda em duas metades** (`flutter test --concurrency=1 test/core test/features/audio test/features/liturgy test/features/life_plan test/features/me` e depois o resto) e `flutter analyze` → tudo passa, nenhum `supporter`/`apoiador` sobrando em `lib/` (`grep -rni "supporter\|apoiador" lib` vazio, exceto textos legítimos da oferta se houver).
- [ ] **Step 6: Commit** `feat: tudo liberado para todos; fica só a oferta avulsa`.

### Task 2: Pinturas em domínio público (arquivos e créditos)

**Files:**
- Create: `app/assets/arte/{gozosos,luminosos,dolorosos,gloriosos}_{1..5}.jpg`, `app/assets/arte/creditos.json`
- Create: `apk-teste/pinturas.html` (para o dono ver; fora do app)
- Modify: `app/pubspec.yaml` (assets: `- assets/arte/`)
- Test: `app/test/features/rosary/sacred_art_assets_test.dart`

**Interfaces:**
- Produces: `assets/arte/<MysterySet.name>_<n>.jpg`; `creditos.json` = `{"<set>_<n>": {"titulo","autor","ano","acervo","fonte","licenca"}}` (Strings; `licenca` = `"Domínio público"`).

- [ ] **Step 1: Teste**: lê `assets/arte/creditos.json` do disco; exatamente 20 chaves (`MysterySet.values` × 1..5); 6 campos não vazios; `fonte` começa com `https://commons.wikimedia.org/`; cada `.jpg` existe e tem ≤ 250 KB.
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Buscar no Wikimedia Commons** (API `https://commons.wikimedia.org/w/api.php`, User-Agent genérico `RosarioVivoBuild/1.0`, sem dados pessoais), só arquivos marcados `PD-old`/`PD-Art` (autor morto há mais de 100 anos). Sugestões — trocar por obra antiga equivalente se faltar resolução ou se a cena for violenta/com nudez:
  - Gozosos: 1 Anunciação (Fra Angelico, Prado); 2 Visitação (Carl Bloch); 3 Nascimento (Gerard van Honthorst, Adoração dos pastores); 4 Apresentação (Fra Bartolomeo ou Giotto); 5 Encontro no Templo (Carl Bloch).
  - Luminosos: 1 Batismo (Piero della Francesca); 2 Bodas de Caná (Carl Bloch); 3 Anúncio do Reino (Carl Bloch, Sermão da Montanha); 4 Transfiguração (Rafael); 5 Eucaristia (Juan de Juanes, Última Ceia).
  - Dolorosos: 1 Agonia no Horto (Carl Bloch); 2 Flagelação (versão sóbria); 3 Coroação de espinhos (versão sóbria); 4 Carregando a Cruz (El Greco); 5 Crucifixão (Velázquez).
  - Gloriosos: 1 Ressurreição (Carl Bloch); 2 Ascensão (Garofalo ou Copley); 3 Pentecostes (El Greco); 4 Assunção (Murillo ou Ticiano); 5 Coroação de Maria (Velázquez).
- [ ] **Step 4: Preparar**: no máximo 1000 px no lado maior, JPEG ~80, ≤ 250 KB (Pillow ou ImageMagick; baixar numa pasta própria vazia e rodar o script de fora dela). Preencher `creditos.json`. Gerar `apk-teste/pinturas.html` com as 20 imagens (`../app/assets/arte/...`), o título do mistério e o crédito.
- [ ] **Step 5: Teste** → PASS. **Step 6: Commit** `feat(arte): 20 pinturas em domínio público e créditos`.

### Task 3: Imagem do mistério na tela de oração

**Files:**
- Create: `app/lib/features/rosary/sacred_art.dart`, `app/lib/features/rosary/mystery_picture.dart`
- Modify: `app/lib/features/rosary/prayer_screen.dart` (ramo `step.announce`, acima do título), `app/lib/l10n/app_pt.arb`
- Test: `app/test/features/rosary/mystery_picture_test.dart`

**Interfaces:**
- Consumes: arquivos da Task 2; `assetTextLoaderProvider`; `rosaryModeProvider`; `churchModeProvider`.
- Produces: `class ArtCredit {titulo, autor, ano, acervo, fonte, licenca}`; `sacredArtCreditsProvider = FutureProvider<Map<String, ArtCredit>>`; `String artAsset(MysterySet s, int n)` → `'assets/arte/${s.name}_$n.jpg'`; `class MysteryPicture extends ConsumerWidget { const MysteryPicture({required this.set, required this.number}); }`.

- [ ] **Step 1: Testes** (`mystery_picture_test.dart`, com o harness existente):
  - `mostra_pintura_e_credito`: anúncio do 1º gozoso → `Image` com `AssetImage('assets/arte/gozosos_1.jpg')` e o texto `"<autor>, <ano>"`.
  - `escondida_no_modo_igreja_dormir_e_carro`: igreja ligado (e, em outros casos, dormir/carro com voz) → sem pintura.
  - `mystery_picture_letra_grande`: `textScaler` 2.0, tela 360×640 → sem exceção de overflow.
  - `pintura_com_erro_mostra_vinheta`: `errorBuilder` acionado → aparece `Key('mystery-vignette')`.
  - `tocar_pintura_abre_tela_cheia`: toque abre diálogo com a imagem inteira, título da obra, autor e "Domínio público".
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Implementar.** Pintura com `fit: BoxFit.contain`, altura máxima 40% da tela, `semanticLabel` = título da obra, crédito em `bodySmall` embaixo. Só aparece com `mode == RosaryMode.normal` e modo igreja desligado. Vinheta (só se a pintura falhar): `Container` 16:9, cantos 16, gradiente e ícone branco 56 px, `ExcludeSemantics` — gozosos `#3D6A9E` `Icons.star_rounded`; luminosos `#9A6B12` `Icons.wb_sunny_rounded`; dolorosos `#6B3F7A` `Icons.favorite_rounded`; gloriosos `#8A6A1C` `Icons.auto_awesome`. Texto novo: `publicDomain` "Domínio público".
- [ ] **Step 4: Rodar os testes novos + `test/features/rosary/`** → PASS. **Step 5: Commit** `feat(terco): arte sacra em cada mistério`.

### Task 4: Músicas para dormir (arquivos e créditos)

**Files:**
- Create: `app/assets/musica/suave_1.mp3`, `suave_2.mp3`, `suave_3.mp3`, `app/assets/musica/CREDITOS.md`
- Modify: `app/pubspec.yaml` (assets: `- assets/musica/`)
- Test: `app/test/features/audio/sleep_music_assets_test.dart`

**Interfaces:**
- Produces: os três arquivos; `CREDITOS.md` com, para cada um: obra, compositor, intérprete, fonte (URL), licença (CC0 ou Domínio público, da gravação e da composição).

- [ ] **Step 1: Teste**: os 3 mp3 existem, cada um entre 200 KB e 3 MB; `CREDITOS.md` cita os 3 nomes e só as licenças "CC0" ou "Domínio público".
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Buscar** no Wikimedia Commons (gravações do Musopen em domínio público/CC0) ou no Musopen. Instrumental, calmo, sem voz, sem mudanças bruscas de volume: piano ou cordas (ex.: Bach "Air" da Suíte nº 3; Satie Gymnopédie nº 1; Bach Prelúdio em Dó BWV 846; Debussy "Clair de lune"). Recusar CC-BY/CC-BY-SA ou licença sem prova. ffmpeg: mp3 mono 96 kbps, cortar silêncio do começo/fim, fade de 2 s nas pontas para repetir sem tranco.
- [ ] **Step 4: Teste** → PASS. **Step 5: Commit** `feat(dormir): três músicas suaves em domínio público`.

### Task 5: Música no modo dormir

**Files:**
- Create: `app/lib/features/audio/sleep_music.dart`
- Modify: `app/lib/core/audio_port.dart`, `app/lib/core/audio_port_real.dart`, `app/test/helpers/fake_audio_port.dart`, `app/lib/features/audio/rosary_audio.dart`, `app/lib/features/rosary/rosary_options_screen.dart` (seção de voz, depois da velocidade), `app/lib/l10n/app_pt.arb`, `app/lib/main.dart` (registrar `CREDITOS.md` no `LicenseRegistry`)
- Test: `app/test/features/audio/sleep_music_test.dart`

**Interfaces:**
- Consumes: arquivos da Task 4; `rosaryModeProvider`; `churchModeProvider`.
- Produces: em `RosaryAudioPort`: `Future<void> startMusic(String asset)` (repetição, volume 0.18) e `Future<void> stopMusic()`; `NoAudioPort` não faz nada; `FakeAudioPort` ganha `String? music` (null = parada) e `List<String> musicStarts`. `enum SleepTrack { suave1, suave2, suave3 }`; `String sleepTrackAsset(SleepTrack t)` → `'assets/musica/suave_${t.index + 1}.mp3'`; `class SleepMusicPrefs {bool enabled = true; SleepTrack track = SleepTrack.suave1}`; `sleepMusicPrefsProvider` (chaves `dormir.musica`, `dormir.faixa`; `setEnabled(bool)`, `setTrack(SleepTrack)`). Regra única no `RosaryAudioController`: música toca ⇔ `state == playing` && modo `dormir` && `prefs.enabled` && modo igreja desligado; `_syncMusic()` chamado em play/pause/stop e por `ref.listen` de modo, igreja e preferências; só chama a porta quando o desejado muda.

- [ ] **Step 1: Testes** (`sleep_music_test.dart`):
  - `no_dormir_toca_musica`: modo dormir, `play()` → `port.music == 'assets/musica/suave_1.mp3'`.
  - `modo_normal_sem_musica`: modo normal tocando → `null`.
  - `music_segue_pause_e_play`: com música → `pause()` → `null`; `play()` → volta; `emit(AudioCommand.pause)` → `null`.
  - `fim_do_terco_para_musica`: sessão termina → `null`.
  - `trocar_faixa_tocando`: `setTrack(suave2)` → `musicStarts.last` é `suave_2.mp3`.
  - `desligar_musica_nos_ajustes`: `setEnabled(false)` → `null`.
  - `igreja_para_musica`: ligar modo igreja tocando → `null`.
  - Tela de opções `opcao_musica`: interruptor "Música para dormir" e as 3 faixas (`RadioListTile`); faixas desabilitadas quando o interruptor está desligado.
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Implementar.** `RealAudioPort`: segundo `AudioPlayer(handleInterruptions: false)`, `LoopMode.one`, volume 0.18; erro do player de música é engolido (a voz nunca para por causa da música). Textos: `sleepMusicTitle` "Música para dormir"; `sleepMusicHint` "Toca baixinho por baixo da voz, só no modo dormir."; `sleepTrack1..3` com o nome real de cada obra (de `CREDITOS.md`).
- [ ] **Step 4: Rodar** `sleep_music_test.dart` + `test/features/audio/` + `test/features/rosary/rosary_options_test.dart` + `test/core/audio_port_test.dart` → PASS. **Step 5: Commit** `feat(dormir): música suave no modo dormir`.

### Task 6: Atalho do terço na tela inicial (Android)

**Files:**
- Modify: `app/pubspec.yaml` (`home_widget`)
- Create: `app/lib/features/home_widget/widget_sync.dart`
- Modify: `app/lib/app.dart` (sincronizar ao abrir e quando muda o dia; tratar o toque)
- Create: `app/android/app/src/main/kotlin/app/rosariovivo/TercoWidgetProvider.kt`, `res/layout/terco_widget.xml`, `res/xml/terco_widget_info.xml`
- Modify: `app/android/app/src/main/AndroidManifest.xml` (receiver), `res/values/strings.xml` (criar se faltar)
- Test: `app/test/features/home_widget/widget_sync_test.dart`

**Interfaces:**
- Consumes: `mysteryOfDay(DateTime)` (rosary_script.dart), `RosaryContent.setTitle`, `liturgicalDayProvider(String dayKey)` → `LiturgicalDay.main.color` (`LitColor`), `currentDayProvider`.
- Produces: `class WidgetDay {String date /*yyyy-MM-dd*/; String title; String color /*#RRGGBB*/}` + `toJson()`; `List<WidgetDay> widgetDays(DateTime from, RosaryContent c, LitColor? Function(DateTime) colorOf)` → 7 dias; cores: green `#2E7D4F`, white `#C9A227`, red `#B3261E`, purple `#6B3F7A`, rose `#C27C8E`, desconhecida `#1F3A5F`. `abstract class HomeWidgetPort { Future<void> save(String key, String value); Future<void> update(); Future<Uri?> initialLaunch(); Stream<Uri?> get clicks; }`; `homeWidgetPortProvider` (real com `home_widget` só no Android; senão uma que não faz nada; testes usam fake). Chave gravada: `dias` (JSON). `update()` usa `qualifiedAndroidName: 'app.rosariovivo.TercoWidgetProvider'`. Toque `rosariovivo://terco` → `go('/terco')`.

- [ ] **Step 1: Testes** (`widget_sync_test.dart`):
  - `widget_days_sete_dias`: a partir de 2026-12-14 (segunda) → 7 itens, datas consecutivas, 1º `title` = título dos Gozosos, cor `#6B3F7A` (Advento).
  - `sincroniza_ao_abrir`: abrir o app → `save('dias', …)` e `update()`.
  - `sincroniza_quando_muda_o_dia`: avançar `currentDayProvider` → novo `save('dias', …)` começando no novo dia.
  - `toque_abre_terco`: emitir `rosariovivo://terco` (no início e com o app aberto) → rota `/terco`.
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Implementar o Dart.**
- [ ] **Step 4: Implementar o Android.** `TercoWidgetProvider : HomeWidgetProvider`: lê `dias`, acha hoje (`LocalDate.now()` em `yyyy-MM-dd`); se não achar, usa o dia da semana (seg/sáb Gozosos, ter/sex Dolorosos, qua/dom Gloriosos, qui Luminosos) com cor `#1F3A5F`. Mostra "Hoje" + título do mistério + faixa na cor do dia; toque `HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java, Uri.parse("rosariovivo://terco"))`. `terco_widget_info.xml`: `minWidth 180dp`, `minHeight 70dp`, `updatePeriodMillis 3600000`, `resizeMode horizontal|vertical`, `widgetCategory home_screen`, `initialLayout @layout/terco_widget`, `description @string/terco_widget_desc` ("Mistério do dia"). Texto em `sp`, contraste AA.
- [ ] **Step 5: Rodar os testes Dart** → PASS; `flutter analyze`; uma compilação de conferência `flutter build apk --debug` (não é para o dono; só confere o Kotlin) → sucesso.
- [ ] **Step 6: Commit** `feat(atalho): mistério do dia na tela inicial do Android`.

### Task 7: Oferta mais fácil de achar (pedido do dono em 15/12)

**Files:**
- Modify: `app/lib/features/rosary/rosary_done_screen.dart` (link fixo)
- Modify: `app/lib/features/offering/offering_invite_card.dart` e `offer_throttle.dart` (datas especiais)
- Create: `app/lib/features/offering/special_days.dart`
- Modify: `app/lib/features/novenas/` (tela de conclusão da novena: mostrar o mesmo cartão de convite)
- Modify: `app/lib/features/shell/` e `app/lib/core/router.dart` (5ª aba "Ofertar"); `app/lib/features/me/me_screen.dart` (tirar o item da oferta, que passa a ter aba própria)
- Modify: `app/lib/l10n/app_pt.arb`
- Test: `app/test/features/offering/offering_reach_test.dart`

**Interfaces:**
- Consumes: `OfferThrottle` (`canShowPassive()`, `markShown()`), `OfferingInviteCard`, `easter(int year)` ou equivalente já existente em `lib/features/liturgy/dates.dart`, `clockProvider`.
- Produces: `bool isSpecialOfferDay(DateTime day)` — true em: 24 e 25/12; de Domingo de Ramos até Domingo de Páscoa; 12/10 (Nossa Senhora Aparecida); 1º/01 (Santa Maria, Mãe de Deus). `String? specialOfferMessage(DateTime day, AppLocalizations l)` → título do convite do dia especial ou null.

- [ ] **Step 1: Testes** (`offering_reach_test.dart`):
  - `link_fixo_no_fim_do_terco`: ao terminar o terço (mesmo na 1ª semana e sem o cartão), aparece um `TextButton` com `offeringLink` ("💛 Fazer uma oferta") que leva a `/ofertar`; no modo igreja/dormir ele também não aparece.
  - `datas_especiais`: `isSpecialOfferDay` true em 2026-12-25, 2027-03-21 (Domingo de Ramos 2027) a 2027-03-28 (Páscoa 2027), 2027-10-12, 2027-01-01; false em 2026-12-15.
  - `convite_de_natal`: em 25/12, depois da 1ª semana de uso, o cartão usa o título `offeringInviteChristmas`; continua valendo no máximo 1 vez a cada 7 dias.
  - `convite_no_fim_da_novena`: ao concluir o último dia de uma novena, aparece o cartão de convite (mesma regra do `OfferThrottle`).
  - `aba_ofertar`: a barra de baixo tem 5 abas na ordem Hoje, Terço, Orações, Ofertar, Eu; a aba "Ofertar" (ícone `Icons.volunteer_activism_outlined`/`Icons.volunteer_activism`, rótulo `tabOffering` "Ofertar") mostra a tela da oferta (rota `/ofertar`, mesmo conteúdo de `TipScreen`, sem botão de voltar); `/eu/oferta` redireciona para `/ofertar`; a aba Eu não tem mais o item "Fazer uma oferta". Com letra grande (escala 2.0) a barra não estoura.
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Implementar.** Textos: `offeringLink` "💛 Fazer uma oferta"; `offeringInviteChristmas` "Feliz e santo Natal! O Rosário Vivo te acompanhou este ano?"; `offeringInviteEaster` "Feliz Páscoa! O Rosário Vivo te ajudou nesta Semana Santa?"; `offeringInviteAparecida` "Nossa Senhora Aparecida, rogai por nós! Quer ajudar o Rosário Vivo?"; `offeringInviteNewYear` "Feliz Ano Novo com Maria! Quer ajudar o Rosário Vivo?"; `offeringInviteNovena` "Novena concluída! O Rosário Vivo te ajudou nesses nove dias?". O corpo e o botão do cartão continuam os mesmos.
- [ ] **Step 4: Rodar os testes novos + `test/features/offering/` + `test/features/rosary/` + `test/features/novenas/` + `test/features/me/`** → PASS. **Step 5: Commit** `feat(oferta): aba Ofertar, link fixo e datas especiais`.

### Task 8: Mais lugares e datas para a oferta, sem incomodar (pedido do dono em 15/12)

**Files:**
- Modify: `app/lib/features/offering/special_days.dart` (novas datas e dias de silêncio)
- Create: `app/lib/features/offering/milestones.dart`
- Modify: `app/lib/features/rosary/rosary_done_screen.dart` (cartão de conquista; convite no fim do rosário completo)
- Modify: `app/lib/features/liturgy/day_screen.dart` (link pequeno no pé das leituras)
- Modify: `app/lib/features/me/me_screen.dart` ("Compartilhar o Rosário Vivo", "Avaliar o app")
- Create: `app/lib/features/offering/review_prompt.dart`
- Modify: `app/pubspec.yaml` (`share_plus`, `in_app_review`), `app/lib/l10n/app_pt.arb`
- Test: `app/test/features/offering/offering_more_test.dart`

**Interfaces:**
- Consumes: Task 7 (`isSpecialOfferDay`, `specialOfferMessage`, `OfferingInviteCard`, `offeringLink`, rota `/ofertar`); `OfferThrottle` (inclui a data do 1º uso `offer.firstSeenAt`); registro do Plano de Vida (`vida.dias`, lib/features/life_plan/prayer_log.dart); `RosaryKind.rosarioCompleto`; `easter(year)` em liturgy/dates.dart; `kSiteUrl`.
- Produces:
  - `bool isSilentDay(DateTime day)` — Quarta-feira de Cinzas, Sexta-feira Santa, Sábado Santo e 2/11. Em dia de silêncio: nenhum cartão de convite, nenhum link de oferta (fim do terço, fim das leituras), nenhum cartão de conquista com link e nenhum pedido de avaliação.
  - Novas datas em `specialOfferMessage` (prioridade: dia específico > fim de novena > período): 7/10 Nossa Senhora do Rosário (`offeringInviteRosaryDay`); todo outubro, mês do Rosário (`offeringInviteRosaryMonth`); 13/05 Fátima (`offeringInviteFatima`); 2º domingo de maio, Dia das Mães (`offeringInviteMothersDay`); todo maio, mês de Maria (`offeringInviteMaryMonth`); 8/12 Imaculada Conceição (`offeringInviteImmaculate`); Pentecostes = Páscoa + 49 dias (`offeringInvitePentecost`); 1 ano desde o 1º uso (`offeringInviteAnniversary`). A Semana Santa da Task 7 passa a excluir Sexta e Sábado Santos.
  - `enum Milestone { days7, days30, rosaries100 }`; `Milestone? newMilestone(PrayerLog log, Set<Milestone> shown)` — `days7`/`days30` = dias distintos com terço rezado; `rosaries100` = 100 terços contados (cada registro "terco" de cada dia conta 1; se o registro não guarda quantidade, contar dias com terço). Cada conquista aparece uma única vez (chave `oferta.marcos`, lista de nomes).
  - `ReviewPrompt`: pede avaliação pela loja (`InAppReview.requestReview()`) uma única vez, depois do 5º terço concluído, nunca no mesmo dia em que apareceu um cartão de convite (chave `avaliacao.pedida`). Atrás de uma porta (`reviewPortProvider`) para os testes.
  - Compartilhar: `Share.share(l.shareText)` com `shareText` "Estou rezando o terço com o Rosário Vivo: voz humana, liturgia do dia e novenas, grátis e sem anúncio. Baixe: $kSiteUrl" — atrás de `sharePortProvider` para os testes.

- [ ] **Step 1: Testes** (`offering_more_test.dart`):
  - `dias_de_silencio`: `isSilentDay` true em 2027-02-10 (Cinzas), 2027-03-26 (Sexta Santa), 2027-03-27, 2026-11-02; false em 2027-03-28; no fim do terço em 2027-03-26 não aparece nem cartão nem `offeringLink`.
  - `novas_datas`: mensagem certa em 2027-10-07, 2027-10-20 (mês do Rosário), 2027-05-13, 2027-05-09 (Dia das Mães 2027), 2027-05-20 (mês de Maria), 2026-12-08, 2027-05-16 (Pentecostes 2027), e no aniversário de 1 ano do 1º uso.
  - `conquista_7_dias`: com 7 dias distintos de terço no registro, o fim do terço mostra o cartão `milestoneDays7` ("Que bênção: 7 dias rezando o terço! 🙏") com o `offeringLink`; no próximo terço não aparece de novo.
  - `convite_no_rosario_completo`: concluir um rosário completo (fora da 1ª semana, com o limite semanal livre) mostra o cartão de convite com `offeringInviteFullRosary`.
  - `link_no_fim_das_leituras`: a tela do dia litúrgico termina com `offeringLink` levando a `/ofertar`.
  - `compartilhar_e_avaliar_na_aba_eu`: itens `shareApp` ("Compartilhar o Rosário Vivo") e `rateApp` ("Avaliar o app") existem; tocar em compartilhar chama a porta com `shareText`; tocar em avaliar abre a página da loja (`openStoreListing`).
  - `pedido_de_avaliacao_uma_vez`: depois do 5º terço concluído pede avaliação uma vez; no 6º não pede; não pede no dia em que o cartão de convite apareceu.
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Implementar.** Textos: `offeringInviteRosaryDay` "Hoje é dia de Nossa Senhora do Rosário! Quer ajudar o Rosário Vivo?"; `offeringInviteRosaryMonth` "Outubro, mês do Rosário! O Rosário Vivo te ajuda a rezar?"; `offeringInviteFatima` "Nossa Senhora de Fátima pediu o terço todos os dias. Quer ajudar o Rosário Vivo?"; `offeringInviteMothersDay` "Feliz Dia das Mães, com a Mãe de Deus! Quer ajudar o Rosário Vivo?"; `offeringInviteMaryMonth` "Maio, mês de Maria! O Rosário Vivo te ajuda a rezar?"; `offeringInviteImmaculate` "Imaculada Conceição, rogai por nós! Quer ajudar o Rosário Vivo?"; `offeringInvitePentecost` "Vinde, Espírito Santo! Quer ajudar o Rosário Vivo?"; `offeringInviteAnniversary` "Faz um ano que rezamos juntos! Quer ajudar o Rosário Vivo?"; `offeringInviteFullRosary` "Rosário completo! Que bênção. O Rosário Vivo te ajudou hoje?"; `milestoneDays7` "Que bênção: 7 dias rezando o terço! 🙏"; `milestoneDays30` "Que bênção: 30 dias rezando o terço! 🙏"; `milestoneRosaries100` "Que bênção: 100 terços rezados! 🙏"; `shareApp`; `shareText`; `rateApp`.
- [ ] **Step 4: Rodar os testes novos + `test/features/offering/` + `test/features/rosary/` + `test/features/liturgy/` + `test/features/me/`** → PASS. **Step 5: Commit** `feat(oferta): conquistas, mais datas, dias de silêncio, compartilhar e avaliar`.
