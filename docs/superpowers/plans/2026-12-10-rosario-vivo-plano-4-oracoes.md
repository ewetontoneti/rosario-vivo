# Rosário Vivo — Plano 4: Orações, novenas, santo do dia e lembretes

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** A aba Orações ganha o devocionário (cerca de 60 orações, busca e favoritos) e cerca de 15 novenas com progresso; a aba Hoje mostra o santo do dia e a novena em andamento; o Eu ganha os lembretes locais (terço, Ângelus, novena, início de novena).

**Architecture:** O conteúdo é JSON embutido em `app/assets/conteudo/` (oracoes.json, novenas.json, santos.json), lido pelo `assetTextLoaderProvider` como no Plano 3. O estado da pessoa (favoritos, novena em andamento, ajustes de lembrete) fica no `shared_preferences`. Os lembretes reaproveitam o desenho do Sarça (`C:\appbiblia\app\lib\features\notifications\`): uma porta `NotifierPort` com versão falsa nos testes e um agendador que monta os próximos 7 dias.

**Tech Stack:** Flutter, Riverpod 3, go_router, shared_preferences, flutter_local_notifications + timezone + flutter_timezone (novos, mesmas versões do Sarça).

**Spec:** `docs/superpowers/specs/2026-12-09-rosario-vivo-design.md` (seções 4, 5, 8.3 santo do dia, 8.4, 8.5, 8.7, 8.11)

## Global Constraints
- Nenhuma oração, novena ou santo atrás de pagamento (seção 4).
- Sem internet para rezar; tudo embutido.
- Textos próprios ou tradicionais de domínio público; nada copiado de sites ou de outros apps; nada de revelações não aprovadas.
- Citações bíblicas no formato católico "Jo 3,16".
- Redação das orações igual à rezada hoje no Brasil; as orações que já estão em `terco.json` têm de ser idênticas nos dois arquivos.
- Letra grande: telas usam o tema do app, sem tamanho de letra fixo menor que o do corpo.
- Lembretes: locais, silenciosos, cada um desligável sozinho, desligados até a pessoa ligar; a permissão só é pedida quando a pessoa liga um.
- Português do Brasil, sem termos técnicos na tela.

## Review Focus
1. Novena começada e esquecida por dias: ao voltar, continua do dia em que parou, sem "perder" nada e sem travar.
2. Novena de festa móvel (Espírito Santo, Sagrado Coração): a data de início muda a cada ano e o aviso de início cai no dia certo.
3. Fuso do aparelho e virada de ano nos lembretes: o agendamento dos próximos 7 dias não pode repetir nem pular um dia.
4. Busca com e sem acento ("sao jose" acha "São José") e busca vazia.
5. Dia sem texto de santo (ou arquivo com defeito): o cartão de Hoje continua aparecendo, sem buraco.

---

### Task 1: Conteúdo (orações, novenas, santos) e o leitor do conteúdo

**Files:**
- Create: `app/assets/conteudo/oracoes.json`, `app/assets/conteudo/novenas.json`, `app/assets/conteudo/santos.json`
- Create: `app/lib/features/prayers/prayers_content.dart`
- Modify: `app/pubspec.yaml` (assets já cobrem a pasta? conferir)
- Test: `app/test/features/prayers/content_test.dart`

**Formatos:**
- oracoes.json: `{"categorias":[{"id","titulo"}], "oracoes":[{"id","titulo","categoria","texto"}]}`. Linhas de versículo e resposta usam "V." e "R." no começo da linha, separadas por `\n`.
- novenas.json: `{"novenas":[{"id","titulo","festa":{"mes","dia"} | {"movel":"pentecostes"|"sagradoCoracao"}, "abertura","dias":[9 × {"tema","texto"}], "oracaoFinal","encerramento":[ids de oracoes.json]}]}`.
- santos.json: `{"MMDD":{"nome","texto"}}`, texto de 60 a 120 palavras, só fatos bem estabelecidos.

**Interfaces:**
- Produces: `Prayer{id,title,category,text}`, `PrayerCategory{id,title}`, `PrayerBook{categories, prayers, byId}`, `Novena{id,title,feast,opening,days,closingPrayer,closing}`, `NovenaFeast` (fixa ou móvel) com `DateTime feastIn(int year)` e `DateTime startIn(int year)` = festa − 9 dias; `SaintOfDay{name,text}`; `parsePrayerBook(String)`, `parseNovenas(String)`, `parseSaints(String)`; providers `prayerBookProvider`, `novenasProvider`, `saintsProvider` (FutureProvider, pelo `assetTextLoaderProvider`).

- [ ] **Step 1: Escrever o conteúdo** (redatores em paralelo; eu reviso): 60 ± 5 orações em 6–8 categorias; 15 novenas (Natal, Aparecida, Imaculada Conceição, Santo Antônio, São José, São Judas Tadeu, Santa Rita, N. Sra. das Graças, N. Sra. do Carmo, N. Sra. de Fátima, Sagrado Coração, Espírito Santo, São Miguel, Santa Teresinha, São Francisco); santos para os 366 dias (os 206 dias do santoral obrigatoriamente; os outros com um santo do Martirológio Romano daquele dia, ou ausentes se não houver certeza).
- [ ] **Step 2: Testes que falham** em `content_test.dart`:
  - `every_terco_prayer_matches`: para cada id de `terco.json` que também existe em oracoes.json, o texto é idêntico.
  - `prayer_book_shape`: 55 ≤ orações ≤ 65; ids únicos; toda categoria existe e tem oração; nenhum texto vazio; nenhum "\d+:\d+" (citação protestante).
  - `novenas_shape`: 15 novenas; 9 dias cada; todo id de `encerramento` existe em oracoes.json.
  - `novena_dates`: Aparecida começa em 03/10; Natal em 16/12; Espírito Santo 2027 começa em 07/05/2027 (Pentecostes 16/05/2027 − 9); Sagrado Coração 2027 em 26/05/2027 (festa 04/06/2027 − 9).
  - `saints_cover_santoral`: toda data fixa de santoral.json tem santo; todas as chaves são datas válidas (0229 incluso); texto entre 40 e 160 palavras.
- [ ] **Step 3: Implementar** os tipos, leitores e providers.
- [ ] **Step 4: Rodar** `flutter test test/features/prayers/content_test.dart` → PASS.
- [ ] **Step 5: Commit** `feat(conteudo): orações, novenas e santo do dia`.

### Task 2: Aba Orações — devocionário, busca e favoritos

**Files:**
- Modify: `app/lib/features/prayers/prayers_screen.dart`
- Create: `app/lib/features/prayers/prayer_screen.dart` (rota `/oracoes/oracao/:id`), `app/lib/features/prayers/favorites.dart`
- Modify: `app/lib/core/router.dart`, ARB
- Test: `app/test/features/prayers/prayers_screen_test.dart`

**Interfaces:**
- Produces: `favoritesProvider` (Notifier<Set<String>>, chave `oracoes.favoritas`), `normalize(String)` (minúsculas, sem acento), rotas `/oracoes/oracao/:id`.

- [ ] **Step 1: Testes que falham:**
  - `shows_sections`: a aba mostra "Novenas" no topo e as categorias com as orações.
  - `search_ignores_accents`: digitar "sao jose" mostra "Oração a São José"; busca sem resultado mostra a frase de nada encontrado.
  - `favorite_persists`: marcar estrela numa oração a põe na seção "Favoritas" e sobrevive a reabrir o app (prefs).
  - `opens_prayer`: tocar abre a oração com o título e o texto; linhas "V."/"R." aparecem em linhas separadas.
  - `unknown_id`: `/oracoes/oracao/nao-existe` mostra "Oração não encontrada" sem quebrar.
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Implementar.** Lista com campo de busca no alto; favoritas primeiro; categorias como títulos de seção.
- [ ] **Step 4: Rodar** → PASS; suíte inteira verde.
- [ ] **Step 5: Commit** `feat(oracoes): devocionário com busca e favoritas`.

### Task 3: Novenas com progresso e cartão no Hoje

**Files:**
- Create: `app/lib/features/novenas/novena_progress.dart`, `novenas_screen.dart` (`/oracoes/novenas`), `novena_screen.dart` (`/oracoes/novenas/:id`), `novena_card.dart`
- Modify: `today_screen.dart`, router, ARB
- Test: `app/test/features/novenas/novena_test.dart`

**Interfaces:**
- Produces: `NovenaProgress{novenaId, done (0..9), lastDay (AAAA-MM-DD ou null)}`; `novenaProgressProvider` (Notifier, chave `novena.andamento`, uma novena por vez) com `start(id)`, `markDone(today)`, `stop()`; `upcomingNovenas(DateTime today, List<Novena>)` → novenas cujo início está entre hoje e hoje + 7.

- [ ] **Step 1: Testes que falham:**
  - `start_and_progress`: começar Santo Antônio mostra "Dia 1 de 9"; "Rezei o dia 1" vai a "Dia 2 de 9"; no mesmo dia, o botão fica "Rezado hoje" e não avança duas vezes.
  - `resume_after_gap`: dia 3 rezado em 01/06; abrir em 10/06 mostra "Dia 4 de 9" (sem perder).
  - `finish`: no dia 9 rezado, mostra a conclusão e o cartão some do Hoje.
  - `today_card`: com novena em andamento, a aba Hoje mostra o cartão "Novena de … · dia N de 9" com botão Rezar.
  - `upcoming_hint`: em 30/09/2027, a lista de novenas destaca "Começa em 03/10" na de Aparecida.
  - `switch_novena`: começar outra novena com uma em andamento pede confirmação e troca.
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Implementar.** A tela da novena mostra abertura, o dia atual (tema e texto), a oração final e as orações de encerramento (textos do devocionário).
- [ ] **Step 4: Rodar** → PASS; suíte verde.
- [ ] **Step 5: Commit** `feat(novenas): novenas com progresso e cartão no Hoje`.

### Task 4: Santo do dia no Hoje

**Files:**
- Create: `app/lib/features/liturgy/saint_card.dart`
- Modify: `today_screen.dart`, `day_screen.dart`, ARB
- Test: `app/test/features/liturgy/saint_test.dart`

- [ ] **Step 1: Testes que falham:**
  - `shows_saint`: em 13/06/2027 o Hoje mostra "Santo do dia" com "Santo Antônio" e o começo do texto; tocar em "Ler mais" mostra o texto inteiro.
  - `next_day_screen`: a tela de um dia seguinte também mostra o santo daquele dia.
  - `no_saint`: num dia sem entrada, o cartão do santo não aparece e o resto da tela continua.
  - `broken_file`: se santos.json falhar, a liturgia e o terço continuam na tela.
- [ ] **Step 2–5:** ver falhar, implementar, PASS + suíte, commit `feat(hoje): santo do dia`.

### Task 5: Lembretes locais

**Files:**
- Modify: `app/pubspec.yaml` (flutter_local_notifications ^23.0.4, timezone ^0.11.2, flutter_timezone ^5.1.1), `android/app/src/main/AndroidManifest.xml` (POST_NOTIFICATIONS, RECEIVE_BOOT_COMPLETED e os receivers do plugin, como no Sarça), `android/app/build.gradle.kts` (desugaring, se o plugin pedir), ícone de notificação `ic_stat_rv`
- Create: `app/lib/features/reminders/notifier_port.dart` (adaptado do Sarça), `reminder_settings.dart`, `reminder_sync.dart`, `reminders_screen.dart` (`/eu/lembretes`)
- Modify: `main.dart` (fuso + sync ao abrir e ao voltar), `me_screen.dart`, `app.dart` (toque na notificação abre a rota), ARB
- Test: `app/test/features/reminders/reminders_test.dart`, `app/test/helpers/fake_notifier.dart`

**Interfaces:**
- Produces: `ReminderSettings{rosaryOn, rosaryTime, angelusOn, novenaOn, novenaTime, novenaStartOn}` (chave `lembretes.*`); `ReminderSync.run()` agenda os próximos 7 dias. IDs: terço 3000+i, Ângelus 3100+i, novena 3200+i, início de novena 3300+i.

- [ ] **Step 1: Testes que falham** (relógio fixo, notificador falso):
  - `off_by_default`: nada agendado sem a pessoa ligar.
  - `rosary_daily`: ligar o terço às 20:00 agenda 7 avisos às 20:00 dos próximos 7 dias (o de hoje só se ainda não passou), rota `/terco`; ligar pede permissão; permissão negada deixa o botão desligado e explica.
  - `angelus`: 12:00, rota `/oracoes/oracao/angelus` (no Tempo Pascal, `/oracoes/oracao/regina_caeli`).
  - `novena_daily`: só com novena em andamento e não rezada hoje; some quando a novena acaba.
  - `novena_start`: aviso às 9:00 no dia de início de cada novena dos próximos 7 dias (inclui as móveis).
  - `year_turn`: em 28/12 os 7 dias atravessam o ano sem repetir nem pular.
  - `each_off`: desligar um tipo cancela só os seus.
- [ ] **Step 2: Rodar e ver falhar.**
- [ ] **Step 3: Implementar.** Reagendar ao abrir o app, ao voltar do segundo plano, ao mudar um ajuste e ao rezar o dia da novena.
- [ ] **Step 4: Rodar** → PASS; suíte verde; `flutter build apk --debug` compila.
- [ ] **Step 5: Commit** `feat(lembretes): terço, Ângelus e novenas`.
