# Rosário Vivo — Plano 5: Apoiador (compra, oferta e extras sem mídia) — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Pôr no app o Apoiador sem conta (assinatura mensal/anual/vitalícia pela loja, com 7 dias grátis, restaurar e cancelar), a Oferta avulsa e os três extras que são só código: calendário do mês inteiro, temas de cores e Plano de Vida.

**Architecture:** Copiar o núcleo do Apoiador do Sarça (`C:\appbiblia\app\lib\features\supporter\`) para `lib/features/supporter/`, sem o acesso de revisor (`reviewAccessProvider`) e sem login. A loja fica atrás de `BillingPort` (RevenueCat no app, `FakeBilling` nos testes, `NoStoreBilling` sem chave). Cada extra pede `ensureSupporter` ao ser tocado; nada de oração fica trancado.

**Tech Stack:** Flutter, Riverpod 3, go_router, shared_preferences, purchases_flutter ^12.1.0 (o mesmo do Sarça), flutter_local_notifications (já no app).

**Spec:** `docs/superpowers/specs/2026-12-09-rosario-vivo-design.md` (seções 7, 8.3, 8.5, 8.10, 8.11).

**Fora deste plano (Plano 5B):** arte sacra dos mistérios, música do modo dormir e widget — precisam de busca de imagens/músicas livres. O enum `SupporterExtra` deste plano tem só os 3 extras feitos aqui; o 5B acrescenta os outros. **Cadastro dos produtos nas lojas e no RevenueCat é do Plano 6** (sem chave o app usa `NoStoreBilling`).

## Global Constraints

- Ramo `plano-5` saído de `main` (f6ae5f7).
- Sem conta e sem login; não usa Supabase. A compra fica na loja (spec 7).
- Preços na loja: R$ 4,99/mês, R$ 24,90/ano, R$ 49,90 vitalício. O app mostra o preço que a loja devolve (`priceString`), nunca um preço fixo no código.
- Direito no RevenueCat: `apoiador`. Pacotes: `$rc_monthly`, `$rc_annual`, `$rc_lifetime`.
- Oferta avulsa: produtos não-assinatura `oferta_5`, `oferta_10`, `oferta_20` (R$ 5, R$ 10, R$ 20). Não dá extras, só agradece.
- **Nenhuma oração trancada.** Sem cobrança na abertura. Oferta só ao tocar num extra, e fora dos extras no máximo 1 vez a cada 7 dias e nunca na 1ª semana (spec 8.10).
- 7 dias grátis só nos planos mensal e anual; aviso no 5º dia do teste (2 dias antes do fim).
- Textos da tela em português do Brasil, no arquivo `lib/l10n/app_pt.arb` (depois `flutter gen-l10n`); sem jargão em inglês.
- Contato: `contato@tonetisistemas.com.br`.
- O PC tem pouca memória: rodar testes com `flutter test --concurrency=1` (por pasta) e nunca duas montagens ao mesmo tempo.

## Review Focus

1. **Sem internet ou sem loja:** a tela do Apoiador abre, mostra "Não foi possível falar com a loja agora" e o botão Restaurar diz isso — nunca "nenhuma compra encontrada". (Testes na Task 2.)
2. **Assinatura vencida:** os extras voltam a pedir o Apoiador, o tema de cor volta ao azul-manto sozinho e o Plano de Vida **não apaga** nada. (Testes nas Tasks 4 e 5.)
3. **Pagamento pendente** (Pix/boleto): mensagem "Pagamento em análise. Os extras abrem assim que a loja confirmar." sem liberar nada. (Teste na Task 2.)
4. **Virada de mês/ano e fevereiro** no calendário do mês e no Plano de Vida: dezembro → janeiro, 29/02/2028. (Testes nas Tasks 3 e 5.)
5. **Letra grande:** tela do Apoiador e da Oferta rolam e não cortam botões com o maior tamanho de letra do app. (Teste na Task 2.)

---

### Task 1: Núcleo do Apoiador (loja, situação guardada, oferta avulsa)

**Files:**
- Create: `app/lib/features/supporter/supporter.dart` (cópia do Sarça + tipos da oferta)
- Create: `app/lib/features/supporter/billing_port.dart` (cópia + `tips()`/`buyTip()`)
- Create: `app/lib/features/supporter/revenuecat_billing.dart` (cópia + oferta)
- Create: `app/lib/features/supporter/supporter_providers.dart` (cópia sem `reviewAccessProvider`)
- Create: `app/lib/features/supporter/offer_throttle.dart` (cópia igual)
- Create: `app/test/helpers/fake_billing.dart`
- Modify: `app/test/helpers/app_harness.dart` (parâmetro `billing`, padrão `FakeBilling()`)
- Modify: `app/pubspec.yaml` (`purchases_flutter: ^12.1.0`)
- Test: `app/test/features/supporter/supporter_test.dart`

**Interfaces:**
- Produces (iguais ao Sarça): `SupporterPlan {monthly, annual, lifetime}`, `Supporter` (+`toJson`/`fromJson`/`none`), `SupporterOffer`, `PurchaseOutcome`, `RestoreOutcome`, `bool isSupporter(Supporter, DateTime)`, `BillingPort`, `StoreUnavailable`, `NoStoreBilling`, `DebugSupporterBilling`, `billingProvider`, `supporterProvider` (`SupporterNotifier` com `refresh()`, `buy(plan)`, `restore()`), `isSupporterProvider` (sem revisor), `offerThrottleProvider` (`canShowPassive()`, `markShown()`), cache em `supporter.cache`.
- Produces (novos):
  - `enum TipAmount { five, ten, twenty }` com `String get productId` → `oferta_5|oferta_10|oferta_20`.
  - `class TipOffer { final TipAmount amount; final String price; }`
  - `BillingPort.tips() -> Future<List<TipOffer>>` (vazio sem loja) e `BillingPort.buyTip(TipAmount) -> Future<PurchaseOutcome>`.
  - `FakeBilling implements BillingPort` com campos mutáveis `Supporter current`, `List<SupporterOffer> offerList`, `List<TipOffer> tipList`, `PurchaseOutcome nextBuy`, `bool storeDown` (quando true: `status`/`restore` lançam `StoreUnavailable`, `offers`/`tips` devolvem vazio), `List<TipAmount> boughtTips`, e `emit(Supporter)` para o fluxo `changes`.

- [ ] **Step 1: Testes que falham** em `supporter_test.dart`:
  - `isSupporter`: inativo → false; vitalício → true; vence amanhã → true; venceu ontem → false; ativo sem vencimento → true.
  - `cache_offline`: prefs `supporter.cache` com anual ativo até 2099 e `FakeBilling(storeDown: true)` → `isSupporterProvider` é true.
  - `buy_already_owned_restores`: `nextBuy = alreadyOwned`, `current` ativo → `buy(annual)` devolve `success`.
  - `restore_store_down`: `storeDown = true` → `restore()` devolve `RestoreOutcome.unavailable` (não `none`).
  - `offer_throttle`: 1ª chamada false; +6 dias false; +7 dias true; depois de `markShown`, +3 dias false.
  - `tip_product_ids`: `TipAmount.ten.productId == 'oferta_10'`.
- [ ] **Step 2:** `flutter test --concurrency=1 test/features/supporter` → FAIL (arquivos não existem).
- [ ] **Step 3:** Copiar os 5 arquivos do Sarça trocando imports para `rosario_vivo`; em `isSupporterProvider` tirar `reviewAccessProvider`. Na `RevenueCatBilling`: `tips()` usa `Purchases.getProducts([ids], productCategory: ProductCategory.nonSubscription)` e devolve na ordem 5/10/20 só os achados; `buyTip` usa `Purchases.purchase(PurchaseParams.storeProduct(p))` com o mesmo mapeamento de erros de `buy`, e devolve `success` quando a loja não lançar erro. `DebugSupporterBilling` vale só com `--dart-define=SUPPORTER_DEBUG=true` fora do modo release.
- [ ] **Step 4:** Mesma rodada → PASS; depois `flutter test --concurrency=1 test/core test/features/me` (nada quebrou com o novo padrão do harness).
- [ ] **Step 5:** Commit `feat(apoiador): núcleo da loja, situação guardada e oferta avulsa`.

### Task 2: Telas do Apoiador e da Oferta, portão, convite e aviso do 5º dia

**Files:**
- Create: `app/lib/features/supporter/supporter_gate.dart` (`SupporterExtra`, `ensureSupporter`, `SupporterLock`, textos e ícones)
- Create: `app/lib/features/supporter/supporter_screen.dart` (rota `/eu/apoiador?extra=`)
- Create: `app/lib/features/supporter/tip_screen.dart` (rota `/eu/oferta`)
- Create: `app/lib/features/supporter/supporter_invite_card.dart`
- Create: `app/lib/features/supporter/trial_reminder.dart`
- Modify: `app/lib/core/router.dart`, `app/lib/features/me/me_screen.dart`, `app/lib/features/rosary/rosary_done_screen.dart`, `app/lib/l10n/app_pt.arb`, `app/lib/app.dart` (sincronizar o aviso do teste quando `supporterProvider` mudar)
- Test: `app/test/features/supporter/supporter_screen_test.dart`, `app/test/features/supporter/trial_reminder_test.dart`

**Interfaces:**
- Consumes: Task 1.
- Produces:
  - `enum SupporterExtra { monthCalendar, colorThemes, lifePlan }`; `SupporterExtra? supporterExtraFromName(String?)`.
  - `Future<bool> ensureSupporter(BuildContext, WidgetRef, SupporterExtra)` — igual ao Sarça, rota `/eu/apoiador?extra=<name>`.
  - `SupporterLock` (cadeado com `semanticLabel` "Do Apoiador").
  - `syncTrialReminder(NotifierPort, Supporter, tz.TZDateTime)` com id `kTrialEndingNotifId = 3900` e rota `/eu/apoiador`; usa a mesma assinatura de `NotifierPort.schedule` que o `ReminderSync` usa.
  - `SupporterInviteCard` — aparece na tela de terço concluído só se `!isSupporter && offerThrottle.canShowPassive()`; ao aparecer chama `markShown()`.

**Textos (copiar exatamente para `app_pt.arb`):**
- `supporterTitle`: "Seja Apoiador"
- `supporterIntro`: "O Rosário Vivo é sem anúncio e nenhuma oração fica trancada. Quem apoia mantém o app vivo e ganha alguns extras."
- `supporterMonthly` "Mensal", `supporterAnnual` "Anual", `supporterLifetime` "Para sempre"
- `supporterTrial`: "7 dias grátis"
- `supporterRestore`: "Restaurar compra"
- `supporterRestored`: "Compra restaurada. Obrigado por apoiar!"
- `supporterRestoreNone`: "Nenhuma compra encontrada nesta conta da loja."
- `supporterStoreDown`: "Não foi possível falar com a loja agora. Confira a internet e tente de novo."
- `supporterPending`: "Pagamento em análise. Os extras abrem assim que a loja confirmar."
- `supporterThanks`: "Você é Apoiador. Obrigado!"
- `supporterManage`: "Gerenciar ou cancelar"
- `supporterOnly`: "Do Apoiador"
- `tipTitle`: "Fazer uma oferta"; `tipIntro`: "Uma ajuda única, de qualquer valor abaixo. Não libera extras, é só um presente para manter o app."; `tipThanks`: "Deus lhe pague pela oferta!"
- `trialEndingTitle`: "Seu teste do Apoiador acaba em 2 dias"; `trialEndingBody`: "Se não quiser continuar, cancele na loja. Nenhuma oração vai ficar trancada."
- `reportError`: "Reportar um erro"
- Extras: `extraMonthCalendar` "Calendário do mês inteiro" / `extraMonthCalendarHint` "Veja a liturgia de todos os dias do mês."; `extraColorThemes` "Temas de cores" / `extraColorThemesHint` "Escolha a cor de destaque do app."; `extraLifePlan` "Plano de Vida" / `extraLifePlanHint` "Um registro discreto dos dias em que você rezou."

**Comportamento da tela do Apoiador:** lista os 3 extras (ícone + título + dica); os planos vêm de `billing.offers()` (rótulo + preço + "7 dias grátis" quando `hasTrial`); sem ofertas mostra `supporterStoreDown`. Já apoiando: mostra `supporterThanks` e o botão `supporterManage`, que abre `manageUrl` ou, sem ela, `https://play.google.com/store/account/subscriptions` (Android) / `https://apps.apple.com/account/subscriptions` (iPhone) via `link_port`. Resultado `pending` → `supporterPending`; `unavailable` → `supporterStoreDown`. Quando veio de um extra (`?extra=`) e a compra deu certo, volta (`pop`) sozinha.

**Tela Eu ganha**, nesta ordem depois de Lembretes: "Seja Apoiador" (ou "Você é Apoiador"), "Fazer uma oferta", "Plano de Vida" (Task 5) e "Reportar um erro" (`mailto:contato@tonetisistemas.com.br?subject=Rosário Vivo – erro`).

- [ ] **Step 1: Testes que falham** (`supporter_screen_test.dart`, com `pumpApp(..., billing: FakeBilling(...))`):
  - `shows_store_prices`: ofertas mensal "R$ 4,99" (trial), anual "R$ 24,90" (trial), vitalício "R$ 49,90" → os 3 preços aparecem e "7 dias grátis" aparece 2 vezes.
  - `store_down_message`: `storeDown` → aparece `supporterStoreDown`; tocar "Restaurar compra" mostra `supporterStoreDown`, nunca `supporterRestoreNone`.
  - `restore_none`: loja ok, sem compra → `supporterRestoreNone`.
  - `pending_does_not_unlock`: `nextBuy = pending` → `supporterPending` e `isSupporterProvider` false.
  - `supporter_sees_manage`: `current` ativo → `supporterThanks` e `supporterManage`.
  - `tip_buys`: em `/eu/oferta`, tocar "R$ 10" → `boughtTips == [TipAmount.ten]` e aparece `tipThanks`.
  - `big_text_scrolls`: com o maior tamanho de letra salvo no app, `scrollUntilVisible` acha "Restaurar compra" e não há erro de estouro (`t.takeException()` é null).
  - `invite_respects_week`: prefs `offer.firstSeenAt` = 8 dias atrás → convite aparece no terço concluído; abrir de novo no mesmo dia → não aparece.
  - `trial_reminder_test.dart`: em teste, vence em 7 dias, `willRenew` → agenda id 3900 para vencimento − 2 dias; sem `willRenew` → cancela 3900; não está no teste → cancela.
- [ ] **Step 2:** `flutter test --concurrency=1 test/features/supporter` → FAIL.
- [ ] **Step 3:** Implementar telas, rotas (`/eu/apoiador`, `/eu/oferta`), itens da tela Eu, convite no terço concluído, sincronização do aviso do teste, textos no `.arb` e `flutter gen-l10n`.
- [ ] **Step 4:** Mesma rodada → PASS; depois `test/features/me` e `test/features/rosary` (o teste `credits_on_me_screen` pode precisar rolar mais).
- [ ] **Step 5:** Commit `feat(apoiador): telas do Apoiador e da oferta, convite semanal e aviso do teste`.

### Task 3: Extra — calendário do mês inteiro

**Files:**
- Create: `app/lib/features/liturgy/month_screen.dart` (rota `/hoje/mes/:mes`, `:mes` = `yyyy-MM`)
- Modify: `app/lib/features/today/today_screen.dart` (depois dos 7 próximos dias: item "Ver o mês inteiro" com `SupporterLock`; toque → `ensureSupporter(monthCalendar)` → `/hoje/mes/<mês de hoje>`), `app/lib/core/router.dart`, `app_pt.arb` (`monthCalendarOpen` "Ver o mês inteiro")
- Test: `app/test/features/liturgy/month_screen_test.dart`

**Interfaces:**
- Consumes: `liturgicalDayProvider(String dayKey)` (já existe), `ensureSupporter`, `SupporterLock`.
- Produces: `List<String> monthDayKeys(int year, int month)` (pura, em `month_screen.dart`) — todas as chaves `yyyy-MM-dd` do mês.

A tela tem título "Dezembro de 2026", setas de mês anterior/seguinte (trocam a rota) e uma linha por dia: data curta, bolinha da cor litúrgica e nome da celebração; toque abre `/hoje/dia/<chave>`. Se quem abrir pela rota não for Apoiador, a tela mostra só o convite do Apoiador (não a lista).

- [ ] **Step 1: Testes que falham:**
  - `monthDayKeys(2028, 2).length == 29`; `monthDayKeys(2027, 2).length == 28`; `monthDayKeys(2026, 12).last == '2026-12-31'`.
  - `locked_for_free`: sem Apoiador, tocar "Ver o mês inteiro" abre a tela do Apoiador.
  - `supporter_sees_month`: `FakeBilling` ativo → toca "Ver o mês inteiro" → aparece "Dezembro de 2026" e a linha de 25/12 com "Natal do Senhor" (usar o nome que `liturgicalDayProvider('2026-12-25')` devolve).
  - `next_month_crosses_year`: tocar a seta seguinte em dezembro/2026 → "Janeiro de 2027".
  - Os 7 próximos dias continuam visíveis sem Apoiador (teste existente da aba Hoje segue verde).
- [ ] **Step 2:** `flutter test --concurrency=1 test/features/liturgy/month_screen_test.dart` → FAIL.
- [ ] **Step 3:** Implementar.
- [ ] **Step 4:** PASS; depois `test/features/liturgy` e `test/features/today`.
- [ ] **Step 5:** Commit `feat(apoiador): calendário litúrgico do mês inteiro`.

### Task 4: Extra — temas de cores

**Files:**
- Modify: `app/lib/features/me/display_settings.dart` (novo campo `accent`, chave `tela.cor`)
- Modify: `app/lib/core/theme/rv_theme.dart` (`rvTheme(AppThemeChoice c, {AccentChoice accent = AccentChoice.manto})`)
- Modify: `app/lib/app.dart` (cor efetiva = salva se Apoiador, senão `manto`)
- Modify: `app/lib/features/me/me_screen.dart` (seção "Cor de destaque" com 4 bolinhas e `SupporterLock`), `app_pt.arb`
- Test: `app/test/features/me/accent_test.dart`

**Interfaces:**
- Produces: `enum AccentChoice { manto, rosa, verde, dourado }` em `display_settings.dart`; `DisplaySettingsNotifier.setAccent(AccentChoice)`; `Color accentPrimary(AccentChoice a, Brightness b)`.

Cores do `primary` (claro / escuro e sépia usam a coluna do seu brilho): manto `#1F3A5F` / `#9DB8DC`; rosa `#B84A62` / `#E79AAB`; verde `#2E6B4F` / `#8CC9A8`; dourado `#7A5C14` / `#D4A64A`. O `onPrimary` é o que der contraste 4,5:1 (branco no claro, `#10151C` no escuro). Textos: `accentTitle` "Cor de destaque", `accentManto` "Azul-manto", `accentRosa` "Rosa", `accentVerde` "Verde", `accentDourado` "Dourado".

- [ ] **Step 1: Testes que falham:**
  - `contrast`: para cada `AccentChoice` e cada `Brightness`, o contraste de `onPrimary` sobre `accentPrimary` ≥ 4,5 (calcular com `Color.computeLuminance`).
  - `free_tap_opens_supporter`: sem Apoiador, tocar "Rosa" abre a tela do Apoiador e `tela.cor` não muda.
  - `supporter_changes_accent`: Apoiador toca "Verde" → `Theme.of(...).colorScheme.primary == Color(0xFF2E6B4F)`.
  - `lapsed_falls_back`: prefs `tela.cor = 'rosa'` e Apoiador vencido → `primary == Color(0xFF1F3A5F)`; `tela.cor` continua `rosa` (volta se renovar).
- [ ] **Step 2:** `flutter test --concurrency=1 test/features/me/accent_test.dart` → FAIL.
- [ ] **Step 3:** Implementar.
- [ ] **Step 4:** PASS; depois `test/features/me` e `test/core`.
- [ ] **Step 5:** Commit `feat(apoiador): temas de cores`.

### Task 5: Extra — Plano de Vida

**Files:**
- Create: `app/lib/features/life_plan/prayer_log.dart`
- Create: `app/lib/features/life_plan/life_plan_screen.dart` (rota `/eu/plano-de-vida`)
- Modify: `app/lib/features/rosary/rosary_done_screen.dart` (registra o terço ao abrir), `app/lib/features/novenas/novena_progress.dart` (registra a novena em `markDone`), `app/lib/core/router.dart`, `me_screen.dart`, `app_pt.arb`
- Test: `app/test/features/life_plan/life_plan_test.dart`

**Interfaces:**
- Produces: `enum PrayerKind { terco, novena }`; `prayerLogProvider` (`NotifierProvider<PrayerLogNotifier, Map<String, Set<PrayerKind>>>`, chave de prefs `vida.dias`, JSON `{"2026-12-09":["terco"]}`, valor estragado = vazio); `void log(String dayKey, PrayerKind kind)` (idempotente); `int daysWith(int year, int month, PrayerKind kind)`.

**Regra:** o registro é feito para **todos** (fica só no aparelho, custa nada); **ver** o Plano de Vida é do Apoiador. Assim quem vira Apoiador já encontra o histórico, e quem deixa de apoiar não perde nada. A tela mostra o mês em grade (seg–dom), com uma marca nos dias rezados, setas de mês e duas linhas: "Neste mês: 12 dias com terço" e "4 dias de novena". **Nunca** mostrar sequência, recorde, "perdeu" ou cobrança. Textos: `lifePlanTitle` "Plano de Vida", `lifePlanRosaryDays` "Neste mês: {n} dias com terço", `lifePlanNovenaDays` "{n} dias de novena", `lifePlanEmpty` "Quando você rezar, os dias aparecem aqui."

- [ ] **Step 1: Testes que falham:**
  - `log_is_idempotent`: `log('2026-12-09', terco)` duas vezes → `daysWith(2026, 12, terco) == 1`.
  - `corrupt_value_is_empty`: prefs `vida.dias = '{x'` → estado vazio, sem erro.
  - `rosary_done_logs`: abrir `/terco/concluido` no dia 09/12/2026 → `vida.dias` contém `2026-12-09` com `terco`.
  - `novena_logs`: `markDone` na novena → registro `novena` do dia.
  - `free_sees_invite`: sem Apoiador, tocar "Plano de Vida" na tela Eu abre a tela do Apoiador.
  - `supporter_sees_month`: Apoiador com 3 dias de terço em dezembro → "Neste mês: 3 dias com terço"; não existe texto contendo "sequência".
  - `leap_february`: em `FixedClock(DateTime(2028, 2, 29))`, registro de hoje cai em `2028-02-29` e a grade de fevereiro/2028 tem 29 dias.
- [ ] **Step 2:** `flutter test --concurrency=1 test/features/life_plan` → FAIL.
- [ ] **Step 3:** Implementar.
- [ ] **Step 4:** PASS; depois `test/features/rosary` e `test/features/novenas`.
- [ ] **Step 5:** Commit `feat(apoiador): Plano de Vida`.

### Task 6: Fechamento — suíte, análise, APK e roteiro

- [ ] **Step 1:** Suíte inteira em metades, uma de cada vez: `flutter test --concurrency=1 test/core test/features/me test/features/novenas test/features/prayers test/features/reminders test/features/today test/features/supporter test/features/life_plan` e depois `... test/features/audio test/features/liturgy test/features/rosary` → "All tests passed!".
- [ ] **Step 2:** `flutter analyze` → "No issues found!"; `dart format lib test`.
- [ ] **Step 3:** Revisão final do ramo por um revisor novo (sem rodar compilação) e correções.
- [ ] **Step 4:** Dois APKs, um de cada vez: `flutter build apk --debug` → `apk-teste/Rosario-Vivo-teste-plano-5.apk`; `flutter build apk --debug --dart-define=SUPPORTER_DEBUG=true` → `apk-teste/Rosario-Vivo-teste-plano-5-apoiador.apk` (extras liberados, para o dono ver tudo sem comprar).
- [ ] **Step 5:** Commit, push do ramo `plano-5` e roteiro de teste em português simples para o dono.
