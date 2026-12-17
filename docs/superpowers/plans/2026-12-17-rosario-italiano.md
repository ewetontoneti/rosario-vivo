# Rosário Vivo em italiano (1.5.0): plano de construção

> **Para agentes:** SUB-HABILIDADE OBRIGATÓRIA: usar superpowers:subagent-driven-development, tarefa por tarefa. Os passos usam caixas (`- [ ]`).

**Objetivo:** o app inteiro em italiano, com:
- os calendários de IT, SM, VA e CH (em italiano);
- Madonna di Loreto como padroeira;
- vozes em italiano;
- ficha da loja `it-IT`;
- páginas legais em italiano no site.

pt-BR, es, en, pt-PT e fr ficam exatamente como estão.

**Arquitetura:** a mesma dos outros idiomas, já pronta neste ramo:
- `AppLanguage` e `locale_choice.dart`;
- `CalendarRules` e `rules_loader.dart`;
- `LiturgyLabels` (`labels_*`) e `refs_*`;
- conteúdo por pasta de idioma;
- áudio por pasta de voz.

O italiano é o sexto idioma. **Modelo a seguir: os commits do francês** neste mesmo ramo (`git log --oneline 64442a9..33e699d`), sobretudo:
- 0c3494e (idioma);
- c174937 (liturgia e calendários; o `CA.fr.names.json` é o modelo do `CH.it.names.json`);
- 3eba323 e 0894d35 (conteúdo e vozes);
- dafc418 (telas, Dia das Mães, Android e iOS);
- 2d400f9 (loja);
- e4c2221 (calendário só com fonte).

**Tecnologia:** Flutter, Riverpod, ARB, `intl`, `shared_preferences`, ElevenLabs (`tool/audio/gerar_voz.py`).

**Projeto:** `docs/superpowers/specs/2026-12-17-rosario-italiano-design.md`.

**Ramo:** `plano-10-italiano`, em `C:\appcatolico-italiano-app`.

## Regras gerais

- pt-BR, es, en, pt-PT e fr não mudam. Todos os testes que já existem continuam passando.
- `const kItalianCountries = {'IT','SM','VA'}`.
- `enum AppLanguage { pt, es, en, ptPT, fr, it }`. O `Locale` é `Locale('it')`, e `dateLocale(it) = 'it'`.
- Escolha do idioma, na ordem atual com o italiano acrescentado:
  - manual;
  - `pt` (com a regra de Portugal), `es`, `en`, `fr`, `it`;
  - outra língua num país de `kEnglishCountries` → en;
  - num país de `kSpanishCountries` → es;
  - num país de `kFrenchCountries` → fr, com a exceção que já existe (nl, de, it, rm, lb);
  - num país de `kItalianCountries` → it;
  - senão en.
  - **Atenção:** hoje `it_CH` cai na exceção do francês e vira en. Agora `it` é tratado antes e vira italiano.
- Escolha do calendário:
  - it com país em `{IT, SM, VA, CH}` → o país;
  - senão `ROMANO`;
  - a escolha manual aceita IT, SM e VA, além dos que já existem.
  - A Suíça usa o `CH.json` que já existe, com os nomes em italiano vindos do `CH.it.names.json` (mesmo mecanismo do `CA.fr.names.json`) e os próprios de Lugano **só quando o idioma é it**. O francês da Suíça não muda.
- Italiano com "tu" nas telas, como é o uso comum em apps religiosos italianos. **Conferir o `app_it.arb` que veio pronto e deixar tudo no mesmo tratamento.** As orações seguem o texto conferido.
- Orações escondidas em it, por serem tradicionais e não terem texto italiano estabelecido:
  - `Consacrazione alla Madonna`;
  - `Benedetto e lodato sia` (devoção brasileira).
  - Os ids exatos estão em `docs/pesquisa/it/oracoes-it.md`.
- Nada de texto com direito autoral (lecionário e Messale da CEI). Só referências, nomes, datas, grau e cor.
- Continua sem internet, sem servidor, sem anúncio, sem assinatura e sem bloqueio.
- Gasto na ElevenLabs acima de US$ 6: parar e perguntar ao dono. Nunca imprimir chaves (`ELEVENLABS_KEY_FILE` = `C:\appcatolico\chave\elevenlabs.txt`).
- Testes com `cd app && flutter test`. Push ao fim de cada tarefa (`git push -u origin plano-10-italiano`).

## Pontos de atenção da revisão

1. **`it_CH` vira italiano com o calendário CH e nomes em italiano; `fr_CH` continua francês com nomes em francês; `de_CH` continua en.**
   - Teste na Tarefa 1 e na Tarefa 2.
2. **`de_IT` (Tirol do Sul) e `en_IT`:** `de_IT` → it/IT; `en_IT` → en com o calendário IT.
   - Teste na Tarefa 1. Conferir como o francês e o inglês tratam en num país de outro idioma e seguir o mesmo.
3. **Festa nacional sem leitura em IT, SM, VA e CH.** O cartão nunca fica vazio.
   - Teste na Tarefa 2, de 2026 a 2030.
4. **Aparecida não aparece em italiano.** Em 12/10, nenhum calendário italiano mostra Aparecida, e a padroeira das telas é a Madonna di Loreto.
   - Teste na Tarefa 2 e na Tarefa 3.
5. **Italiano com letra grande em 320 pontos.** Nada pode estourar.
   - Teste na Tarefa 4.

---

### Task 1: Italiano como sexto idioma

**Arquivos:**
- Modificar:
  - `locale_choice.dart`;
  - `app.dart` (`supportedLocales`);
  - os `switch` em `AppLanguage`, com `// TODO(it) Tarefa N` onde o conteúdo e a liturgia ainda caem em outro idioma;
  - `app_it.arb`: acrescentar as 13 chaves que faltam (`calendarAuto`, `calendarBrazil`, `calendarCountryName`, `calendarCountryTitle`, `calendarRoman`, `languageAuto`, `languageEn`, `languageEs`, `languageFr`, `languagePt`, `languagePtPT`, `languageTitle`, `widgetToday`);
  - `languageIt` ("Italiano") em todos os arb.
- Teste:
  - `locale_choice_test.dart`: `it_IT` → it/IT; `it_SM` → it/SM; `it_VA` → it/VA; `it_CH` → it/CH; `fr_CH` → fr/CH; `de_CH` → en; `de_IT` → it/IT; `it_US` → it/ROMANO; `it_BR` → it/ROMANO; os casos antigos sem mudança;
  - o teste de chaves iguais exigindo também `app_it.arb`.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar.
- [ ] **Passo 3:** `flutter gen-l10n && flutter test`. Esperado: PASSA. Commit `feat(idioma): italiano como sexto idioma` e push.

### Task 2: Liturgia em italiano e calendários IT, SM, VA e CH

**Arquivos:**
- Criar:
  - `labels_it.dart` (`santoral_names.json` do it);
  - `refs_it.dart` (abreviações da Bíblia CEI, por exemplo `Gv 3,16-18`, `At`, `Rm`, `1 Cor`, `Sal`, e a numeração dos salmos da CEI, conferida em 2 fontes);
  - `docs/pesquisa/leituras-it.md`.
- Modificar:
  - `liturgy_providers.dart`: rótulos, referências e `readingsUrlFor` para it. A página oficial da CEI (liturgia del giorno em chiesacattolica.it) é o padrão; se não responder 200, o Vatican News em italiano. Conferir que a URL responde 200;
  - `rules_loader.dart`: IT, SM e VA; CH em italiano com `CH.it.names.json` (mesmo mecanismo do `CA.fr.names.json`). Os próprios de Lugano e as regras que o `CH.it.names.json` traz só valem quando o idioma é it. Se o mecanismo dos nomes não aceitar entradas próprias, crie o menor acréscimo e anote no relatório;
  - `leituras_propias.it.json` carregado para it;
  - `pubspec.yaml`: `assets/conteudo/it/`.
- Teste: `labels_it_test.dart` e acréscimos em `national_calendars_test.dart`:
  - nenhum nome vazio de 2024 a 2032;
  - todo id próprio de IT, SM, VA e CH com nome em italiano;
  - `national_proper_always_has_readings` com IT, SM, VA e CH em it;
  - 12/10 sem Aparecida nos 4;
  - pelo menos 3 datas por país, tiradas de `docs/pesquisa/it/calendarios/` (por exemplo, IT: S. Francesco d'Assisi em 4/10 como festa; SM: S. Marino em 3/9; VA: S. Pietro e Paolo em 29/6);
  - `it_CH` mostra nomes em italiano e `fr_CH` em francês no mesmo dia;
  - o francês da Suíça não ganha os próprios de Lugano;
  - todas as `ref` de `leituras.json` convertem.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar. O que não tem fonte fica listado em `docs/pesquisa/calendarios-it/README.md` e não bloqueia.
- [ ] **Passo 3:** `flutter test`. Esperado: PASSA. Commit `feat(liturgia): calendários e nomes em italiano` e push.

### Task 3: Conteúdo e vozes em italiano

**Arquivos:**
- Modificar:
  - `contentPath(it)`;
  - esconder as 2 orações sem texto italiano em it;
  - padroeira Madonna di Loreto no lugar de Aparecida em tudo o que o it mostra (convite, padroeira, novena), como o francês fez com Lourdes;
  - `gerar_voz.py` com `--idioma it`;
  - `clips.dart` e pubspec: `it_leo` e `it_elena`;
  - créditos no `app_it.arb`;
  - `tip_screen.dart`: página legal `informativa-privacy.html` para it.
- Teste:
  - `content_it_test.dart`: ids iguais aos do pt, exceto as 2 escondidas; 366 chaves MMDD; nada vazio; o terço monta nos 3 tipos e mostra "Ave, o Maria" (conferir a forma exata no `terco.json`);
  - `clips_it_test.dart`: todo passo dos 3 terços aponta para um arquivo em disco.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** ligar o conteúdo.
- [ ] **Passo 3:** escolher na biblioteca da ElevenLabs uma voz masculina e uma feminina italianas, claras e calmas. O dono delegou e não quer ouvir amostras.
  - Contar os caracteres; acima de US$ 6, parar.
  - Gerar os trechos com -16 LUFS, mono, 64 kbps. As vozes brutas ficam fora do git.
- [ ] **Passo 4:** `flutter test`. Esperado: PASSA. Commit `feat: terço, orações, santos, novenas e vozes em italiano` e push.

### Task 4: Ajustes, avisos, widget e telas

**Arquivos:**
- Modificar:
  - `me_screen.dart`: opção "Italiano" e os países IT, SM e VA;
  - `calendarCountryName` de IT, SM e VA em todos os arb (pt, pt_PT, es, en, fr e it), e os nomes dos países já existentes no `app_it.arb`;
  - Dia das Mães de IT, SM, VA (e CH em it, se o mecanismo for por idioma) em `docs/pesquisa/dias-especiais.md`, só com fonte;
  - `values-it/strings.xml`;
  - iOS: `it` em `CFBundleLocalizations`.
- Teste:
  - escolher Italiano muda tudo na hora;
  - lembretes reagendados em it;
  - nomes dos países sem código cru em todos os idiomas;
  - `italian_layout_test.dart`: as 13 telas em 320×640, com letra 1,3×.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar. Onde o texto estourar, encurtar no ARB.
- [ ] **Passo 3:** `flutter test`. Esperado: PASSA. Commit `feat: ajustes, avisos, widget e telas em italiano` e push.

### Task 5: Loja, site e versão 1.5.0

**Arquivos:**
- Criar:
  - `docs/loja/ficha-it.md`:
    - Play `it-IT`, com o nome "Rosario Vivo: Santo Rosario" (até 30 caracteres), descrição curta, descrição completa e as 4 ofertas ("Piccola offerta", "Offerta media", "Grande offerta", "Offerta generosa", com a descrição "Aiuto volontario per mantenere Rosario Vivo gratuito. Non sblocca nulla.");
    - Novidades 1.5.0 em pt-BR, pt-PT, es, en, fr e it;
    - texto honesto: o que existe no app, sem prometer o que não tem;
  - as imagens em `docs/loja/saida-it/`, geradas pelo `telas-loja.yml` com idioma `it`, calendário IT e preços em euro;
  - `docs/loja/site-it/informativa-privacy.html` e `termini.html`, traduzidos das páginas em francês do site (ramo `plano-6`, pasta `site/`), com o parágrafo do RGPD. **Não publicar:** o controlador publica no site.
- Modificar:
  - `fake_billing`: euro para it;
  - `pubspec.yaml`: `version: 1.5.0+9`.

- [ ] **Passo 1:** escrever a ficha e as 2 páginas.
- [ ] **Passo 2:** gerar as fotos e montar. Olhar 3 delas.
- [ ] **Passo 3:** `flutter test` (tudo PASSA). Gerar o APK `C:\appcatolico\apk-teste\Rosario-Vivo-1.5.0-italiano.apk`.
- [ ] **Passo 4:** commit `chore: versão 1.5.0 e ficha da loja em italiano` e push. Não criar etiqueta `loja-*`.

**O envio à loja não faz parte deste plano.** Só com o ok do dono, depois da aprovação da 1.4.0.
