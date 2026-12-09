# Rosário Vivo — Plano 1: base do app e o terço (sem áudio) — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Criar o app Rosário Vivo, com as 4 abas e o terço completo rezado na tela, sem áudio: roteiro brasileiro, contas grandes, toque em qualquer lugar, guarda o lugar, modo igreja e letra ajustável.

**Architecture:** Projeto Flutter novo em `C:/appcatolico/app`, com o mesmo conjunto do Sarça (Riverpod 3, go_router, shared_preferences) e pedaços pequenos copiados e adaptados do Sarça (relógio, dia atual, tema de letra grande, fontes, fluxos do GitHub). O terço é um **motor puro em Dart**: a partir de (tipo, mistérios, opções) ele gera a lista de passos. As telas só percorrem essa lista. A sessão em andamento fica gravada no aparelho.

**Tech Stack:** Flutter 3.44.6, Dart ^3.12, flutter_riverpod ^3.5, go_router ^18, shared_preferences, wakelock_plus, screen_brightness, intl, flutter_localizations (ARB em pt).

**Spec:** `C:/appcatolico/docs/superpowers/specs/2026-12-09-rosario-vivo-design.md` (aprovado em 09/12/2026).

**Mapa dos planos** (cada um entrega software testável):
1. Base e terço sem áudio (este).
2. Áudio: recortes da gravação, tocar em segundo plano, velocidade, modos carro e dormir.
3. Calendário litúrgico, tabela de leituras e aba Hoje completa.
4. Orações, novenas, santo do dia e lembretes.
5. Apoiador, oferta e extras (calendário do mês, arte sacra, temas, widget, Plano de Vida, música do modo dormir).
6. Identidade final, site de privacidade, lojas e lançamento (meta: antes de 10/02/2027).

## Global Constraints
- Sem anúncio, sem IA, sem conta ou login, sem servidor, sem internet para rezar.
- Nenhuma oração atrás de pagamento.
- Nunca usar voz sintética do celular no terço.
- Textos do app em português do Brasil, em `lib/l10n/app_pt.arb`. Nada de texto de interface solto no código.
- Citações bíblicas no formato católico com vírgula (ex.: "Lc 1,26-38"), nunca "1:26".
- Identificador do app: `app.rosariovivo`. Nome visível: "Rosário Vivo".
- Paleta: azul-manto `#1F3A5F`, rosa `#B84A62`, dourado `#D4A64A`, creme `#FBF6EE`.
- Fontes: Atkinson Hyperlegible (texto) e Bricolage Grotesque (títulos), copiadas de `C:/appbiblia/app/assets/fonts/` com as licenças OFL.
- Letras pequenas nunca abaixo de: titleSmall 16, bodyMedium 16, bodySmall 15, labelMedium 14, labelSmall 13 (como o Sarça 1.0.1).
- Sem clique nem vibração nos controles (`enableFeedback: false`), porque o app é usado na igreja.
- Mistério do dia: seg/sáb gozosos; ter/sex dolorosos; qua/dom gloriosos; qui luminosos.
- Push para o GitHub ao fim de cada tarefa. APK de teste só no fim do plano.

## Review Focus
1. App fechado pelo sistema no meio do terço: ao abrir, volta exatamente na mesma oração (Task 5, teste `resume_after_restart`).
2. Letra no máximo (escala 2.0) numa tela de 360 dp: a tela de oração não estoura e rola (Task 6, teste `prayer_screen_max_font`).
3. Ajustes do terço mudados com um terço em andamento: a sessão segue com as opções com que começou e não dá erro de posição (Task 5, teste `options_change_keeps_session`).
4. Toques rápidos repetidos na última oração: a tela de "terço concluído" aparece uma vez só, sem erro (Task 6, teste `fast_taps_at_end`).
5. Virada da meia-noite com o app aberto: o mistério sugerido para um terço novo passa a ser o do novo dia (Task 4, teste `mystery_follows_current_day`).

---

### Task 1 (Tarefa 1): Projeto novo, abas e testes automáticos

**Files:**
- Create: `C:/appcatolico/app/` (via `flutter create`), `app/l10n.yaml`, `app/lib/main.dart`, `app/lib/app.dart`, `app/lib/core/router.dart`, `app/lib/core/clock.dart`, `app/lib/core/current_day.dart`, `app/lib/core/day_key.dart`, `app/lib/core/prefs.dart`, `app/lib/features/shell/home_shell.dart`, `app/lib/features/today/today_screen.dart`, `app/lib/features/rosary/rosary_home_screen.dart` (vazio por ora), `app/lib/features/prayers/prayers_screen.dart` (vazio por ora), `app/lib/features/me/me_screen.dart`, `app/lib/l10n/app_pt.arb`
- Create: `.github/workflows/testes.yml`, `.github/workflows/apk.yml`, `.gitignore`
- Test: `app/test/smoke_test.dart`, `app/test/helpers/app_harness.dart`, `app/test/flutter_test_config.dart`

**Interfaces:**
- Produces:
  - `clockProvider` (`Provider<Clock>`), com `Clock.now()`. Copiar de `C:/appbiblia/app/lib/core/clock.dart`.
  - `currentDayProvider` (`NotifierProvider<CurrentDayNotifier, String>`, chave 'AAAA-MM-DD'). Copiar de `current_day.dart` e `progress/day_key.dart` do Sarça.
  - `sharedPreferencesProvider` (`Provider<SharedPreferences>`, sobrescrito no `main`), em `lib/core/prefs.dart`.
  - `RosarioVivoApp` (widget raiz).
  - Rotas: `/hoje`, `/terco`, `/oracoes`, `/eu`.
  - `testOverrides({Map<String, Object> prefs, Clock? clock})` → `Future<List<Override>>` e `pumpApp(WidgetTester, {...})`, em `test/helpers/app_harness.dart`.

- [ ] **Step 1: Criar o projeto e o repositório**

```bash
cd C:/appcatolico && git init -b main
flutter create --org app --project-name rosario_vivo --platforms android,ios app
```
Depois do `flutter create`:
- Trocar o `applicationId` para `app.rosariovivo` e o rótulo do app para "Rosário Vivo" (Android `android:label`, iOS `CFBundleDisplayName`). O bundle do iOS também é `app.rosariovivo`.
- `version: 0.1.0+1`.
- Dependências do Tech Stack, `generate: true`, fontes e licenças.
- `l10n.yaml` igual ao do Sarça.
- `analysis_options.yaml` igual ao do Sarça.
- `.gitignore`: o do Flutter, mais `pesquisa/data/`, `pesquisa/node_modules/`, `*.jks` e `key.properties`.

- [ ] **Step 2: Escrever o teste que falha**

`app/test/smoke_test.dart`:
```dart
testWidgets('abre na aba Hoje com as 4 abas', (t) async {
  await pumpApp(t);
  for (final tab in ['Hoje', 'Terço', 'Orações', 'Eu']) {
    expect(find.text(tab), findsWidgets);
  }
  await t.tap(find.text('Terço').last);
  await t.pumpAndSettle();
  expect(find.byType(RosaryHomeScreen), findsOneWidget);
});
```

- [ ] **Step 3: Rodar e ver falhar**

Run: `cd C:/appcatolico/app && flutter test test/smoke_test.dart`
Expected: FAIL (pumpApp/RosaryHomeScreen não existem)

- [ ] **Step 4: Implementar o mínimo**

- `main.dart`: lê SharedPreferences, sobrescreve `sharedPreferencesProvider` e roda `RosarioVivoApp`. Sem Firebase por ora: o Crashlytics entra no Plano 6.
- Router com `StatefulShellRoute` de 4 ramos.
- `HomeShell` com `NavigationBar` e os ícones:
  - Hoje: `wb_sunny`;
  - Terço: `radio_button_checked` (provisório);
  - Orações: `menu_book`;
  - Eu: `person`.
- Rótulos no ARB: `tabToday` "Hoje", `tabRosary` "Terço", `tabPrayers` "Orações", `tabMe` "Eu".

- [ ] **Step 5: Rodar e ver passar**

Run: `flutter test && flutter analyze`
Expected: tudo PASS, "No issues found!"

- [ ] **Step 6: Fluxos do GitHub e push**

- Copiar `testes.yml` e `apk.yml` de `C:/appbiblia/.github/workflows/`, com estas mudanças:
  - tirar o passo "Verificar conteúdo" (volta no Plano 3);
  - trocar os nomes de segredos `SARCA_*` por `RV_*`;
  - no apk.yml, nome do artefato `Rosario-Vivo-teste`.
- Repositório privado e push:
```bash
gh repo create ewetontoneti/rosario-vivo --private --source C:/appcatolico --push
```
Expected: repositório criado; o fluxo "Testes" passa no GitHub (`gh run watch`).

- [ ] **Step 7: Commit**

```bash
git add -A && git commit -m "feat: projeto Rosário Vivo com as 4 abas"
git push
```

---

### Task 2 (Tarefa 2): Tema, tamanho da letra e aba Eu

**Files:**
- Create: `app/lib/core/theme/rv_colors.dart`, `app/lib/core/theme/rv_theme.dart`, `app/lib/features/me/display_settings.dart`
- Modify: `app/lib/app.dart`, `app/lib/features/me/me_screen.dart`, `app/lib/l10n/app_pt.arb`
- Test: `app/test/features/me/display_settings_test.dart`, `app/test/core/rv_theme_test.dart`

**Interfaces:**
- Produces:
  - `enum AppThemeChoice { claro, escuro, sepia }`
  - `class DisplaySettings { final double textScale; final AppThemeChoice theme; }` com padrão `1.0` e `claro`.
  - `displaySettingsProvider` (`NotifierProvider<DisplaySettingsNotifier, DisplaySettings>`), com os métodos `setTextScale(double)` e `setTheme(AppThemeChoice)`. Chaves `display.textScale` e `display.theme`.
  - `ThemeData rvTheme(AppThemeChoice)` e `ThemeData withDefaultSmallText(ThemeData)`, copiados e adaptados de `sarca_theme.dart`.

- [ ] **Step 1: Escrever os testes que falham**

```dart
test('escala da letra fica entre 0.9 e 2.0 em passos de 0.1 e é gravada', () async {
  final c = await container(prefs: {});
  c.read(displaySettingsProvider.notifier).setTextScale(2.7);
  expect(c.read(displaySettingsProvider).textScale, 2.0);
  c.read(displaySettingsProvider.notifier).setTextScale(1.23);
  expect(c.read(displaySettingsProvider).textScale, 1.2);
  expect(prefs.getDouble('display.textScale'), 1.2);
});
test('tema sépia tem fundo creme e texto escuro com contraste >= 7', () {
  final t = rvTheme(AppThemeChoice.sepia);
  expect(contrast(t.colorScheme.onSurface, t.colorScheme.surface), greaterThanOrEqualTo(7));
});
test('letras pequenas respeitam os mínimos', () {
  final x = rvTheme(AppThemeChoice.claro).textTheme;
  expect(x.bodyMedium!.fontSize, 16); expect(x.labelSmall!.fontSize, 13);
});
testWidgets('aba Eu muda a letra com A− e A+ e o tema', (t) async { /* toca A+ 3x → 1.3; escolhe "Escuro" → brightness dark */ });
```

- [ ] **Step 2: Rodar e ver falhar**

Run: `flutter test test/features/me test/core`
Expected: FAIL

- [ ] **Step 3: Implementar**

- Tema claro: fundo creme `#FBF6EE`, primária azul-manto, secundária rosa, destaque dourado.
- Tema escuro: fundo `#0F1A2B`, texto creme.
- Tema sépia: fundo `#F4ECD8`, texto `#3B2F20`.
- A escala da letra vale no app inteiro, pelo `MaterialApp.builder` com `MediaQuery(textScaler: TextScaler.linear(scale))`.
- A aba Eu mostra:
  - os botões "A−" e "A+" (64x64, `IconButton.filledTonal`, com as dicas `decreaseFont` e `increaseFont`);
  - uma frase de amostra (`displaySample`: "Ave Maria, cheia de graça, o Senhor é convosco.");
  - a escolha do tema (`themeLight` "Claro", `themeDark` "Escuro", `themeSepia` "Sépia").

- [ ] **Step 4: Rodar e ver passar**

Run: `flutter test && flutter analyze`
Expected: PASS, sem avisos

- [ ] **Step 5: Commit**

```bash
git add -A && git commit -m "feat: tema do Rosário Vivo, tamanho da letra e aba Eu" && git push
```

---

### Task 3 (Tarefa 3): Textos do terço

**Files:**
- Create: `app/assets/conteudo/terco.json`, `app/lib/features/rosary/rosary_content.dart`
- Test: `app/test/features/rosary/rosary_content_test.dart`

**Interfaces:**
- Produces:
  - `class Prayer { final String id; final String title; final String text; }`
  - `enum MysterySet { gozosos, luminosos, dolorosos, gloriosos }`
  - `class Mystery { final MysterySet set; final int number; final String title; final String reference; }`
  - `class RosaryContent { Prayer prayer(String id); List<Mystery> mysteries(MysterySet s); String setTitle(MysterySet s); }`
  - `rosaryContentProvider` (`FutureProvider<RosaryContent>`), que lê `assets/conteudo/terco.json` por `assetTextLoaderProvider` (`Provider<Future<String> Function(String)>`, padrão `rootBundle.loadString`). Nos testes, `assetTextLoaderProvider` lê o arquivo com `File` (como no Sarça).

- [ ] **Step 1: Escrever o arquivo de conteúdo (texto exato)**

`terco.json` = `{"oracoes": [...], "misterios": {...}, "titulos": {...}}`.

Orações (id → título → texto). Este texto é fixo e o implementador não deve mudá-lo:
- `sinal` "Sinal da Cruz": "Pelo sinal da Santa Cruz, livrai-nos, Deus, nosso Senhor, dos nossos inimigos. Em nome do Pai, e do Filho, e do Espírito Santo. Amém."
- `oferecimento` "Oferecimento": "Divino Jesus, nós vos oferecemos este terço que vamos rezar, meditando nos mistérios da nossa redenção. Concedei-nos, por intercessão da Virgem Maria, Mãe de Deus e nossa Mãe, as virtudes que nos são necessárias para bem rezá-lo e a graça de ganharmos as indulgências desta santa devoção."
- `creio` "Creio": "Creio em Deus Pai todo-poderoso, Criador do céu e da terra; e em Jesus Cristo, seu único Filho, nosso Senhor, que foi concebido pelo poder do Espírito Santo; nasceu da Virgem Maria, padeceu sob Pôncio Pilatos, foi crucificado, morto e sepultado; desceu à mansão dos mortos; ressuscitou ao terceiro dia; subiu aos céus, está sentado à direita de Deus Pai todo-poderoso, donde há de vir a julgar os vivos e os mortos. Creio no Espírito Santo, na santa Igreja Católica, na comunhão dos santos, na remissão dos pecados, na ressurreição da carne, na vida eterna. Amém."
- `pai_nosso` "Pai-Nosso": "Pai nosso que estais nos céus, santificado seja o vosso nome; venha a nós o vosso Reino; seja feita a vossa vontade, assim na terra como no céu. O pão nosso de cada dia nos dai hoje; perdoai-nos as nossas ofensas, assim como nós perdoamos a quem nos tem ofendido; e não nos deixeis cair em tentação, mas livrai-nos do mal. Amém."
- `ave_maria` "Ave-Maria": "Ave Maria, cheia de graça, o Senhor é convosco; bendita sois vós entre as mulheres, e bendito é o fruto do vosso ventre, Jesus. Santa Maria, Mãe de Deus, rogai por nós, pecadores, agora e na hora de nossa morte. Amém."
- `gloria` "Glória": "Glória ao Pai, e ao Filho, e ao Espírito Santo. Como era no princípio, agora e sempre. Amém."
- `o_meu_jesus` "Ó meu Jesus": "Ó meu Jesus, perdoai-nos, livrai-nos do fogo do inferno, levai as almas todas para o céu e socorrei principalmente as que mais precisarem."
- `agradecimento` "Agradecimento": "Infinitas graças vos damos, soberana Rainha, pelos benefícios que todos os dias recebemos de vossas mãos liberais. Dignai-vos, agora e para sempre, tomar-nos debaixo de vosso poderoso amparo e, para mais vos obrigar, vos saudamos com uma Salve-Rainha."
- `salve_rainha` "Salve-Rainha": "Salve, Rainha, Mãe de misericórdia, vida, doçura e esperança nossa, salve! A vós bradamos, os degredados filhos de Eva; a vós suspiramos, gemendo e chorando neste vale de lágrimas. Eia, pois, advogada nossa, esses vossos olhos misericordiosos a nós volvei; e, depois deste desterro, mostrai-nos Jesus, bendito fruto do vosso ventre, ó clemente, ó piedosa, ó doce sempre Virgem Maria.\nV. Rogai por nós, santa Mãe de Deus.\nR. Para que sejamos dignos das promessas de Cristo. Amém."
- `eterno_pai` "Eterno Pai": "Eterno Pai, eu vos ofereço o Corpo e o Sangue, a Alma e a Divindade de vosso diletíssimo Filho, Nosso Senhor Jesus Cristo, em expiação dos nossos pecados e dos do mundo inteiro."
- `pela_sua_dolorosa` "Pela sua dolorosa Paixão": "Pela sua dolorosa Paixão, tende misericórdia de nós e do mundo inteiro."
- `deus_santo` "Deus Santo": "Deus Santo, Deus Forte, Deus Imortal, tende piedade de nós e do mundo inteiro."

Mistérios (título; referência):
- Gozosos:
  1. "A anunciação do Anjo Gabriel a Nossa Senhora" (Lc 1,26-38)
  2. "A visitação de Nossa Senhora a sua prima Isabel" (Lc 1,39-56)
  3. "O nascimento de Jesus em Belém" (Lc 2,1-20)
  4. "A apresentação do Menino Jesus no Templo" (Lc 2,22-38)
  5. "A perda e o encontro do Menino Jesus no Templo" (Lc 2,41-52)
- Luminosos:
  1. "O batismo de Jesus no rio Jordão" (Mt 3,13-17)
  2. "A autorrevelação de Jesus nas bodas de Caná" (Jo 2,1-12)
  3. "O anúncio do Reino de Deus com o convite à conversão" (Mc 1,14-15)
  4. "A transfiguração de Jesus" (Lc 9,28-36)
  5. "A instituição da Eucaristia" (Lc 22,14-20)
- Dolorosos:
  1. "A agonia de Jesus no Horto das Oliveiras" (Lc 22,39-46)
  2. "A flagelação de Jesus" (Jo 19,1)
  3. "A coroação de espinhos" (Mt 27,27-31)
  4. "Jesus carregando a cruz a caminho do Calvário" (Jo 19,16-17)
  5. "A crucificação e morte de Jesus" (Lc 23,33-46)
- Gloriosos:
  1. "A ressurreição de Jesus" (Mc 16,1-8)
  2. "A ascensão de Jesus ao céu" (At 1,6-11)
  3. "A vinda do Espírito Santo sobre Nossa Senhora e os Apóstolos" (At 2,1-4)
  4. "A assunção de Nossa Senhora ao céu" (Ap 12,1)
  5. "A coroação de Nossa Senhora como Rainha do céu e da terra" (Ap 12,1-6)

Títulos dos conjuntos: "Mistérios Gozosos", "Mistérios Luminosos", "Mistérios Dolorosos", "Mistérios Gloriosos".

- [ ] **Step 2: Escrever os testes que falham**

```dart
test('tem as 12 orações do terço e 5 mistérios por conjunto', ...);
test('nenhuma referência usa dois-pontos (formato católico com vírgula)', () {
  for (final m in allMysteries) expect(m.reference, isNot(contains(':')));
  for (final m in allMysteries) expect(m.reference, matches(RegExp(r'^\w+ \d+,\d')));
});
test('Ave-Maria é exatamente a do texto fixado', () {
  expect(c.prayer('ave_maria').text, startsWith('Ave Maria, cheia de graça, o Senhor é convosco;'));
});
```

- [ ] **Step 3: Rodar e ver falhar**

Run: `flutter test test/features/rosary/rosary_content_test.dart`
Expected: FAIL

- [ ] **Step 4: Implementar o leitor do conteúdo**

Implementar `RosaryContent.fromJson` e o `rosaryContentProvider`. Registrar `assets/conteudo/` no pubspec.

- [ ] **Step 5: Rodar, ver passar, commit**

Run: `flutter test && flutter analyze` → PASS
```bash
git add -A && git commit -m "feat(terco): textos das orações e mistérios" && git push
```

---

### Task 4 (Tarefa 4): Motor do terço

**Files:**
- Create: `app/lib/features/rosary/rosary_script.dart`
- Test: `app/test/features/rosary/rosary_script_test.dart`

**Interfaces:**
- Consumes: `MysterySet`, `currentDayProvider`
- Produces:
  - `enum RosaryKind { terco, rosarioCompleto, misericordia }`
  - `class RosaryOptions { final bool oferecimento; final bool abertura; final bool oMeuJesus; final bool agradecimento; final bool salveRainha; }`. Todas `true` por padrão. Tem `toJson`/`fromJson`. `abertura` = Creio + Pai-Nosso + 3 Ave-Marias + Glória iniciais.
  - `class RosaryStep { final String prayerId; final MysterySet? set; final int? mystery /*1..5*/; final int? bead /*1..10 na dezena*/; final int? intro /*1..3, Ave-Marias da abertura*/; final bool announce; }`. `announce` é `true` no passo que anuncia o mistério (`prayerId` = `'misterio'`).
  - `List<RosaryStep> buildRosary(RosaryKind kind, MysterySet set, RosaryOptions o)`
  - `MysterySet mysteryOfDay(DateTime day)`
  - `mysteryOfDayProvider` (`Provider<MysterySet>`), que segue o `currentDayProvider`.

- [ ] **Step 1: Escrever os testes que falham**

```dart
test('terço com tudo ligado tem 80 passos', () {
  expect(buildRosary(RosaryKind.terco, MysterySet.gozosos, const RosaryOptions()).length, 80);
});
test('terço com tudo desligado tem 66 passos', () {
  // sinal 1 + por mistério (anúncio, PN, 10 AM, Glória) 13x5 = 65
  expect(buildRosary(RosaryKind.terco, MysterySet.gozosos, const RosaryOptions(
    oferecimento: false, abertura: false, oMeuJesus: false, agradecimento: false, salveRainha: false)).length, 66);
});
test('ordem do terço: sinal, oferecimento, creio, PN, 3 AM, glória, depois 1º mistério', () {
  final ids = buildRosary(RosaryKind.terco, MysterySet.dolorosos, const RosaryOptions()).map((s) => s.prayerId).take(10).toList();
  expect(ids, ['sinal','oferecimento','creio','pai_nosso','ave_maria','ave_maria','ave_maria','gloria','misterio','pai_nosso']);
});
test('cada dezena tem contas 1..10 e termina com glória e ó meu Jesus', ...);
test('termina com agradecimento e salve-rainha', ...);
test('rosário completo: 4 conjuntos na ordem gozosos, luminosos, dolorosos, gloriosos, sem repetir, 290 passos', ...);
test('terço da misericórdia: 62 passos; 5 dezenas de eterno_pai + 10 pela_sua_dolorosa; termina com 3 deus_santo', ...);
test('mistério do dia', () {
  expect(mysteryOfDay(DateTime(2026, 12, 7)), MysterySet.gozosos);   // segunda
  expect(mysteryOfDay(DateTime(2026, 12, 8)), MysterySet.dolorosos);  // terça
  expect(mysteryOfDay(DateTime(2026, 12, 9)), MysterySet.gloriosos);  // quarta
  expect(mysteryOfDay(DateTime(2026, 12, 10)), MysterySet.luminosos); // quinta
  expect(mysteryOfDay(DateTime(2026, 12, 11)), MysterySet.dolorosos); // sexta
  expect(mysteryOfDay(DateTime(2026, 12, 12)), MysterySet.gozosos);   // sábado
  expect(mysteryOfDay(DateTime(2026, 12, 13)), MysterySet.gloriosos); // domingo
});
test('mystery_follows_current_day: virar o dia muda o mysteryOfDayProvider', ...); // relógio falso de quarta 23:59 → quinta 00:00:01
```
Contas de referência: tudo ligado = 8 (abertura com sinal e oferecimento) + 14×5 + 2 = 80. Rosário completo = 8 + 14×20 + 2 = 290. Misericórdia = sinal 1 + PN, AM, Creio 3 + 5×(1+10) + 3 = 62.

- [ ] **Step 2: Rodar e ver falhar**

Run: `flutter test test/features/rosary/rosary_script_test.dart`
Expected: FAIL

- [ ] **Step 3: Implementar `buildRosary`, `mysteryOfDay` e `mysteryOfDayProvider`**

Regras:
- A Misericórdia ignora `RosaryOptions` (roteiro fixo).
- No rosário completo, a abertura e o final aparecem uma vez só.

- [ ] **Step 4: Rodar, ver passar, commit**

Run: `flutter test && flutter analyze` → PASS
```bash
git add -A && git commit -m "feat(terco): motor do terço, rosário completo e misericórdia" && git push
```

---

### Task 5 (Tarefa 5): Sessão guardada e ajustes do terço

**Files:**
- Create: `app/lib/features/rosary/rosary_session.dart`, `app/lib/features/rosary/rosary_options_screen.dart`
- Modify: `app/lib/core/router.dart` (rota `/terco/ajustes`), `app/lib/features/me/me_screen.dart` (atalho "Ajustes do terço"), `app_pt.arb`
- Test: `app/test/features/rosary/rosary_session_test.dart`, `app/test/features/rosary/rosary_options_test.dart`

**Interfaces:**
- Consumes: `buildRosary`, `RosaryOptions`, `RosaryKind`, `MysterySet`
- Produces:
  - `class RosarySession { final RosaryKind kind; final MysterySet set; final RosaryOptions options; final int index; List<RosaryStep> get steps; bool get finished; }`. `finished` é `index >= steps.length`.
  - `rosarySessionProvider` (`NotifierProvider<RosarySessionNotifier, RosarySession?>`), com os métodos `start(RosaryKind, MysterySet)`, `next()`, `previous()`, `restart()`, `clear()`. Grava cada mudança na chave `terco.sessao` (JSON).
  - `rosaryOptionsProvider` (`NotifierProvider<RosaryOptionsNotifier, RosaryOptions>`), com o método `set(RosaryOptions)`. Grava na chave `terco.opcoes`.

- [ ] **Step 1: Escrever os testes que falham**

```dart
test('resume_after_restart: index gravado volta num container novo', () async {
  // start(terco, dolorosos); next() x17; novo ProviderContainer com as mesmas prefs → index 17, set dolorosos
});
test('options_change_keeps_session: mudar opções no meio não muda a sessão', () async {
  // start com tudo ligado; next() x79 (último passo); set(opções tudo desligado); session.steps.length continua 80; next() → finished
});
test('previous() no primeiro passo fica no 0; next() depois de finished não passa do fim', ...);
test('start usa as opções atuais', ...);
test('JSON corrompido em terco.sessao é ignorado (sessão null), sem erro', ...);
testWidgets('ajustes do terço: 5 chaves (Oferecimento, Abertura, Ó meu Jesus, Agradecimento, Salve-Rainha) gravam', ...);
```

- [ ] **Step 2: Rodar e ver falhar**

Run: `flutter test test/features/rosary/rosary_session_test.dart test/features/rosary/rosary_options_test.dart`
Expected: FAIL

- [ ] **Step 3: Implementar**

- A sessão guarda a "foto" das opções com que começou.
- Os passos são recalculados por `buildRosary` a partir de (kind, set, options).
- Rótulos no ARB:
  - `optOferecimento` "Oferecimento";
  - `optAbertura` "Creio e orações iniciais";
  - `optOMeuJesus` "Ó meu Jesus (depois do Glória)";
  - `optAgradecimento` "Agradecimento";
  - `optSalveRainha` "Salve-Rainha";
  - aviso `optAppliesNext` "Vale a partir do próximo terço".

- [ ] **Step 4: Rodar, ver passar, commit**

Run: `flutter test && flutter analyze` → PASS
```bash
git add -A && git commit -m "feat(terco): guarda o lugar e ajustes do terço" && git push
```

---

### Task 6 (Tarefa 6): Telas do terço

**Files:**
- Create: `app/lib/features/rosary/rosary_home_screen.dart` (preencher), `app/lib/features/rosary/prayer_screen.dart`, `app/lib/features/rosary/beads_view.dart`, `app/lib/features/rosary/rosary_done_screen.dart`, `app/lib/core/screen_awake.dart`
- Modify: `router.dart` (rotas `/terco/rezar`, `/terco/concluido`), `app_pt.arb`
- Test: `app/test/features/rosary/rosary_home_test.dart`, `app/test/features/rosary/prayer_screen_test.dart`

**Interfaces:**
- Consumes: `rosarySessionProvider`, `rosaryContentProvider`, `mysteryOfDayProvider`
- Produces:
  - `screenAwakeProvider` (`Provider<ScreenAwake>`), com o método `void keepOn(bool)`, sobre wakelock_plus. Nos testes usa um fake.
  - `String stepLabel(RosaryStep s, RosaryContent c, AppLocalizations l)`: o rótulo de posição, por exemplo "2º Mistério Doloroso · 4ª Ave-Maria".

**Comportamento da aba Terço (`RosaryHomeScreen`):**
- Cartão grande "Terço de hoje: Mistérios Dolorosos", com o botão "Rezar o terço", que chama `start(terco, mysteryOfDay)`.
- Se houver sessão não terminada, ela vem primeiro: cartão "Continuar o terço" (com o rótulo de posição) e "Recomeçar".
- Lista "Outros terços": cada um dos 4 conjuntos de mistérios, "Rosário completo" e "Terço da Misericórdia".

**Comportamento da tela de oração (`PrayerScreen`):**
- Em cima, o rótulo de posição. No meio, o título e o texto da oração, grandes (titleLarge/bodyLarge com a escala da pessoa) e com rolagem.
- No passo `misterio`, mostra "1º Mistério Gozoso", o título do mistério e a referência (ex.: "Lc 1,26-38").
- Embaixo:
  - as contas da dezena: 10 bolinhas de 28 dp, com as já rezadas preenchidas e a atual maior, com borda dourada;
  - o botão "Voltar" (`previous()`);
  - o botão "Modo igreja".
- **Tocar em qualquer lugar fora dos botões chama `next()`.** A área tem Semantics com o rótulo "Toque para a próxima oração" e `onTap`, para o leitor de tela.
- Tela sempre acesa enquanto está aberta (`keepOn(true)` ao entrar e `false` ao sair).
- Ao terminar (`finished`), vai para `/terco/concluido`: "Terço concluído. Que Nossa Senhora interceda por você." Botões "Voltar ao início" (que limpa a sessão) e "Rezar de novo".

- [ ] **Step 1: Escrever os testes que falham**

```dart
testWidgets('home mostra o terço do dia pelo relógio', ...); // quarta → "Mistérios Gloriosos"
testWidgets('tocar no meio da tela 80 vezes chega em "Terço concluído"', ...);
testWidgets('passo de mistério mostra título e referência', ...); // 9º passo dolorosos: "A agonia de Jesus no Horto das Oliveiras", "Lc 22,39-46"
testWidgets('contas: na 4ª Ave-Maria da 2ª dezena, 3 preenchidas e a 4ª atual', ...);
testWidgets('Voltar volta uma oração; toque no botão Voltar não avança', ...);
testWidgets('fast_taps_at_end: 5 toques rápidos no último passo → uma rota concluido, sem exceção', ...);
testWidgets('prayer_screen_max_font: escala 2.0 em 360x640 sem overflow, texto rola', ...);
testWidgets('com sessão em andamento, a aba mostra Continuar e retoma no mesmo passo', ...);
testWidgets('tela acesa ligada ao entrar e desligada ao sair', ...);
```

- [ ] **Step 2: Rodar e ver falhar**

Run: `flutter test test/features/rosary`
Expected: FAIL

- [ ] **Step 3: Implementar as telas**

Textos no ARB:
- `rosaryToday` "Terço de hoje";
- `rosaryPray` "Rezar o terço";
- `rosaryContinue` "Continuar o terço";
- `rosaryRestart` "Recomeçar";
- `rosaryOthers` "Outros terços";
- `rosaryFull` "Rosário completo";
- `rosaryMercy` "Terço da Misericórdia";
- `tapForNext` "Toque para a próxima oração";
- `back` "Voltar";
- `churchMode` "Modo igreja";
- `rosaryDone` "Terço concluído";
- `rosaryDoneText` "Que Nossa Senhora interceda por você.";
- `backHome` "Voltar ao início";
- `prayAgain` "Rezar de novo";
- `mysteryOrdinal(n, set)`, por exemplo "1º Mistério Gozoso";
- `aveOrdinal(n)`, por exemplo "4ª Ave-Maria".

- [ ] **Step 4: Rodar, ver passar, commit**

Run: `flutter test && flutter analyze` → PASS
```bash
git add -A && git commit -m "feat(terco): telas do terço com contas e toque em qualquer lugar" && git push
```

---

### Task 7 (Tarefa 7): Modo igreja e atalho na aba Hoje

**Files:**
- Create: `app/lib/features/rosary/church_mode.dart`, `app/lib/core/brightness_port.dart`
- Modify: `prayer_screen.dart`, `app/lib/features/today/today_screen.dart`, `app_pt.arb`
- Test: `app/test/features/rosary/church_mode_test.dart`, `app/test/features/today/today_screen_test.dart`

**Interfaces:**
- Produces:
  - `churchModeProvider` (`NotifierProvider<ChurchModeNotifier, bool>`), com o método `toggle()`. Grava na chave `terco.modoIgreja`.
  - `brightnessProvider` (`Provider<BrightnessPort>`), com os métodos `Future<void> dim()` e `Future<void> restore()`, sobre o pacote screen_brightness. Nos testes usa um fake que conta as chamadas.

- [ ] **Step 1: Escrever os testes que falham**

```dart
testWidgets('modo igreja: fundo preto, texto em cinza-claro #B8B8B8, brilho reduzido; sair restaura', ...);
testWidgets('modo igreja fica gravado e vale na próxima vez que abrir o terço', ...);
testWidgets('aba Hoje mostra "Terço de hoje" com o conjunto do dia e o botão leva à tela de oração', ...);
```

- [ ] **Step 2: Rodar e ver falhar**

Run: `flutter test test/features/rosary/church_mode_test.dart test/features/today`
Expected: FAIL

- [ ] **Step 3: Implementar**

- O modo igreja vale só dentro da tela de oração e da de concluído: fundo `#000000`, texto `#B8B8B8` e contas em cinza.
- Ao entrar, `dim()` (brilho em 0,15). Ao sair da tela ou desligar o modo, `restore()`.
- A aba Hoje (provisória até o Plano 3) mostra a data por extenso em português ("Quarta-feira, 9 de dezembro"), o cartão do terço do dia, e "Continuar o terço" se houver sessão.

- [ ] **Step 4: Rodar, ver passar, commit**

Run: `flutter test && flutter analyze` → PASS
```bash
git add -A && git commit -m "feat(terco): modo igreja e terço do dia na aba Hoje" && git push
```

---

### Task 8 (Tarefa 8): Ícone provisório, APK de teste e fechamento

**Files:**
- Create: `app/assets/brand/icon.png` (provisório: rosa estilizada com o círculo de contas, em dourado sobre azul-manto, 1024 px, desenhado por script), `app/tool/make_icon.dart` (ou um script em Python fora do app), configuração de ícone do launcher
- Modify: `C:/Users/romer/.claude/projects/C--appbiblia/memory/catolico-pesquisa.md` (andamento)

- [ ] **Step 1: Gerar o ícone provisório e aplicar no Android e no iOS**

Usar `flutter_launcher_icons` (só como dependência de desenvolvimento).

- [ ] **Step 2: Suíte completa**

Run: `flutter test && flutter analyze`
Expected: todos PASS, "No issues found!"

- [ ] **Step 3: APK de teste pelo GitHub**

```bash
git tag apk-plano-1 && git push --tags
gh run watch
gh run download --name Rosario-Vivo-teste --dir C:/appcatolico/apk-teste
```
Expected: o arquivo `C:/appcatolico/apk-teste/*.apk` existe (o `apk-teste/` fica no .gitignore).

- [ ] **Step 4: Commit final**

```bash
git add -A && git commit -m "chore: ícone provisório e APK do Plano 1" && git push
```
