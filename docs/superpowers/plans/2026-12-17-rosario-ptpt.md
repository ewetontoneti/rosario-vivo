# Rosário Vivo em português de Portugal (1.3.0): plano de construção

> **Para agentes:** SUB-HABILIDADE OBRIGATÓRIA: usar superpowers:subagent-driven-development, tarefa por tarefa. Os passos usam caixas (`- [ ]`).

**Objetivo:** o app inteiro em português de Portugal, com:
- o calendário dos 7 países;
- Fátima como padroeira;
- vozes de Portugal;
- ficha da loja em pt-PT.

Brasil, espanhol e inglês ficam exatamente como estão.

**Arquitetura:** a mesma do espanhol e do inglês, já pronta neste ramo:
- `AppLanguage` e `locale_choice.dart`;
- `CalendarRules` e `rules_loader.dart`;
- `LiturgyLabels` (`labels_pt/es/en`) e `refs_es/en`;
- conteúdo por pasta de idioma (`assets/conteudo/<idioma>/`) e áudio por pasta de voz.

O português de Portugal é um quarto idioma nesse esquema, com uma diferença: os textos das telas usam `app_pt_PT.arb` só com as chaves que mudam. As demais vêm do `app_pt.arb`, pelo mecanismo normal do Flutter para `Locale('pt','PT')`.

**Tecnologia:** Flutter, Riverpod, ARB, `intl`, `shared_preferences`, ElevenLabs (`tool/audio/gerar_voz.py`).

**Projeto:** `docs/superpowers/specs/2026-12-17-rosario-ptpt-design.md`.

**Ramo:** `plano-9-ptpt`, em `C:\appcatolico-ptpt`. Já tem o espanhol e o inglês (merge 2e2c835).

**Conteúdo já pronto e conferido:** não refazer.
- `app/assets/conteudo/pt_PT/`: os 5 arquivos.
- `app/lib/l10n/app_pt_PT.arb`, com 52 chaves.
- `calendarios/` dos 7 países: PT, AO, MZ, CV, GW, ST e TL.
- Fontes em `docs/pesquisa/pt_PT/`.

## Regras gerais

- Brasil, espanhol e inglês não mudam. Todos os testes que já existem continuam passando.
- `const kPortugueseCountries = {'PT','AO','MZ','CV','GW','ST','TL'}`.
- `enum AppLanguage { pt, es, en, ptPT }`.
- Escolha do idioma: a ordem atual, com uma mudança no passo do `pt`:
  - `pt` com país em `kPortugueseCountries` → `ptPT`;
  - qualquer outro `pt`, inclusive sem país → `pt`.
- Escolha do calendário:
  - `ptPT` com país da lista → o país;
  - `ptPT` sem país da lista → `PT`.
  - A escolha manual aceita os 7 países.
- `dateLocale(ptPT) = 'pt_PT'`.
- O `Locale` do app para `ptPT` é `Locale('pt','PT')`.
- A preferência salva usa o nome `ptPT`, que vem do `name` do enum.
- Português de Portugal:
  - "Avé-Maria", "Pai Nosso", "tu";
  - "telemóvel", "ecrã", "registo", "Páscoa", "facto", "receção".
  - Nada de "você", "celular", "tela", "cadastro", "ônibus" nem "registro" em texto que aparece para quem usa `ptPT`.
- Oração fixa só entra com texto idêntico em 2 fontes. Isso já está conferido em `docs/pesquisa/pt_PT/oracoes-pt_PT.md`.
- Nada de texto com direito autoral (lecionários). Só referências bíblicas, nomes, datas, grau e cor.
- Continua sem internet, sem servidor, sem anúncio, sem assinatura e sem bloqueio.
- Gasto na ElevenLabs acima de US$ 6: parar e pedir ao dono. Nunca imprimir chaves; a chave da ElevenLabs está em `C:\appcatolico\chave\elevenlabs.txt` (`ELEVENLABS_KEY_FILE`).
- Testes com `cd app && flutter test`. Push ao fim de cada tarefa (`git push -u origin plano-9-ptpt`).

## Pontos de atenção da revisão

1. **`pt_BR` em Portugal continua Brasil, e `pt` sem país também.**
   - Teste na Tarefa 1.
2. **Texto do Brasil aparecendo em Portugal.** As chaves criadas depois do `app_pt_PT.arb` (espanhol e inglês) caem no pt-BR.
   - Teste na Tarefa 1: `ptpt_no_brazilian_words` percorre todas as chaves já resolvidas (pt_PT, ou pt quando não houver) e os 5 JSON de `pt_PT/`, e falha com "você", "celular", "tela", "cadastr", "ônibus" ou "registro".
3. **Festa nacional sem leitura nos 7 países.** O cartão nunca fica vazio.
   - Teste na Tarefa 2: `national_proper_always_has_readings` com os 7 países, de 2026 a 2030.
4. **Aparecida no calendário de Portugal.** Em 12/10 não pode aparecer Aparecida em nenhum dos 7 países. Em 13/5, Fátima.
   - Teste na Tarefa 2.
5. **Escolha manual `Português (Portugal)` num celular pt-BR** muda tudo na hora, e "Automático" volta ao Brasil.
   - Teste na Tarefa 4.

---

### Task 1: Português de Portugal como quarto idioma

**Arquivos:**
- Modificar:
  - `app/lib/core/locale_choice.dart`: `ptPT`, `kPortugueseCountries`, as regras acima e `dateLocale`/`longDatePattern`;
  - o `Locale` do `MaterialApp`, `supportedLocales`;
  - os `switch` em `AppLanguage` que o compilador apontar. O conteúdo e a liturgia podem, por enquanto, cair no `pt` com `// TODO(ptPT) Tarefa N`;
  - `app/lib/l10n/app_pt_PT.arb`: conferir as chaves que foram criadas depois dele e acrescentar as que tiverem palavra do Brasil.
- Teste:
  - `app/test/core/locale_choice_test.dart`;
  - `app/test/l10n/ptpt_no_brazilian_words_test.dart`.

- [ ] **Passo 1:** escrever os testes:
  - `pt_PT`, `pt_AO`, `pt_MZ` e `pt_TL` → ptPT com o país;
  - `pt_CH` → pt e BR (país fora da lista);
  - `pt_BR` e `pt` sem país → pt e BR;
  - manual `ptPT` num `pt_BR` → ptPT e PT;
  - `es_MX`, `en_US` e `de_DE` sem mudança;
  - `ptpt_no_brazilian_words` (Ponto 2).
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** implementar.
- [ ] **Passo 4:** `flutter gen-l10n && flutter test`. Esperado: PASSA. Commit `feat(idioma): português de Portugal como quarto idioma` e push.

### Task 2: Liturgia de Portugal e calendários dos 7 países

**Arquivos:**
- Criar:
  - `app/lib/features/liturgy/labels_pt_pt.dart`: rótulos com `pt_PT/santoral_names.json`; pode estender `labels_pt` e mudar só o que difere;
  - se as abreviações bíblicas de Portugal forem diferentes das do Brasil (por exemplo "Act" para Actos dos Apóstolos), `refs_pt_pt.dart`;
  - `docs/pesquisa/leituras-pt_PT.md`.
- Modificar:
  - `liturgy_providers.dart`: rótulos, referências e `readingsUrlFor` para `ptPT`. O link é a página de liturgia diária do Secretariado Nacional de Liturgia, se houver uma estável e pública; senão, `https://www.vaticannews.va/pt/palavra-do-dia.html`. Anotar a escolha e as fontes em `leituras-pt_PT.md`;
  - o carregador dos calendários, para os 7 países. Os ids só do Brasil (`brazilOnlyIds`: Aparecida, Anchieta…) saem.
- Teste: `app/test/features/liturgy/labels_pt_pt_test.dart` e acréscimos em `national_calendars_test.dart`.

- [ ] **Passo 1:** escrever os testes:
  - nenhum nome vazio de 2024 a 2032 em `ptPT`;
  - `national_proper_always_has_readings` com os 7 países;
  - 12/10 sem Aparecida e 13/5 com Fátima nos 7 países (Ponto 4);
  - pelo menos 3 datas por país tiradas de `docs/pesquisa/pt_PT/calendarios/`. Em PT, pelo menos 6, como São João de Brito em 4/2;
  - todas as `ref` de `leituras.json` convertem sem abreviação desconhecida.
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** implementar.
  - O que a pesquisa marca como não confirmado (MZ e GW) fica como está e é listado em `docs/pesquisa/pt_PT/calendarios/README.md`. Não bloqueia.
- [ ] **Passo 4:** `flutter test`. Esperado: PASSA. Commit `feat(liturgia): calendários e nomes de Portugal e países lusófonos` e push.

### Task 3: Conteúdo e vozes de Portugal

**Arquivos:**
- Modificar:
  - `contentPath`, para `ptPT` ler `assets/conteudo/pt_PT/`, e remover os `TODO(ptPT)`;
  - `tool/audio/gerar_voz.py`: `--idioma pt_PT`, com os textos do `pt_PT/terco.json`;
  - `clips.dart` e `audio_prefs.dart`: vozes `ptpt_leo` e `ptpt_elena`, que são o padrão quando o idioma é `ptPT`;
  - os créditos das vozes no `app_pt_PT.arb`.
- Teste:
  - `app/test/features/rosary/content_pt_pt_test.dart`: ids iguais aos do pt; `santos.json` com 366 chaves MMDD; nenhum texto vazio; o terço monta nos 3 tipos; a tela do terço mostra "Avé-Maria"; em PT, no dia 13/5, o cartão do santo mostra Fátima;
  - `app/test/features/audio/clips_pt_pt_test.dart`: todo passo dos 3 tipos aponta para um arquivo em disco.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** ligar o conteúdo.
- [ ] **Passo 3:** escolher na biblioteca da ElevenLabs uma voz masculina e uma feminina com sotaque de Portugal, claras e calmas. O dono delegou a escolha e não quer ouvir amostras.
  - Estimar os caracteres; acima de US$ 6, parar e perguntar.
  - Gerar os trechos com o mesmo acabamento de hoje (-16 LUFS, mono, 64 kbps). As vozes brutas ficam fora do git.
- [ ] **Passo 4:** `flutter test`. Esperado: PASSA. Commit `feat: terço, orações, santos, novenas e vozes de Portugal` e push.

### Task 4: Ajustes, avisos, widget e telas

**Arquivos:**
- Modificar:
  - `me_screen.dart`:
    - Idioma = Automático / Português (Brasil) / Português (Portugal) / Español / English;
    - País do calendário com os 7 países;
  - os dias especiais: o Dia da Mãe dos 7 países vai para `docs/pesquisa/dias-especiais.md`. PT é o 1º domingo de maio; os outros, confirmar na fonte. Sem fonte, o país fica sem o dia;
  - widget Android: `values-pt-rPT/strings.xml`;
  - iOS: `CFBundleLocalizations` com `pt-PT`.
- Teste: acréscimos em `language_settings_test.dart` e `app/test/features/shell/ptpt_layout_test.dart`.

- [ ] **Passo 1:** escrever os testes:
  - escolher Português (Portugal) muda o app na hora, e "Automático" volta (Ponto 5);
  - escolher o país `PT` faz o 13/5 virar Fátima;
  - os lembretes são reagendados em pt-PT;
  - as 13 telas em 320×640 com letra 1,3× não estouram.
- [ ] **Passo 2:** rodar. Esperado: FALHA.
- [ ] **Passo 3:** implementar.
- [ ] **Passo 4:** `flutter test`. Esperado: PASSA. Commit `feat: ajustes, avisos, widget e telas em português de Portugal` e push.

### Task 5: Loja e versão 1.3.0

**Arquivos:**
- Criar:
  - `docs/loja/ficha-pt_PT.md`:
    - Play `pt-PT`, com o nome "Rosário Vivo: Terço e Liturgia", a descrição breve, a descrição completa e as 4 ofertas;
    - "Novidades" da 1.3.0 em pt-BR, es, en e pt-PT;
  - as imagens em `docs/loja/saida-pt_PT/`, geradas pelo `telas-loja.yml` com idioma `pt_PT` e preços em euro.
- Modificar: `app/pubspec.yaml` para `version: 1.3.0+7`, e o que faltar para as fotos (preços de exemplo em euro em `fake_billing` para `ptPT`).

- [ ] **Passo 1:** escrever a ficha.
- [ ] **Passo 2:** gerar as fotos e montar.
- [ ] **Passo 3:** `flutter test` (tudo PASSA). Gerar o APK de teste `C:\appcatolico\apk-teste\Rosario-Vivo-1.3.0-portugal.apk`.
- [ ] **Passo 4:** commit `chore: versão 1.3.0 e ficha da loja em português de Portugal` e push.

**O envio à loja não faz parte deste plano.** Ele só acontece depois da aprovação da 1.2.0 na Play e com o ok do dono.
