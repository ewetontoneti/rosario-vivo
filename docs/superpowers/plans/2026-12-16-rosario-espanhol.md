# Rosário Vivo em espanhol (1.1.0): plano de construção

> **Para agentes:** SUB-HABILIDADE OBRIGATÓRIA: usar superpowers:subagent-driven-development (recomendado) ou superpowers:executing-plans, tarefa por tarefa. Os passos usam caixas (`- [ ]`).

**Objetivo:** o app inteiro em espanhol, com o calendário litúrgico próprio de cada país de língua espanhola, vozes em espanhol, loja e site em espanhol. O português fica exatamente como hoje.

**Arquitetura:**
- Um app só, com idioma e "país do calendário" escolhidos por um provedor central.
- O calendário recebe regras nacionais (`CalendarRules`) e rótulos por idioma (`LiturgyLabels`). O Brasil vira a primeira regra, sem mudar nenhum resultado.
- O conteúdo (terço, orações, novenas, santos) é escolhido por idioma pelo nome do arquivo (`*_es.json`). O áudio fica por pasta de voz.

**Tecnologia:** Flutter, Riverpod, `flutter_localizations` e ARB (já no projeto), `intl`, `shared_preferences`, ElevenLabs (`tool/audio/gerar_voz.py`), App Store Connect API (`tool/apple/asc.py`).

**Projeto:** `docs/superpowers/specs/2026-12-16-rosario-espanhol-design.md`

**Ramo:** `plano-7-espanhol`, que sai do `plano-6`. Correções que a revisão das lojas pedir na 1.0.0 são feitas no `plano-6` e trazidas para cá com merge.

## Regras gerais

- O português não muda.
  - Todos os testes que já existem continuam passando, sem editar as expectativas.
  - Celular em português, em qualquer país, fica com o calendário do Brasil.
- Escolha do idioma, nesta ordem:
  1. a escolha manual nos ajustes;
  2. celular em `es` → espanhol;
  3. celular em `pt` → português;
  4. outro idioma num país da lista de língua espanhola → espanhol;
  5. qualquer outro caso → português.
- Escolha do calendário, nesta ordem:
  1. a escolha manual nos ajustes;
  2. app em português → `BR`;
  3. app em espanhol e país do celular na lista → aquele país;
  4. app em espanhol e país fora da lista → `ROMANO` (Calendário Romano Geral).
- Lista de países:
  - `MX CO AR ES PE VE EC CL GT BO PY DO HN CR SV NI PA UY PR GQ US`;
  - conferência rigorosa (3 anos completos, 2 fontes): `MX CO AR ES PE US`;
  - Cuba fica de fora.
- Oração fixa só entra com o texto idêntico em 2 fontes católicas oficiais. Se as fontes divergirem, vale a da conferência de bispos, e a divergência é anotada em `docs/pesquisa/oracoes-es.md`.
- Do calendário entram só fatos: data, grau, cor, nome, referência bíblica. Nunca o texto de lecionário ou de site.
- O app continua sem internet, sem servidor, sem anúncio, sem assinatura e sem bloqueio.
- Gasto na ElevenLabs acima de US$ 6: parar e pedir ao dono.
- Nunca imprimir chaves. A da ElevenLabs está em `chave/elevenlabs.txt`.
- Rodar os testes com `cd app && flutter test`. Dar push ao fim de cada tarefa.

## Pontos de atenção da revisão

1. **Troca de idioma com lembretes já agendados.** Os avisos e o widget precisam passar a sair no idioma novo.
   - Teste na Tarefa 9: `reminders_resync_on_language_change`.
2. **Espanhol sem região ou de país fora da lista** (por exemplo, `es_419`, `es` puro, `es_DE`). Usa o calendário `ROMANO`, sem erro, e todo dia do ano tem leituras.
   - Teste na Tarefa 3: `roman_calendar_every_day_has_readings`.
3. **Brasileiro com celular `pt_PT` ou `pt_US`.** Continua com o calendário do Brasil.
   - Teste na Tarefa 1: `portuguese_anywhere_keeps_brazil`.
4. **Festa nacional sem leituras próprias na tabela.** O cartão mostra as leituras do dia de semana, nunca fica vazio.
   - Teste na Tarefa 4: `national_proper_always_has_readings`, que percorre 2026 a 2030 em todos os países.
5. **Espanhol ~15% mais longo, em tela de 320 pontos com letra grande.** Nada pode estourar.
   - Teste na Tarefa 9: `spanish_no_overflow_small_screen`.

---

### Tarefa 1: Idioma e país escolhidos num lugar só

**Arquivos:**
- Criar:
  - `app/lib/core/locale_choice.dart`
  - `app/lib/l10n/app_es.arb`
  - `app/test/core/locale_choice_test.dart`
  - `app/test/core/no_hardcoded_portuguese_test.dart`
- Modificar:
  - `app/lib/app.dart:107` (hoje `locale: const Locale('pt')`);
  - as datas `DateFormat(..., 'pt_BR')` em `today_screen.dart`, `day_screen.dart`, `month_screen.dart` e `life_plan_screen.dart`;
  - os textos presos no código: `audio_port_real.dart:36`, `notifier_port.dart:28`, `main.dart:25` e o assunto do e-mail em `me_screen.dart:143`.

**Interfaces que esta tarefa cria:**
- `const kSpanishCountries = {'MX','CO','AR','ES','PE','VE','EC','CL','GT','BO','PY','DO','HN','CR','SV','NI','PA','UY','PR','GQ','US'};`
- `enum AppLanguage { pt, es }`
- `AppLanguage resolveLanguage({required Locale device, AppLanguage? manual})`
- `String resolveCalendarCountry({required AppLanguage lang, required Locale device, String? manual})`, que devolve `'BR'`, um código da lista ou `'ROMANO'`.
- Provedores:
  - `appLanguageProvider` (`Provider<AppLanguage>`);
  - `calendarCountryProvider` (`Provider<String>`);
  - `deviceLocaleProvider` (`Provider<Locale>`; no teste é sobrescrito).
- Preferências: `pref.language` e `pref.calendarCountry`, as duas com `null` para automático.
- `String dateLocale(AppLanguage l)`, que devolve `'pt_BR'` ou `'es'`.

- [ ] **Passo 1:** escrever `locale_choice_test.dart`. Casos obrigatórios:
  - `es_MX` → `es` e `MX`;
  - `es_419` → `es` e `ROMANO`;
  - `es` sem região → `es` e `ROMANO`;
  - `en_US` → `es` e `US`;
  - `ca_ES` → `es` e `ES`;
  - `en_GB` → `pt` e `BR`;
  - `portuguese_anywhere_keeps_brazil`: `pt_BR`, `pt_PT` e `pt_US` → `pt` e `BR`;
  - escolha manual `pt` num `es_MX` → `pt` e `BR`;
  - escolha manual de país `AR` num `es_MX` → `AR`.
- [ ] **Passo 2:** rodar `flutter test test/core/locale_choice_test.dart`. Esperado: FALHA (arquivo não existe).
- [ ] **Passo 3:** implementar `locale_choice.dart`. A ordem de escolha está nas Regras gerais.
  - Ligar `MaterialApp.locale` a `appLanguageProvider`.
  - Usar `PlatformDispatcher.instance.locale` em `deviceLocaleProvider`.
- [ ] **Passo 4:** criar `app_es.arb` com todas as chaves de `app_pt.arb`, em espanhol natural, com o mesmo tom simples e caloroso.
  - Mover para o ARB os 4 textos presos no código listados acima, criando as chaves no pt e no es.
  - Trocar as datas para `dateLocale(ref.watch(appLanguageProvider))`.
- [ ] **Passo 5:** escrever `no_hardcoded_portuguese_test.dart`.
  - Ele varre `lib/**/*.dart` e falha se achar um texto entre aspas com letra acentuada em português, fora de: comentários, `debugPrint`, `FormatException`/`ArgumentError`, `lib/l10n/` e `lib/features/liturgy/labels_pt.dart` (criado na Tarefa 2).
  - Também falha se `app_es.arb` não tiver exatamente as mesmas chaves de `app_pt.arb`.
- [ ] **Passo 6:** rodar `flutter gen-l10n && flutter test`. Esperado: tudo PASSA, inclusive os testes antigos.
- [ ] **Passo 7:** commit `feat(idioma): escolha de idioma e país do calendário; textos em espanhol` e push.

### Tarefa 2: Calendário com regras nacionais (o Brasil vira a primeira)

**Arquivos:**
- Criar:
  - `app/lib/features/liturgy/calendar_rules.dart`
  - `app/lib/features/liturgy/labels.dart`
  - `app/lib/features/liturgy/labels_pt.dart`
- Modificar:
  - `app/lib/features/liturgy/calendar.dart`: `_temporal`, `_place` (linhas ~503-590) e `dayOf`;
  - `app/lib/features/liturgy/dates.dart`: `epiphanyBr`, `baptismBr`, `ascensionBr`;
  - `app/lib/features/liturgy/liturgy_providers.dart`.
- Teste: `app/test/features/liturgy/calendar_rules_test.dart`.

**Interfaces que esta tarefa cria:**

```dart
enum EpiphanyRule { jan6, sundayJan2to8 }
class CalendarRules {
  const CalendarRules({required this.code, required this.epiphany,
    required this.ascensionOnSunday, required this.corpusOnSunday,
    this.toSunday = const {}, this.immaculateKeepsAdventSunday = false,
    this.allSaintsSaturdayWhenNov2Sunday = false,
    this.proper = const [], this.removed = const {}});
  final String code;                 // 'BR', 'MX', 'ROMANO'...
  final EpiphanyRule epiphany;
  final bool ascensionOnSunday, corpusOnSunday;
  final Set<String> toSunday;        // ids do santoral levados ao domingo
  final bool immaculateKeepsAdventSunday, allSaintsSaturdayWhenNov2Sunday;
  final List<SantoralEntry> proper;  // próprio nacional (soma ou substitui pelo id)
  final Set<String> removed;         // ids do geral que o país não celebra
}
const brazilRules = CalendarRules(code: 'BR', epiphany: EpiphanyRule.sundayJan2to8,
  ascensionOnSunday: true, corpusOnSunday: false,
  toSunday: {'peter_and_paul_apostles','assumption_of_the_blessed_virgin_mary','all_saints'},
  immaculateKeepsAdventSunday: true, allSaintsSaturdayWhenNov2Sunday: true);
const romanRules = CalendarRules(code: 'ROMANO', epiphany: EpiphanyRule.jan6,
  ascensionOnSunday: false, corpusOnSunday: false);

abstract class LiturgyLabels {
  String weekday(int wd);                      // 1 = domingo
  String temporal(String id, LiturgicalTime t); // todos os ids gerados em _temporal
  String saint(String id, String fallback);     // nome do santoral
}
LiturgicalDay dayOf(DateTime date, Santoral santoral,
    {CalendarRules rules = brazilRules, LiturgyLabels labels = const PtLabels()});
```

- `dates.dart` ganha `epiphany(int y, EpiphanyRule r)`, `baptism(int y, EpiphanyRule r)` e `ascension(int y, bool onSunday)`. Os nomes antigos `*Br` ficam como atalhos para o Brasil, para não quebrar os chamadores.
- `timeOf` passa a receber as regras: o fim do tempo do Natal depende da Epifania e do Batismo.
- Na hora de montar o santoral, a regra soma o `proper` e tira o `removed`.

- [ ] **Passo 1:** escrever `calendar_rules_test.dart`.
  - `brazil_rules_identical_to_today`: para cada dia de 2024 a 2032, `dayOf(d, s)` (padrão) e `dayOf(d, s, rules: brazilRules)` dão o mesmo `id`, `name`, `rank`, `color` e `readingsKey`.
  - `roman_epiphany_jan6`: `romanRules`, 2027 → Epifania em 6/1, Ascensão na quinta 6/5/2027.
  - `roman_peter_paul_on_29_06`: em 2027 cai na terça 29/6.
- [ ] **Passo 2:** rodar. Esperado: FALHA (`CalendarRules` não existe).
- [ ] **Passo 3:** fazer a refatoração.
  - Cada `case` que hoje está fixo em `_place` passa a ler um campo de `CalendarRules`. O comportamento do Brasil é idêntico.
  - Os textos em português de `_temporal` e `_weekdays` vão para `PtLabels` (`labels_pt.dart`), copiados letra por letra.
  - Os provedores passam a usar `calendarCountryProvider` e um mapa `rulesByCode` (Tarefa 4). O rótulo segue `appLanguageProvider`.
- [ ] **Passo 4:** rodar `flutter test test/features/liturgy`. Esperado: os testes novos e todos os antigos (`calendar_test`, `dates_test`, `review_fixes_test`…) PASSAM.
- [ ] **Passo 5:** commit `refactor(liturgia): regras nacionais; Brasil sem mudança` e push.

### Tarefa 3: Nomes da liturgia em espanhol e leituras em espanhol

**Arquivos:**
- Criar:
  - `app/lib/features/liturgy/labels_es.dart`
  - `app/assets/conteudo/es/santoral_nombres.json` (id → nome, para os 229 ids de `santoral.json` mais os 2 móveis)
  - `app/lib/features/liturgy/refs_es.dart`
- Modificar:
  - `readings.dart` (exibir pela função de referência do idioma);
  - `liturgy_providers.dart` (`cnbbUrl` vira `readingsUrlFor(AppLanguage)`).
- Teste: `app/test/features/liturgy/labels_es_test.dart`.

**Interfaces:**
- `class EsLabels implements LiturgyLabels`
- `String refEs(String refPt)`:
  - troca as abreviações dos livros: Sl→Sal, Jo→Jn, At→Hch, Tg→Sant, 1Pd→1Pe, 2Pd→2Pe, 1Jo→1Jn, 2Jo→2Jn, 3Jo→3Jn, Jó→Job, Pr→Prov, Ct→Cant, Sb→Sab, Br→Bar, Gl→Gál, Fl→Flp, Cl→Col, Tt→Tit, Hb→Heb, Jr→Jer, Mq→Miq, Ag→Ag, Ab→Abd, Jn(Jonas)→Jon, Ne→Neh, Ecl→Ecl, Eclo→Eclo, Lm→Lam, 1Tm→1Tim, 2Tm→2Tim, 1Ts→1Tes, 2Ts→2Tes, Rm→Rom, Gn→Gén, Lv→Lev, Nm→Núm, Js→Jos, Jz→Jue, 1Rs→1Re, 2Rs→2Re, Est→Est, Tb→Tob, Jt→Jdt;
  - salmos: de `Sl 90(91),1-2` escolhe a numeração dos lecionários de língua espanhola. **O construtor confere a convenção em 2 fontes** (por exemplo, o leccionario da CEE e o da CEM) antes de fixar, e registra a decisão em `docs/pesquisa/leituras-es.md`;
  - o separador `Mt 18,1-5` vira `Mt 18, 1-5`.
- `readingsUrlFor(AppLanguage.es)` = `https://www.vaticannews.va/es/evangelio-de-hoy.html`.

- [ ] **Passo 1:** escrever o teste:
  - `refEs('Jo 3,16-18') == 'Jn 3, 16-18'`;
  - `refEs('At 2,1-11') == 'Hch 2, 1-11'`;
  - todos os `ref` de `leituras.json` convertem sem sobrar abreviação desconhecida, varrendo o arquivo;
  - `EsLabels().temporal('christmas', …) == 'Natividad del Señor'`;
  - `EsLabels` tem nome para todo id gerado por `_temporal` em 2024 a 2032 (varrer `dayOf` com `labels: EsLabels()`; nenhum nome vazio e nenhum igual ao do `PtLabels`, exceto nomes próprios);
  - `roman_calendar_every_day_has_readings`: `romanRules`, de 2026 a 2030, todo dia tem `readingsFor` diferente de null.
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** escrever `EsLabels`, `santoral_nombres.json` e `refEs`.
  - Usar os nomes oficiais do Calendario Romano General em espanhol (por exemplo, "San Basilio Magno y San Gregorio Nacianceno, obispos y doctores de la Iglesia").
  - Anotar as fontes em `docs/pesquisa/leituras-es.md`.
- [ ] **Passo 4:** rodar `flutter test`. Esperado: PASSA.
- [ ] **Passo 5:** commit `feat(liturgia): nomes e referências em espanhol` e push.

### Tarefa 4: Calendários dos 21 países

**Arquivos:**
- Criar:
  - `app/assets/conteudo/calendarios/<pais>.json`, um por código da lista. Cada um tem as regras (`epifania`, `ascension_domingo`, `corpus_domingo`, `al_domingo`) e o próprio (`propio`: lista no formato de `santoral.json`, com `nombre`), mais `quitar`.
  - `app/lib/features/liturgy/rules_loader.dart` (`CalendarRules rulesFromJson(String)` e `rulesByCodeProvider`).
  - Leituras próprias das festas nacionais em `app/assets/conteudo/leituras_propias.json`, com chave `<pais>.<id>`.
  - `docs/pesquisa/calendarios-es/<pais>.md`: fontes com link e data, e as divergências encontradas.
- Teste: `app/test/features/liturgy/national_calendars_test.dart`.

**Fontes:**
- o calendário litúrgico oficial publicado pela conferência de bispos de cada país (diretório ou ordo);
- gcatholic.org, para cruzar.

Os países de conferência rigorosa (`MX CO AR ES PE US`) usam 2 fontes e conferem 2026, 2027 e 2028 completos. Os demais conferem por amostragem: as festas próprias e as transferências.

- [ ] **Passo 1:** pesquisar e escrever primeiro os 6 países rigorosos, `docs/pesquisa/calendarios-es/` e o JSON de cada um.
- [ ] **Passo 2:** escrever os testes dos 6 países. Pelo menos 8 datas conhecidas por país, em 2 anos, tiradas das fontes. Os exemplos abaixo devem ser **confirmados na pesquisa**; se a fonte disser outra coisa, vale a fonte:
  - `MX`: 12/12 Guadalupe com grau de solenidade/festa conforme a CEM;
  - `AR`: 8/5 Luján;
  - `CO`: 9/7 Chiquinquirá;
  - `PE`: 30/8 Santa Rosa (solenidade no Peru);
  - `ES`: 25/7 Santiago (solenidade) e 12/10 Pilar;
  - `US`: Ascensão no domingo na maior parte das províncias.
  - Mais `national_proper_always_has_readings`: para todos os países, de 2026 a 2030, todo dia tem leituras (próprias ou do dia de semana).
- [ ] **Passo 3:** rodar. Esperado: PASSA depois de escrever o `rules_loader`.
- [ ] **Passo 4:** commit `feat(liturgia): calendários de México, Colômbia, Argentina, Espanha, Peru e EUA` e push.
- [ ] **Passo 5:** repetir os passos 1 a 4 para os outros 15 países: amostragem, pelo menos 3 datas por país. Commit `feat(liturgia): calendários dos demais países de língua espanhola`.

### Tarefa 5: Terço e orações em espanhol

**Arquivos:**
- Criar:
  - `app/assets/conteudo/es/terco.json` e `app/assets/conteudo/es/oracoes.json` (mesma estrutura e mesmos ids dos arquivos em português);
  - `docs/pesquisa/oracoes-es.md`: para cada oração fixa, as 2 fontes com link e o texto conferido.
- Modificar:
  - `app/lib/features/rosary/rosary_content.dart:77`;
  - `app/lib/features/prayers/prayers_content.dart:167-175`;
  - o carregamento passa por `String contentPath(String file, AppLanguage l)`: `es` → `assets/conteudo/es/<file>`, `pt` → `assets/conteudo/<file>`.
- Teste: `app/test/features/rosary/content_es_test.dart`.

- [ ] **Passo 1:** escrever o teste:
  - os ids de `es/terco.json` e `es/oracoes.json` são exatamente os mesmos dos arquivos pt;
  - nenhum texto vazio;
  - o terço completo em espanhol monta com `buildRosary` sem erro nos 3 tipos;
  - a tela do terço com `AppLanguage.es` mostra "Dios te salve, María".
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** escrever o conteúdo.
  - Orações fixas: Señal de la Cruz, Credo de los Apóstoles, Padre Nuestro, Ave María, Gloria, Oh Jesús mío, Salve, Coronilla de la Divina Misericordia e as demais de `oracoes.json`. Cada uma é conferida em 2 fontes, conforme as Regras gerais.
  - Mistérios e meditações: escritos em espanhol natural, não traduzidos palavra por palavra.
  - Ligar o `contentPath`.
- [ ] **Passo 4:** um revisor separado (subagente novo) lê `oracoes-es.md` contra as fontes e os textos dos mistérios só para naturalidade. Corrigir o que ele apontar.
- [ ] **Passo 5:** rodar `flutter test`. Esperado: PASSA. Commit `feat(conteúdo): terço e orações em espanhol` e push.

### Tarefa 6: Santos do dia e novenas em espanhol

**Arquivos:**
- Criar:
  - `app/assets/conteudo/es/santos.json`: as mesmas 366 chaves MMDD, mais as chaves `<pais>.<id>` para os santos próprios nacionais da Tarefa 4;
  - `app/assets/conteudo/es/novenas.json`: as novenas atuais mais a `guadalupe` (festa 12/12; começa em 3/12).
- Modificar: a tela do santo do dia, para usar o texto próprio do país (`<pais>.<id>`) quando o dia for de santo próprio, senão o MMDD.
- Teste: `app/test/features/prayers/saints_es_test.dart`.

- [ ] **Passo 1:** escrever o teste:
  - 366 chaves;
  - todo santo próprio de todos os países tem texto;
  - a novena de Guadalupe tem 9 dias e aparece de 3 a 11/12;
  - no `MX`, em 12/12, o cartão do santo mostra o texto de Guadalupe.
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** escrever os textos em lotes de ~60 dias. São reescritos em espanhol natural, a partir do pt, e só com fatos que a fonte confirma. Na dúvida, o texto fica mais curto.
- [ ] **Passo 4:** um revisor separado confere os fatos (datas, lugares, títulos) por amostragem de 1 em cada 5, mais todos os santos próprios nacionais. Corrigir.
- [ ] **Passo 5:** rodar `flutter test`. Esperado: PASSA. Commit `feat(conteúdo): santos do dia e novenas em espanhol` e push.

### Tarefa 7: Vozes em espanhol

**Arquivos:**
- Modificar:
  - `tool/audio/gerar_voz.py`: aceita `--idioma es`, lê `app/assets/conteudo/es/terco.json` e grava em `app/assets/audio/es_<voz>/`;
  - `ORDINAIS` e `ADJETIVO` em espanhol (primer, segundo…; Gozoso, Luminoso, Doloroso, Glorioso);
  - `app/lib/features/audio/clips.dart` e `audio_prefs.dart`.
- Teste: `app/test/features/audio/clips_es_test.dart`.

**Interfaces:**
- `String clipAsset(RosaryStep step, RosaryVoice voice, AppLanguage lang)`: com `es`, o caminho é `assets/audio/es_${voice.name}/…`.
- As opções de voz continuam sendo masculina e feminina (`RosaryVoice.leo` e `RosaryVoice.elena`); em espanhol elas apontam para as vozes `es_leo` e `es_elena`.

- [ ] **Passo 1:** escrever o teste: para todo passo dos 3 tipos de terço, `clipAsset(…, AppLanguage.es)` aponta para um arquivo que existe em disco.
- [ ] **Passo 2:** escolher 2 vozes latino-americanas neutras na biblioteca da ElevenLabs (uma masculina e uma feminina). Gerar uma amostra da Ave María em cada candidata, ouvir e escolher. Estimar o custo antes de gerar tudo; se passar de US$ 6, parar e perguntar ao dono.
- [ ] **Passo 3:** gerar os 32 trechos por voz com o mesmo acabamento de hoje (-16 LUFS, mono, 64 kbps).
- [ ] **Passo 4:** rodar `flutter test`. Esperado: PASSA. Commit `feat(áudio): vozes do terço em espanhol` e push. As vozes brutas ficam fora do git, como hoje.

### Tarefa 8: Ajustes de idioma e país

**Arquivos:**
- Modificar: `app/lib/features/me/me_screen.dart` e `display_settings.dart`, com dois itens novos:
  - "Idioma": Automático / Português / Español;
  - "País do calendário": Automático / Brasil / os 21 países em ordem alfabética do idioma / Calendário Romano Geral.
- Teste: `app/test/features/me/language_settings_test.dart`.

- [ ] **Passo 1:** escrever o teste:
  - escolher Español muda a aba Hoje para espanhol na hora, sem reiniciar o app;
  - escolher o país `AR` muda o calendário (8/5 vira Luján);
  - "Automático" volta a seguir o celular;
  - a escolha fica guardada depois de reabrir o app.
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** implementar com `pref.language` e `pref.calendarCountry` (Tarefa 1).
- [ ] **Passo 4:** rodar. Esperado: PASSA. Commit `feat(ajustes): idioma e país do calendário` e push.

### Tarefa 9: Avisos, widget e telas em espanhol

**Arquivos:**
- Modificar:
  - `app/lib/features/reminders/reminder_sync.dart` e `app/lib/features/home_widget/widget_sync.dart`: reagendar e atualizar quando `appLanguageProvider` mudar;
  - os textos de ofertas e de dias especiais em `app/lib/features/offering/` que ainda saiam em português.
- Teste: `app/test/features/reminders/reminders_language_test.dart` e `app/test/features/shell/spanish_layout_test.dart`.

- [ ] **Passo 1:** escrever os testes:
  - `reminders_resync_on_language_change`: com o lembrete agendado em pt, mudar para es reagenda com o título em espanhol (`fake_notifier`);
  - o widget mostra o texto em espanhol;
  - `spanish_no_overflow_small_screen`: cada aba principal e cada tela do terço, em 320×640 com fonte 1,3×, sem erro de estouro (`tester.takeException()` nulo).
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** implementar. Onde o texto estourar, encurtar a frase no `app_es.arb` antes de mexer no layout.
- [ ] **Passo 4:** rodar `flutter test`. Esperado: tudo PASSA. Commit `feat: avisos, widget e telas conferidos em espanhol` e push.

### Tarefa 10: Site, loja e versão 1.1.0

**Arquivos:**
- Criar:
  - `site/privacidad.html` e `site/terminos.html` (mesmo conteúdo das páginas em português, em espanhol);
  - `docs/loja/ficha-es.md`:
    - Play: `es-419`, `es-ES` e `es-US`;
    - Apple: `es-MX` e `es-ES`;
    - nome (até 30 caracteres), descrição curta e longa, subtítulo, palavras de busca, textos das 4 ofertas;
  - as fotos em espanhol em `docs/loja/saida-es/` e `saida-iphone-es/`.
- Modificar:
  - `docs/loja/montar_imagens*.py`: aceitam o idioma;
  - `app/pubspec.yaml`: `version: 1.1.0+5`.

- [ ] **Passo 1:** pesquisar palavras de busca ("santo rosario", "rosario", "liturgia diaria", "evangelio del día"…) e propor 2 opções de nome. **Parar e levar ao dono** para escolher.
- [ ] **Passo 2:** escrever a ficha e as páginas do site. Conferir o site com `tool/site/conferir_site.py`.
- [ ] **Passo 3:** gerar as fotos com o app em espanhol (`telas-loja.yml` com idioma `es`) e montar com os scripts.
- [ ] **Passo 4:** subir a versão, rodar `flutter test` (esperado: tudo PASSA), gerar o APK de teste em `C:\appcatolico\apk-teste\Rosario-Vivo-1.1.0-espanhol.apk` e avisar o dono para testar com o celular em espanhol.
- [ ] **Passo 5:** commit `chore: versão 1.1.0, site e ficha da loja em espanhol` e push.

**O envio às lojas não faz parte deste plano.** Depois do "tá ok" do dono e da aprovação da 1.0.0, um passo à parte cuida de:
- publicar o site;
- preencher as fichas em espanhol nas duas lojas;
- traduzir as ofertas;
- abrir os países na Play;
- enviar a 1.1.0.

Cada envio é confirmado com o dono.
