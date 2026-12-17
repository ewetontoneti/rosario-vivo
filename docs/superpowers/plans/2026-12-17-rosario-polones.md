# Rosário Vivo em polonês (1.6.0): plano de construção

> **Para agentes:** SUB-HABILIDADE OBRIGATÓRIA: usar superpowers:subagent-driven-development, tarefa por tarefa. Os passos usam caixas (`- [ ]`).

**Objetivo:** o app inteiro em polonês, com:
- o calendário PL;
- Matka Boża Częstochowska como padroeira;
- vozes em polonês;
- ficha da loja `pl-PL`;
- páginas legais em polonês no site.

pt-BR, es, en, pt-PT, fr e it ficam exatamente como estão.

**Arquitetura:** a mesma dos outros idiomas, já pronta neste ramo:
- `AppLanguage` e `locale_choice.dart`;
- `CalendarRules` e `rules_loader.dart`;
- `LiturgyLabels` (`labels_*`) e `refs_*`;
- conteúdo por pasta de idioma;
- áudio por pasta de voz.

O polonês é o sétimo idioma. **Modelo a seguir: os commits do italiano** neste mesmo ramo (`git log --oneline 33e699d..f2b7c0d`):
- 9c9e0c7 (idioma);
- 8e41d58 (liturgia e calendários);
- fed8c56 (conteúdo e vozes);
- 2ab63b2 (telas, Dia das Mães, Android e iOS);
- 437e25b, bdd53d0, 88c5d72, 8a88887 (loja, nome sem acento, datas sem "de", versão).

**Tecnologia:** Flutter, Riverpod, ARB, `intl`, `shared_preferences`, ElevenLabs (`tool/audio/gerar_voz.py`).

**Projeto:** `docs/superpowers/specs/2026-12-17-rosario-polones-design.md`.

**Ramo:** `plano-11-polones`, em `C:\appcatolico-polones-app`.

## Regras gerais

- pt-BR, es, en, pt-PT, fr e it não mudam. Todos os testes que já existem continuam passando.
- `const kPolishCountries = {'PL'}`.
- `enum AppLanguage { pt, es, en, ptPT, fr, it, pl }`. O `Locale` é `Locale('pl')`, e `dateLocale(pl) = 'pl'`.
- Escolha do idioma, na ordem atual com o polonês acrescentado:
  - manual;
  - `pt` (com a regra de Portugal), `es`, `en`, `fr`, `it`, `pl`;
  - as regras de país que já existem;
  - num país de `kPolishCountries` → pl;
  - senão en.
- Escolha do calendário: pl com país PL → PL; senão `ROMANO`. A escolha manual aceita PL, além dos que já existem.
- Polonês com "ty" nas telas (uso comum em apps religiosos poloneses). **Conferir o `app_pl.arb` que veio pronto e deixar tudo no mesmo tratamento.** As orações seguem o texto conferido.
- **Plural:** toda mensagem do `app_pl.arb` com número usa as formas polonesas (`one`, `few`, `many`, `other`).
- **Datas:** formatos em polonês sem o "de" do português (como o fr e o it), por exemplo "czwartek, 17 grudnia" e "grudzień 2026" (conferir o caso do mês que o `intl` dá para `pl` no formato longo: `d MMMM` usa o genitivo "grudnia", e `LLLL y` o nominativo "grudzień").
- Nome do app em polonês: "Rosario Vivo", sem acento, como no es, fr e it.
- Orações escondidas em pl, por serem tradicionais sem texto polonês estabelecido: `consagracao_a_nossa_senhora` e `bendito` (devoção brasileira).
- Nada de texto com direito autoral (lecionário e mszał). Só referências, nomes, datas, grau e cor.
- Continua sem internet, sem servidor, sem anúncio, sem assinatura e sem bloqueio.
- Gasto na ElevenLabs acima de US$ 6: parar e perguntar ao dono. Nunca imprimir chaves (`ELEVENLABS_KEY_FILE` = `C:\appcatolico\chave\elevenlabs.txt`).
- Testes com `cd app && flutter test`. Push ao fim de cada tarefa (`git push -u origin plano-11-polones`).

## Pontos de atenção da revisão

1. **`pl_PL` → pl/PL; `en_PL` → en com o calendário de en_FR/en_IT (seguir o mesmo); `uk_PL` e `de_PL` → pl/PL; `pl_US` e `pl_GB` → pl/ROMANO.** Teste na Tarefa 1.
2. **Plural polonês certo para 1, 2, 5, 12, 22 e 25** (por exemplo dias da novena e contagens do plano de vida). Teste na Tarefa 1.
3. **Festa nacional sem leitura em PL.** O cartão nunca fica vazio, de 2026 a 2030, inclusive Rainha da Polônia transferida (3/5 em domingo da Páscoa) e Filip i Jakub em 6/5. Teste na Tarefa 2.
4. **Aparecida não aparece em polonês.** Em 12/10 o PL não mostra Aparecida, e a padroeira das telas é Częstochowa (26/8). Teste na Tarefa 2 e na Tarefa 3.
5. **Polonês com letra grande em 320 pontos.** As palavras polonesas são longas; nada pode estourar. Teste na Tarefa 4.

---

### Task 1: Polonês como sétimo idioma

**Arquivos:**
- Modificar:
  - `locale_choice.dart` (com os formatos de data em polonês);
  - `app.dart` (`supportedLocales`);
  - os `switch` em `AppLanguage`, com `// TODO(pl) Tarefa N` onde o conteúdo e a liturgia ainda caem em outro idioma;
  - `app_pl.arb`: acrescentar as 14 chaves que faltam (`calendarAuto`, `calendarBrazil`, `calendarCountryName`, `calendarCountryTitle`, `calendarRoman`, `languageAuto`, `languageEn`, `languageEs`, `languageFr`, `languageIt`, `languagePt`, `languagePtPT`, `languageTitle`, `widgetToday`), o nome sem acento e os plurais poloneses;
  - `languagePl` ("Polski") em todos os arb.
- Teste:
  - `locale_choice_test.dart` com os casos do ponto de atenção 1 e os antigos sem mudança;
  - datas em polonês sem " de ";
  - plural polonês (ponto de atenção 2);
  - o teste de chaves iguais exigindo também `app_pl.arb`.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar.
- [ ] **Passo 3:** `flutter gen-l10n && flutter test`. Esperado: PASSA. Commit `feat(idioma): polonês como sétimo idioma` e push.

### Task 2: Liturgia em polonês e calendário PL

**Arquivos:**
- Criar:
  - `labels_pl.dart` (`santoral_names.json` do pl);
  - `refs_pl.dart` (siglas da Biblia Tysiąclecia, por exemplo `J 3,16-18`, `Dz`, `Rz`, `1 Kor`, `Ps`, `Łk`, `Mk`, `Ap`, e a numeração dos salmos usada no lecionário polonês, conferida em 2 fontes);
  - `docs/pesquisa/leituras-pl.md`.
- Modificar:
  - `liturgy_providers.dart`: rótulos, referências e `readingsUrlFor` para pl. Uma página oficial da Conferência Episcopal Polonesa com as leituras do dia é o padrão; se não houver ou não responder 200, o Vatican News em polonês (Ewangelia dnia). Conferir que a URL responde 200;
  - `rules_loader.dart`: PL;
  - `leituras_propias.pl.json` carregado para pl;
  - `pubspec.yaml`: `assets/conteudo/pl/`.
- Teste: `labels_pl_test.dart` e acréscimos em `national_calendars_test.dart`:
  - nenhum nome vazio de 2024 a 2032;
  - todo id próprio de PL com nome em polonês;
  - `national_proper_always_has_readings` com PL em pl;
  - 12/10 sem Aparecida;
  - datas tiradas de `docs/pesquisa/calendarios-pl/pl.md`: Wojciech 23/4 e Stanisław 8/5 solenidades; Częstochowska 26/8 solenidade; Kostka 18/9 festa; Rainha da Polônia transferida em 2026 para 4/5;
  - todas as `ref` convertem.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar. O que não tem fonte fica listado em `docs/pesquisa/calendarios-pl/pl.md` e não bloqueia.
- [ ] **Passo 3:** `flutter test`. Esperado: PASSA. Commit `feat(liturgia): calendário e nomes em polonês` e push.

### Task 3: Conteúdo e vozes em polonês

**Arquivos:**
- Modificar:
  - `contentPath(pl)`;
  - esconder as 2 orações sem texto polonês em pl;
  - padroeira Częstochowa no lugar de Aparecida em tudo o que o pl mostra (convite, padroeira, novena), como o italiano fez com Loreto;
  - `gerar_voz.py` com `--idioma pl`;
  - `clips.dart` e pubspec: `pl_leo` e `pl_elena`;
  - créditos no `app_pl.arb`;
  - `tip_screen.dart`: páginas legais `polityka-prywatnosci.html` e `regulamin.html` para pl.
- Teste:
  - `content_pl_test.dart`: ids iguais aos do pt, exceto as 2 escondidas; 366 chaves MMDD; nada vazio; o terço monta nos 3 tipos e mostra "Zdrowaś Maryjo";
  - `clips_pl_test.dart`: todo passo dos 3 terços aponta para um arquivo em disco.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** ligar o conteúdo.
- [ ] **Passo 3:** escolher na biblioteca da ElevenLabs uma voz masculina e uma feminina polonesas, claras e calmas. O dono delegou e não quer ouvir amostras.
  - Contar os caracteres; acima de US$ 6, parar.
  - Gerar os trechos com -16 LUFS, mono, 64 kbps. As vozes brutas ficam fora do git.
- [ ] **Passo 4:** `flutter test`. Esperado: PASSA. Commit `feat: terço, orações, santos, novenas e vozes em polonês` e push.

### Task 4: Ajustes, avisos, widget e telas

**Arquivos:**
- Modificar:
  - `me_screen.dart`: opção "Polski" e o país PL;
  - `calendarCountryName` de PL em todos os arb, e os nomes dos países já existentes no `app_pl.arb`;
  - Dia das Mães da Polônia (26/5) em `docs/pesquisa/dias-especiais.md`, com fonte;
  - `values-pl/strings.xml`;
  - iOS: `pl` em `CFBundleLocalizations`.
- Teste:
  - escolher Polski muda tudo na hora;
  - lembretes reagendados em pl;
  - nomes dos países sem código cru em todos os idiomas;
  - `polish_layout_test.dart`: as 13 telas em 320×640, com letra 1,3×.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar. Onde o texto estourar, encurtar no ARB.
- [ ] **Passo 3:** `flutter test`. Esperado: PASSA. Commit `feat: ajustes, avisos, widget e telas em polonês` e push.

### Task 5: Loja, site e versão 1.6.0

**Arquivos:**
- Criar:
  - `docs/loja/ficha-pl.md`:
    - Play `pl-PL`, com o nome "Rosario Vivo: Święty Różaniec" (até 30 caracteres), descrição curta, descrição completa e as 4 ofertas ("Mała ofiara", "Średnia ofiara", "Duża ofiara", "Hojna ofiara", com a descrição "Dobrowolne wsparcie, by Rosario Vivo pozostało darmowe. Niczego nie odblokowuje.");
    - Novidades 1.6.0 em pt-BR, pt-PT, es, en, fr, it e pl, com as tags de todas as fichas da Play (pt-BR, pt-PT, es-419, es-ES, es-US, en-US, en-GB, en-AU, en-CA, en-IN, en-SG, en-ZA, fr-FR, fr-CA, it-IT, pl-PL);
    - texto honesto: o que existe no app, sem prometer o que não tem;
  - as imagens em `docs/loja/saida-pl/` e `saida-iphone-pl/`, geradas pelo `telas-loja.yml` com idioma `pl`, calendário PL e preços em złoty (`fake_billing`: zł, por exemplo 4,99 zł / 9,99 zł / 19,99 zł / 49,99 zł);
  - `docs/loja/site-pl/polityka-prywatnosci.html` e `regulamin.html`, traduzidos das páginas em italiano (`docs/loja/site-it/`), com o parágrafo do RODO. **Não publicar:** o controlador publica no site.
- Modificar:
  - `pubspec.yaml`: `version: 1.6.0+10`.

- [ ] **Passo 1:** escrever a ficha e as 2 páginas.
- [ ] **Passo 2:** gerar as fotos e montar. Olhar 3 delas.
- [ ] **Passo 3:** `flutter test` (tudo PASSA). Gerar o APK `C:\appcatolico\apk-teste\Rosario-Vivo-1.6.0-polones.apk`.
- [ ] **Passo 4:** commit `chore: versão 1.6.0 e ficha da loja em polonês` e push. Não criar etiqueta `loja-*`.

**O envio à loja não faz parte deste plano.** Só com o ok do dono, depois da aprovação da 1.5.0.
