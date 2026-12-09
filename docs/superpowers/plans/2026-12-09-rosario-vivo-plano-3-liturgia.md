# Rosário Vivo — Plano 3: liturgia do dia — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** A aba Hoje mostra, sem internet, o dia litúrgico do Brasil: a celebração (com o grau: solenidade, festa, memória), a cor, o tempo e a semana, o ano A/B/C e I/II, as **referências** das leituras da missa (1ª leitura, salmo, 2ª leitura, evangelho), com um botão para ler o texto no site da CNBB e a lista dos próximos 7 dias.

**Architecture:** O calendário é **calculado no próprio app, em Dart**, reescrito a partir do romcal (licença MIT; os créditos ficam na aba Eu). Ele tem três peças:
- as datas móveis e os tempos (`dates.dart`);
- o santoral fixo do Calendário Romano Geral e do Brasil, num arquivo de dados (`santoral.json`);
- a regra de precedência e transferência (`calendar.dart`), que escolhe a celebração do dia.

Cada dia recebe uma **chave de leituras** no formato da tabela malbq/lectionary (por exemplo `ordinary.week14.3.odd`, `lent.week6.1.a`, `1012`). As referências ficam em `leituras.json`, montado por um script nosso que guarda **só as referências**, nunca o texto. O script também confere a tabela contra uma segunda fonte e gera a lista de divergências para revisão.

**Tech Stack:** o dos Planos 1 e 2, mais `url_launcher` para o link da CNBB (consultar o Context7 antes de usar). Scripts de dados em Python, como `tool/audio/`.

**Spec:** `C:/appcatolico/docs/superpowers/specs/2026-12-09-rosario-vivo-design.md` (seções 8.3, 8.7 e 8.11).

**Pesquisa de fontes (09/12/2026), clonadas só para leitura em `scratchpad/fontes/`:**
- **romcal** (github.com/romcal/romcal, MIT):
  - `rites/roman1969/src/calendars/general-roman/index.ts` (santoral geral);
  - `regions/americas` e `countries/brazil/index.ts` (próprio do Brasil, com as fontes dos diretórios litúrgicos);
  - `locales/pt-br.ts` (nomes);
  - `__tests__/brazil-calendar.test.ts`, `dates.test.ts`, `occurrence-transfers.test.ts` (datas esperadas que viram nossos testes).
- **malbq/lectionary** (`data/pt_BR.json`, 748 dias, formato brasileiro "Sl 90(91),1-2.3-4 (R. 11)"):
  - Contém o texto da CNBB. **Extrair só as referências.**
  - Tem erros conhecidos: lixo no fim da referência, como "Hb 1,1-6 1".
  - **Faltam festas**: 0624 São João Batista, 0629 Pedro e Paulo, 0514 Matias, 0703 Tomé, 0722 Maria Madalena, 0725 Tiago, 0810 Lourenço, 0824 Bartolomeu, 0921 Mateus, 1130 André, entre outras.
- **LiturgicalCalendarAPI** (Apache-2.0), `jsondata/sourcedata/rite/roman/lectionary/*/en.json`:
  - Segunda fonte, em inglês, com Salmos na numeração hebraica.
  - Completa no Advento, Natal, Quaresma, Páscoa, domingos do ano A e em 101 santos.
  - Quase vazia nos domingos B/C e nos dias de semana do Tempo Comum ano I.
- **Brasil** (confirmado pelo romcal e pelo gcatholic.org para 2027):
  - Vão para o domingo: Epifania (domingo entre 2 e 8/1), Ascensão (7º domingo da Páscoa), Pedro e Paulo (domingo entre 28/6 e 4/7, salvo se 29/6 for domingo), Assunção e Todos os Santos.
  - Ficam na data: Corpus Christi (quinta-feira), Imaculada Conceição, São José e Aparecida (solenidade em 12/10).
  - Datas esperadas em 2027: Epifania 3/1, Ascensão 9/5, Corpus Christi 27/5, Pedro e Paulo 4/7, Assunção 15/8, Todos os Santos 7/11.

## Global Constraints
- Tudo dos Planos 1 e 2 continua valendo: sem anúncio, sem conta, sem internet para usar, textos em `app_pt.arb`, letras mínimas, `enableFeedback: false`.
- **Nunca mostrar o texto das leituras** (direitos da CNBB). Só a referência no formato brasileiro, por exemplo "Lc 1,26-38".
- **Botão "Ler no site da CNBB"**: abre `https://www.cnbb.org.br/liturgia-diaria/` no navegador. É o único uso de internet da aba, e é opcional.
- **"Liturgia sempre certa":**
  - nenhum dia de 2026 a 2050 pode ficar sem celebração, sem cor ou sem chave de leituras (teste de varredura);
  - se faltar uma referência, a tela mostra só o botão da CNBB, nunca um campo vazio ou errado.
- Cálculo com datas só de dia (`DateTime.utc(y, m, d)`), para não sofrer com fuso e horário de verão.
- Grátis: hoje e os **próximos 7 dias**. O mês inteiro é do Apoiador (Plano 5).
- O **texto do santo do dia** é do Plano 4. Aqui aparece só o nome do santo do dia, com o grau.
- Créditos na aba Eu:
  - "Calendário calculado com base no romcal (licença MIT)."
  - "Referências das leituras conferidas com malbq/lectionary e LiturgicalCalendarAPI."
- Push no GitHub ao fim de cada tarefa. APK de teste só no fim do plano.

## Review Focus
1. **Colisões e transferências.** Em 2027, a Anunciação (25/3) cai na Quinta-feira Santa e vai para segunda, 5/4. São José em 19/3/2028 cai num domingo da Quaresma e vai para segunda, 20/3. A Imaculada em 8/12/2030 cai num domingo do Advento e vai para segunda, 9/12. (Task 2, teste `transfers_when_impeded`.)
2. **Batismo do Senhor quando a Epifania cai em 7 ou 8/1:** passa para a segunda-feira, e o Tempo Comum começa na terça. (Task 1, teste `baptism_monday_after_late_epiphany`.)
3. **Virada do dia à meia-noite com o app aberto, e o app voltando do segundo plano:** a aba Hoje troca de dia. (Task 4, teste `today_follows_current_day`.)
4. **Dia sem referência na tabela:** aparece o botão da CNBB, nunca uma lista vazia. (Task 4, teste `missing_readings_show_cnbb_only`.)
5. **Anos extremos:** a Páscoa mais cedo (22/3, por exemplo em 2285) e a mais tarde (25/4, em 2038) calculam certo, e a semana do Tempo Comum depois de Pentecostes é contada para trás a partir de Cristo Rei (34ª). (Task 1, testes `easter_extremes` e `ordinary_week_after_pentecost`.)

---

### Task 1 (Tarefa 1): Datas móveis, tempos, semanas e ciclos

**Files:**
- Create: `app/lib/features/liturgy/dates.dart`
- Test: `app/test/features/liturgy/dates_test.dart`

**Interfaces:**
- Produces:
  - `enum Season { advent, christmas, ordinary, lent, triduum, easter }`
  - `DateTime easter(int year)`: algoritmo de Meeus/Jones/Butcher, em UTC.
  - `class LiturgicalTime { final Season season; final int week; final int weekday; final String sundayCycle; final int weekdayYear; }`:
    - `weekday` vai de 1 (domingo) a 7 (sábado);
    - `sundayCycle` é `'a'`, `'b'` ou `'c'`;
    - `weekdayYear` é `1` (ímpar) ou `2` (par).
  - `LiturgicalTime timeOf(DateTime date)`:
    - O ano litúrgico começa no 1º domingo do Advento.
    - Ciclo: ano civil em que o ano litúrgico termina, com `% 3`: 1 → a, 2 → b, 0 → c. Assim, o Advento de 2025 abre o ano A (2026) e o de 2026 abre o ano B (2027).
    - Ano dos dias de semana: ímpar → 1.
    - A Quaresma começa na Quarta-feira de Cinzas, que é a semana 0.
    - O Tríduo vai da quinta à noite até o sábado. No dia civil, tratar quinta, sexta e sábado santos como `triduum`.
    - Tempo Comum antes da Quaresma: semanas 1 em diante, contadas a partir do Batismo.
    - Tempo Comum depois de Pentecostes: `34 - semanas até o sábado antes do 1º domingo do Advento`.
  - `DateTime epiphanyBr(int year)`: domingo entre 2 e 8/1.
  - `DateTime baptismBr(int year)`: domingo depois da Epifania, ou segunda-feira se a Epifania cair em 7 ou 8/1.
  - `DateTime ascensionBr(int year)`: Páscoa + 42.
  - `DateTime pentecost(int year)`: Páscoa + 49.
  - `DateTime firstAdvent(int year)`: 4º domingo antes de 25/12.

- [ ] **Step 1: Testes que falham**
  - `easter_known`: 2026-04-05, 2027-03-28, 2028-04-16, 2029-04-01, 2030-04-21.
  - `easter_extremes`: 2285-03-22 e 2038-04-25.
  - `brazil_moveable_2027`: Epifania 2027-01-03, Ascensão 2027-05-09, Cinzas 2027-02-10, Pentecostes 2027-05-16, 1º do Advento 2027-11-28.
  - `baptism_monday_after_late_epiphany`: em 2029 a Epifania cai em 7/1 e o Batismo em segunda, 8/1. A terça, 9/1, é `ordinary` semana 1 com weekday 3.
  - `cycles`:
    - 2026-12-09 → ciclo `b`, ano 1 (o Advento de 2026 abre o ano B e o ano ímpar de 2027);
    - 2026-06-10 → ciclo `a`, ano 2.
  - `ordinary_week_after_pentecost`:
    - 2027-05-17 (segunda depois de Pentecostes) → `ordinary`, com a semana calculada para trás a partir de Cristo Rei em 2027-11-21 (semana 34). Valor esperado: 7.
    - 2027-11-21 → semana 34, domingo.
  - `lent_and_triduum`:
    - 2027-02-10 → `lent` semana 0, weekday 4;
    - 2027-03-21 → `lent` semana 6, domingo (Ramos);
    - 2027-03-26 → `triduum`;
    - 2027-03-28 → `easter` semana 1, domingo.
- [ ] **Step 2:** rodar e ver falhar.
- [ ] **Step 3:** implementar.
- [ ] **Step 4:** `flutter test` todo verde e `flutter analyze` limpo.
- [ ] **Step 5:** commit `feat(liturgia): datas móveis, tempos, semanas e ciclos` e push.

### Task 2 (Tarefa 2): Santoral do Brasil e precedência

**Files:**
- Create: `tool/liturgia/santoral.py`, que gera `app/assets/conteudo/santoral.json` a partir dos arquivos do romcal (geral + Américas + Brasil, nomes do `pt-br.ts`).
- Create: `app/lib/features/liturgy/calendar.dart`
- Test: `app/test/features/liturgy/calendar_test.dart`

**Interfaces:**
- Consumes: Task 1.
- Produces:
  - `enum Rank { solemnity, feast, memorial, optionalMemorial, sunday, weekday }`
  - `enum LitColor { green, white, red, purple, rose }`
  - `class Celebration { final String id; final String name; final Rank rank; final LitColor color; }`
  - `class LiturgicalDay`, com os campos:
    - `final DateTime date;`
    - `final LiturgicalTime time;`
    - `final Celebration main;`
    - `final List<Celebration> optional;`, as memórias facultativas do dia;
    - `final String readingsKey;`
  - `LiturgicalDay dayOf(DateTime date, Santoral santoral)`, que segue a Tabela de precedência das Normas Universais (n. 59), simplificada nos graus acima.
  - `santoralProvider`: um `FutureProvider` que lê o asset.
  - `liturgicalDayProvider(DateTime)`: um provider com família.
  - Formato do `santoral.json`: `[{ "id", "nome", "mes", "dia", "grau": "solenidade|festa|memoria|facultativa", "cor" }]`, mais as datas móveis próprias (Sagrado Coração, Imaculado Coração, Cristo Rei, Sagrada Família) tratadas em código.
- Regras pinadas:
  - Solenidade impedida por domingo do Advento, da Quaresma ou da Páscoa, pela Semana Santa ou pela Oitava da Páscoa: vai para o 1º dia livre seguinte (a Anunciação vai para a segunda depois do 2º domingo da Páscoa). São José na Semana Santa vai para o sábado anterior.
  - Memórias na Quaresma e de 17 a 24/12 viram só lembrança: o dia continua sendo o dia de semana, e o nome vai em `optional`.
  - Festa do Senhor que cai no domingo do Tempo Comum (Transfiguração, Exaltação da Santa Cruz, Dedicação de Latrão) toma o lugar do domingo.
  - Cores: Advento e Quaresma roxo; 3º domingo do Advento e 4º da Quaresma `rose`; Tempo Comum verde; Natal e Páscoa branco; Domingo de Ramos, Sexta-feira Santa, Pentecostes e mártires vermelho.

- [ ] **Step 1: Testes que falham**
  - `brazil_2027`: Pedro e Paulo em 2027-07-04 (solenidade, vermelho); Assunção em 2027-08-15; Todos os Santos em 2027-11-07; Corpus Christi em 2027-05-27; Aparecida em 2027-10-12 (solenidade, branco); Anchieta em 2027-06-09 (memória); Santa Dulce em 2027-08-13 (memória).
  - `transfers_when_impeded`: Anunciação em 2027-04-05; São José em 2028-03-20; Imaculada em 2030-12-09.
  - `lent_memorial_is_commemoration`: em 2027-03-17 (São Patrício, facultativa) `main` é o dia de semana da Quaresma, roxo, e o nome do santo aparece em `optional`.
  - `lord_feast_on_sunday`: Transfiguração em 2028-08-06, que é domingo → `main.id == 'transfiguration'`, branco.
  - `rose_sundays`: 2026-12-13 (3º do Advento) e 2027-03-07 (4º da Quaresma) → `rose`.
  - `romcal_brazil_cases`: copiar os casos de datas do `__tests__/brazil-calendar.test.ts` do romcal, só datas e ids esperados.
  - `sweep_2026_2050`: para cada dia de 2026-01-01 a 2050-12-31, `dayOf` devolve `main` com nome não vazio e `readingsKey` não vazia.
- [ ] **Step 2:** rodar e ver falhar.
- [ ] **Step 3:** gerar o `santoral.json` pelo script e implementar o `calendar.dart`, com as chaves de leitura no formato do malbq:
  - Advento, Natal, Quaresma e Páscoa: `<tempo>.week<N>.<dia>` + `.a/.b/.c` no domingo;
  - Tempo Comum: `ordinary.week<N>.<dia>.odd|even`, e domingo `.a/.b/.c`;
  - santos: `MMDD`;
  - solenidades móveis: `ascension.<c>`, `corpusChristi.<c>`, `mostHolyTrinity.<c>`, `holyFamily.<c>`, `baptism.<c>`, `epiphany`, `assumption.day`, `1225.day`, `sacredHeartOfJesus.<c>`, `immaculateHeartOfMary`.
- [ ] **Step 4:** `flutter test` todo verde e `flutter analyze` limpo.
- [ ] **Step 5:** commit `feat(liturgia): santoral do Brasil e precedência` e push.

### Task 3 (Tarefa 3): Tabela de referências das leituras e conferência

**Files:**
- Create: `tool/liturgia/leituras.py`. Ele lê o `pt_BR.json` do malbq e o lecionário `en.json` da LiturgicalCalendarAPI, e escreve:
  - `app/assets/conteudo/leituras.json`: `{ chave: { "titulo", "leituras": [ { "tipo": "1a|salmo|2a|evangelho|aclamacao?", "ref", "refBreve?" } ] } }`, sem nenhum texto;
  - `tool/liturgia/conferencia.md`: para cada chave, "confere", "diverge (detalhe)" ou "sem 2ª fonte".
- Create: `tool/liturgia/faltantes.json`, com as festas que faltam no malbq (0624, 0629, 0514, 0703, 0722, 0725, 0810, 0824, 0921, 1130 e as outras que o teste de cobertura apontar), preenchidas a partir da LiturgicalCalendarAPI convertida para o formato brasileiro.
- Create: `app/lib/features/liturgy/readings.dart`
- Test: `app/test/features/liturgy/readings_test.dart`

**Interfaces:**
- Consumes: `LiturgicalDay.readingsKey` (Task 2).
- Produces:
  - `class Reading { final String kind; final String ref; final String? shortRef; }`
  - `readingsProvider`: um `FutureProvider<Map<String, List<Reading>>>`.
  - `List<Reading>? readingsFor(LiturgicalDay d, Map<String, List<Reading>> table)`:
    - tenta a chave exata;
    - depois a chave sem o sufixo de ciclo;
    - depois `null`.
- Regras de limpeza da referência:
  - tirar números soltos no fim ("Hb 1,1-6 1" → "Hb 1,1-6");
  - manter "Sl 90(91),..." e o refrão "(R. 11)";
  - nas leituras com forma longa e breve, `ref` = longa e `refBreve` = breve.
- Conversão para conferir:
  - livros do inglês para as siglas brasileiras (tabela no script);
  - Salmo hebraico → litúrgico, que na faixa de 10 a 146 é o número hebraico menos 1, com as exceções de 9–10 e 114–116 e 147;
  - na comparação, ignorar o refrão e as letras de versículo ("8abc" vale como "8").

- [ ] **Step 1: Testes que falham**
  - `no_text_in_table`: nenhum valor do `leituras.json` tem mais de 80 caracteres nem quebra de linha.
  - `coverage_2026_2050`: para todo dia de 2026 a 2050, `readingsFor(dayOf(d))` não é nulo e tem evangelho. As exceções permitidas ficam numa lista explícita no teste. Comece vazia.
  - `known_refs`:
    - 2027-10-12 → evangelho "Jo 2,1-11";
    - Todos os Santos 2027 → "Mt 5,1-12a";
    - 2027-03-21 (Ramos A? 2027 é ano A? **conferir pelo ciclo da Task 1: 2027 = ano B a partir do Advento de 2026**) → a chave `lent.week6.1.b` existe.
  - `cleanup`: "Hb 1,1-6 1" vira "Hb 1,1-6".
- [ ] **Step 2:** rodar e ver falhar.
- [ ] **Step 3:** escrever o script, gerar a tabela e a conferência, e preencher o `faltantes.json` até a cobertura passar.
- [ ] **Step 4:** revisar a `conferencia.md`:
  - cada "diverge" é decidido e anotado no ledger como `Ruling:`;
  - os totais de "confere / diverge / sem 2ª fonte" vão no ledger.
- [ ] **Step 5:** `flutter test` todo verde e `flutter analyze` limpo.
- [ ] **Step 6:** commit `feat(liturgia): referências das leituras conferidas` e push.

### Task 4 (Tarefa 4): Aba Hoje com a liturgia e os próximos 7 dias

**Files:**
- Modify: `app/lib/features/today/today_screen.dart`, `app/lib/l10n/app_pt.arb`, `app/lib/features/me/me_screen.dart` (créditos), `app/pubspec.yaml` (`url_launcher` e os assets `santoral.json` e `leituras.json`).
- Create: `app/lib/features/liturgy/liturgy_card.dart`, `app/lib/features/liturgy/day_screen.dart` (rota `/hoje/dia/:data`), `app/lib/core/link_port.dart` (porta para abrir links, com versão falsa nos testes).
- Test: `app/test/features/liturgy/today_liturgy_test.dart`

**Interfaces:**
- Consumes: Tasks 2 e 3, e `currentDayProvider`.
- Produces:
  - `abstract class LinkPort { Future<bool> open(Uri uri); }` e `linkPortProvider`.
- Tela:
  - O cartão de liturgia fica no topo da aba Hoje:
    - faixa na cor litúrgica;
    - nome da celebração;
    - grau ("Solenidade", "Festa", "Memória");
    - linha "Tempo Comum · 14ª semana · Ano B · Ano I";
    - memórias facultativas;
    - lista das leituras ("1ª leitura: Is 2,1-5"; o salmo com o refrão);
    - botão "Ler no site da CNBB".
  - Embaixo, os "Próximos dias": 7 linhas (dia da semana, data, celebração, bolinha da cor). Tocar numa linha abre o mesmo cartão para aquele dia.
  - O cartão do terço do dia e o "Continuar o terço" continuam como estão.
- Textos novos no `app_pt.arb`:
  - graus: `rankSolemnity` "Solenidade", `rankFeast` "Festa", `rankMemorial` "Memória", `rankOptional` "Memória facultativa";
  - tempos: `seasonAdvent` "Advento", `seasonChristmas` "Tempo do Natal", `seasonOrdinary` "Tempo Comum", `seasonLent` "Quaresma", `seasonTriduum` "Tríduo Pascal", `seasonEaster` "Tempo Pascal";
  - leituras: `readingFirst` "1ª leitura", `readingPsalm` "Salmo", `readingSecond` "2ª leitura", `readingGospel` "Evangelho";
  - botões e títulos: `readOnCnbb` "Ler no site da CNBB", `nextDays` "Próximos dias";
  - créditos: `creditsCalendar` e `creditsReadings`, com os textos das Global Constraints.
- O nome da cor não aparece escrito. A cor vai na faixa, e a faixa tem `Semantics(label: 'Cor litúrgica: verde')` para leitor de tela.

- [ ] **Step 1: Testes que falham**
  - `today_shows_celebration`: com o dia fixo em 2027-10-12 → mostra "Bem-aventurada Virgem Maria da Conceição Aparecida", "Solenidade" e "Evangelho: Jo 2,1-11".
  - `today_follows_current_day`: trocar o `currentDayProvider` de 2027-10-11 para 2027-10-12 → o cartão muda.
  - `next_seven_days`: em 2027-10-12, mostra 7 linhas de 13/10 a 19/10. Tocar em 15/10 abre o cartão de Santa Teresa de Ávila (memória).
  - `cnbb_button_opens_link`: o botão chama a porta falsa com `https://www.cnbb.org.br/liturgia-diaria/`.
  - `missing_readings_show_cnbb_only`: com uma tabela vazia, não aparece nenhuma linha "Evangelho:", mas o botão da CNBB aparece.
  - `credits_on_me_screen`: a aba Eu mostra os dois créditos.
- [ ] **Step 2:** rodar e ver falhar.
- [ ] **Step 3:** implementar. A porta real usa `url_launcher` com `LaunchMode.externalApplication`. Se falhar, nada acontece além de um aviso curto (SnackBar "Não foi possível abrir o site.").
- [ ] **Step 4:** `flutter test` todo verde e `flutter analyze` limpo.
- [ ] **Step 5:** commit `feat(hoje): liturgia do dia e próximos dias` e push.

### Task 5 (Tarefa 5): Revisão final, APK e roteiro do dono
- [ ] Revisão do ramo inteiro por um revisor novo, com a Review Focus acima. Corrigir os pontos importantes com TDD.
- [ ] Gerar `C:/appcatolico/apk-teste/Rosario-Vivo-teste-plano-3.apk`.
- [ ] Roteiro do dono:
  - abrir a aba Hoje e conferir com a liturgia da paróquia ou da CNBB de hoje;
  - abrir 3 dos próximos dias e conferir;
  - tocar em "Ler no site da CNBB".
- [ ] A lista "sem 2ª fonte" da `conferencia.md` vira uma pendência para antes do lançamento (Plano 6): conferir à mão, por amostragem, no site da CNBB, ou pelo Diretório Litúrgico impresso se o dono comprar.
