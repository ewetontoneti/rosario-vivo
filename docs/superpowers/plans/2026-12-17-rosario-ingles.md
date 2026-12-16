# Rosário Vivo em inglês (1.2.0): plano de construção

> **Para agentes:** SUB-HABILIDADE OBRIGATÓRIA: usar superpowers:subagent-driven-development, tarefa por tarefa. Os passos usam caixas (`- [ ]`).

**Objetivo:** o app inteiro em inglês, com o calendário de cada país de língua inglesa da lista, vozes em inglês, loja e site em inglês. Português e espanhol ficam exatamente como estão.

**Arquitetura:** a mesma do espanhol, que já está pronta neste ramo:
- `AppLanguage`, `locale_choice.dart`, `CalendarRules` e `rules_loader.dart`, `LiturgyLabels` (`labels_pt/es`), `refs_es.dart`;
- conteúdo por pasta de idioma (`assets/conteudo/es/…`), áudio por pasta de voz (`assets/audio/es_<voz>/`).

O inglês é um terceiro idioma nesse mesmo esquema.

**Tecnologia:** Flutter, Riverpod, ARB, `intl`, `shared_preferences`, ElevenLabs (`tool/audio/gerar_voz.py`).

**Projeto:** `docs/superpowers/specs/2026-12-16-rosario-ingles-design.md`, que segue `2026-12-16-rosario-espanhol-design.md`.

**Ramo:** `plano-8-ingles`, em `C:\appcatolico-ingles`. Já tem o espanhol completo (merge de `plano-7-espanhol`, e00a2c6).

**Conteúdo já pronto e conferido neste ramo:** não refazer, só ligar e corrigir o que os testes apontarem.
- `app/lib/l10n/app_en.arb`: 199 de 209 chaves; faltam as 10 criadas no espanhol.
- `app/assets/conteudo/en/`: `terco.json`, `oracoes.json`, `santos.json`, `novenas.json` e `santoral_names.json`.
- `app/assets/conteudo/calendarios/`:
  - os 16 países: PH, US, NG, IN, UG, TZ, KE, CA, GB, IE, AU, NZ, GH, ZM, MW e ZA;
  - `US.en.names.json` e `US.en.missing_propio.json`.
- Fontes em `docs/pesquisa/en/` e `docs/pesquisa/calendarios-en/`.

## Regras gerais

- Português e espanhol não mudam. Todos os testes que já existem continuam passando.
  - Única exceção, decidida aqui: o caso `en_US → es` de `locale_choice_test.dart` passa a ser `en_US → en`.
- `const kEnglishCountries = {'PH','US','NG','IN','UG','TZ','KE','CA','GB','IE','AU','NZ','GH','ZM','MW','ZA'}`.
- Escolha do idioma, nesta ordem:
  1. a escolha manual;
  2. celular em `pt` → pt;
  3. celular em `es` → es;
  4. celular em `en` → en;
  5. outro idioma num país de `kEnglishCountries` → en;
  6. outro idioma num país de `kSpanishCountries` → es;
  7. qualquer outro caso → en.

  O item 7 mudou: antes era pt. Com o inglês, quem fala uma língua que o app não tem entende mais fácil inglês do que português.
- Escolha do calendário, nesta ordem:
  1. a escolha manual;
  2. pt → `BR`;
  3. es com país em `kSpanishCountries` → o país;
  4. en com país em `kEnglishCountries` → o país;
  5. qualquer outro caso → `ROMANO`.
- Os EUA estão nas duas listas e usam um só calendário `US`, com nomes em espanhol ou em inglês conforme o idioma.
- Oração fixa só entra com texto idêntico em 2 fontes. Já está conferido em `docs/pesquisa/en/oracoes-en.md`.
- Nada de texto com direito autoral (ICEL, NABRE, lecionários). Só referências bíblicas, nomes, datas, grau e cor.
- Continua sem internet, sem servidor, sem anúncio, sem assinatura e sem bloqueio.
- Gasto na ElevenLabs acima de US$ 6: parar e pedir ao dono. Nunca imprimir chaves.
- Testes com `cd app && flutter test`. Push ao fim de cada tarefa.

## Pontos de atenção da revisão

1. **`en_US` antes ia para o espanhol.** Agora vai para o inglês com o calendário `US`, e `es_US` continua espanhol com `US`.
   - Teste na Tarefa 1.
2. **Inglês de país fora da lista** (`en_DE`, `en` puro, `en_001`). Usa `ROMANO`, e todo dia tem leituras.
   - Teste na Tarefa 2: `roman_en_every_day_has_readings`.
3. **Língua sem suporte** (`de_DE`, `fr_FR`, `ja_JP`) → inglês com `ROMANO`, sem erro.
   - Teste na Tarefa 1.
4. **Festa nacional sem leitura própria** nos 16 países. O cartão nunca fica vazio.
   - Teste na Tarefa 2: `national_proper_always_has_readings` cobrindo os 16 países, de 2026 a 2030.
5. **Inglês com letra grande em tela de 320 pontos.** Nada estoura.
   - Teste na Tarefa 5: `english_no_overflow_small_screen`.

---

### Task 1: Inglês como terceiro idioma

**Arquivos:**
- Modificar:
  - `app/lib/core/locale_choice.dart`: `enum AppLanguage { pt, es, en }`, `kEnglishCountries`, a ordem nova das Regras gerais e `dateLocale(en) = 'en'`;
  - `app/lib/l10n/app_en.arb`: acrescentar as 10 chaves que faltam;
  - os `switch` em `AppLanguage` que o compilador apontar. Os que escolhem conteúdo e liturgia podem, por enquanto, cair no espanhol ou no português com um `// TODO(en) Tarefa N`; as Tarefas 2 e 3 removem esses TODOs.
- Teste: `app/test/core/locale_choice_test.dart` e o teste de chaves iguais em `no_hardcoded_portuguese_test.dart`, que passa a exigir também `app_en.arb`.

- [ ] **Passo 1:** acrescentar os casos ao teste:
  - `en_US` → en e US;
  - `es_US` → es e US;
  - `en_PH` → en e PH;
  - `en_GB` → en e GB;
  - `en_DE` → en e ROMANO;
  - `en` sem região → en e ROMANO;
  - `de_DE` → en e ROMANO;
  - `fil_PH` → en e PH;
  - `ca_ES` → es e ES (continua);
  - `pt_US` → pt e BR (continua);
  - escolha manual `en` num `pt_BR` → en e ROMANO.
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** implementar e completar o ARB, no mesmo tom simples e caloroso do inglês que já existe.
- [ ] **Passo 4:** `flutter gen-l10n && flutter test`. Esperado: PASSA. Commit `feat(idioma): inglês como terceiro idioma` e push.

### Task 2: Liturgia em inglês e calendários dos 16 países

**Arquivos:**
- Criar:
  - `app/lib/features/liturgy/labels_en.dart` (`class EnLabels implements LiturgyLabels`, usando `santoral_names.json`);
  - `app/lib/features/liturgy/refs_en.dart`;
  - `docs/pesquisa/leituras-en.md`.
- Modificar:
  - `liturgy_providers.dart`: rótulos, referências e `readingsUrlFor` em inglês. Para `US`: `https://bible.usccb.org/daily-bible-reading`. Para os demais: `https://www.vaticannews.va/en/word-of-the-day.html`;
  - o carregamento dos calendários, para que o `US` use `US.en.names.json` e `US.en.missing_propio.json` com app em inglês. Pode juntar tudo num `US.json` só, se ficar mais simples;
  - `brazilOnlyIds` e o que o espanhol já faz por país continuam valendo.
- Teste: `app/test/features/liturgy/labels_en_test.dart` e acréscimos em `national_calendars_test.dart`.

**Interfaces:** `String refEn(String refPt)`:
- abreviações dos lecionários de língua inglesa: Jn, Acts, Ps, Jas, 1 Pt, Rom, Gen, Ex, Is, Jer, Mt, Mk, Lk etc.;
- salmos na numeração hebraica (`Ps 91:1-2`), que é a dos lecionários em inglês. O construtor confere isso em 2 fontes e anota em `leituras-en.md`;
- separador de capítulo e versículo `:`, como em `Mt 18:1-5`.

- [ ] **Passo 1:** escrever os testes:
  - `refEn('Jo 3,16-18') == 'Jn 3:16-18'`;
  - todos os `ref` de `leituras.json` convertem sem abreviação desconhecida;
  - `EnLabels().temporal('christmas', …) == 'The Nativity of the Lord'`;
  - nenhum nome vazio de 2024 a 2032;
  - `roman_en_every_day_has_readings`;
  - `national_proper_always_has_readings` com os 16 países;
  - pelo menos 3 datas por país tiradas de `docs/pesquisa/calendarios-en/<país>.md`. Nos rigorosos (PH, US, GB, IE, AU, CA, NG), pelo menos 6 em 2 anos. Exemplos a confirmar nas fontes: PH Santo Lorenzo Ruiz em 28/9; IE São Patrício em 17/3, solenidade; AU Mary MacKillop em 8/8, solenidade; GB São Jorge em 23/4; US Guadalupe em 12/12.
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** implementar.
  - O que a pesquisa marca como não confirmado (CA e países africanos) fica como está e é listado em `docs/pesquisa/calendarios-en/README.md`. Não bloqueia.
- [ ] **Passo 4:** `flutter test`. Esperado: PASSA. Commit `feat(liturgia): nomes, referências e calendários em inglês` e push.

### Task 3: Conteúdo em inglês ligado no app

**Arquivos:**
- Modificar: `contentPath` e os carregadores do terço, das orações, dos santos e das novenas, para que `en` leia `assets/conteudo/en/<arquivo>`. Remover os `TODO(en)` da Tarefa 1.
- Teste: `app/test/features/rosary/content_en_test.dart`.

- [ ] **Passo 1:** escrever o teste:
  - os ids de `en/terco.json`, `en/oracoes.json` e `en/novenas.json` são iguais aos dos arquivos pt; as novenas próprias de país, se houver, são permitidas a mais;
  - `en/santos.json` tem 366 chaves MMDD, mais as chaves `<país>.<id>` dos santos próprios dos 16 países;
  - nenhum texto vazio;
  - o terço monta em inglês nos 3 tipos;
  - a tela do terço com `AppLanguage.en` mostra "Hail Mary, full of grace";
  - no `IE`, em 17/3, o cartão do santo mostra São Patrício.
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** ligar. Onde faltar texto de santo próprio, escrever um curto, só com fatos da fonte.
- [ ] **Passo 4:** `flutter test`. Esperado: PASSA. Commit `feat(conteúdo): terço, orações, santos e novenas em inglês` e push.

### Task 4: Vozes em inglês

**Arquivos:**
- Modificar:
  - `tool/audio/gerar_voz.py` (`--idioma en`, ordinais e adjetivos em inglês);
  - `clips.dart` e `audio_prefs.dart` (`en_leo` e `en_elena`);
  - os créditos das vozes em `app_en.arb`.
- Teste: `app/test/features/audio/clips_en_test.dart`, que confere que todo passo dos 3 tipos de terço aponta para um arquivo em disco.

- [ ] **Passo 1:** escolher 3 candidatas masculinas e 3 femininas na biblioteca da ElevenLabs, com sotaque neutro e claro, de preferência americano.
  - Gerar uma amostra da Hail Mary em cada uma.
  - Salvar as amostras em `OneDrive\Área de Trabalho\vozes-ingles`.
  - **Parar e levar ao dono** para escolher. Junto, estimar o custo; acima de US$ 6, perguntar.
- [ ] **Passo 2:** com a escolha do dono, gerar os trechos com o mesmo acabamento de hoje (-16 LUFS, mono, 64 kbps). As vozes brutas ficam fora do git.
- [ ] **Passo 3:** escrever o teste e rodar `flutter test`. Esperado: PASSA. Commit `feat(áudio): vozes do terço em inglês` e push.

### Task 5: Ajustes, avisos, widget e telas em inglês

**Arquivos:**
- Modificar:
  - `me_screen.dart`: Idioma = Automático / Português / Español / English; País do calendário com os 16 países;
  - os dias especiais por país em inglês. O Dia das Mães por país vai para `docs/pesquisa/dias-especiais.md`:
    - GB e IE: Mothering Sunday, 4º domingo da Quaresma;
    - US, CA, AU, NZ, PH, IN, ZA, GH e os demais: confirmar na fonte;
  - widget Android: `values-en/strings.xml`, ou os textos que já vêm do Dart;
  - iOS: `CFBundleLocalizations` com `en`.
- Teste: `language_settings_test.dart` (acréscimos) e `app/test/features/shell/english_layout_test.dart`.

- [ ] **Passo 1:** escrever os testes:
  - escolher English muda o app na hora;
  - escolher o país `IE` faz o 17/3 virar São Patrício;
  - os lembretes são reagendados em inglês (`reminders_resync_on_language_change` com en);
  - `english_no_overflow_small_screen`: as 13 telas em 320×640 com letra 1,3×.
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** implementar. Onde o texto estourar, encurtar a frase no ARB.
- [ ] **Passo 4:** `flutter test`. Esperado: PASSA. Commit `feat: ajustes, avisos, widget e telas em inglês` e push.

### Task 6: Site, loja e versão 1.2.0

**Arquivos:**
- Criar:
  - `site/privacy.html` e `site/terms.html`;
  - `docs/loja/ficha-en.md`:
    - Play: `en-US`, `en-GB`, `en-AU`, `en-CA` e `en-IN`;
    - Apple: `en-US`, `en-GB`, `en-AU` e `en-CA`;
    - nome (até 30 caracteres), descrições, subtítulo, palavras de busca e as 4 ofertas;
  - as imagens em `docs/loja/saida-en/` e `saida-iphone-en/`.
- Modificar: `tip_screen` (páginas legais em inglês) e `app/pubspec.yaml` para `version: 1.2.0+6`.

- [ ] **Passo 1:** pesquisar palavras de busca ("rosary", "holy rosary", "catholic prayers", "daily readings"…) e propor 2 opções de nome. **Parar e levar ao dono.**
- [ ] **Passo 2:** escrever a ficha e as páginas do site.
- [ ] **Passo 3:** gerar as fotos pelo `telas-loja.yml` com idioma `en` e montar.
- [ ] **Passo 4:** `flutter test` (tudo PASSA). Gerar o APK de teste `C:\appcatolico\apk-teste\Rosario-Vivo-1.2.0-ingles.apk` e avisar o dono.
- [ ] **Passo 5:** commit `chore: versão 1.2.0, site e ficha da loja em inglês` e push.

**O envio às lojas não faz parte deste plano.** Depois do "tá ok" do dono e da aprovação do espanhol, um passo à parte publica o site, preenche as fichas, traduz as ofertas, abre os países e envia. Cada envio é confirmado com o dono.
