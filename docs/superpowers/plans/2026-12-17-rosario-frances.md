# Rosário Vivo em francês (1.4.0): plano de construção

> **Para agentes:** SUB-HABILIDADE OBRIGATÓRIA: usar superpowers:subagent-driven-development, tarefa por tarefa. Os passos usam caixas (`- [ ]`).

**Objetivo:** o app inteiro em francês, com:
- o calendário dos 18 países;
- Nossa Senhora de Lourdes como padroeira;
- vozes em francês;
- fichas da loja `fr-FR` e `fr-CA`.

pt-BR, es, en e pt-PT ficam exatamente como estão.

**Arquitetura:** a mesma do espanhol, do inglês e de Portugal, já pronta neste ramo:
- `AppLanguage` e `locale_choice.dart`;
- `CalendarRules` e `rules_loader.dart`;
- `LiturgyLabels` (`labels_*`) e `refs_*`;
- conteúdo por pasta de idioma;
- áudio por pasta de voz.

O francês é o quinto idioma. Para ver como cada peça foi ligada, siga o modelo dos commits do inglês: db95b78, e215adc, 8b28d2b, 49fd75b, 5f3b7f7 e 0f7862e.

**Tecnologia:** Flutter, Riverpod, ARB, `intl`, `shared_preferences`, ElevenLabs (`tool/audio/gerar_voz.py`).

**Projeto:** `docs/superpowers/specs/2026-12-17-rosario-frances-design.md`.

**Ramo:** `plano-9-frances`, em `C:\appcatolico-frances`.

## Regras gerais

- pt-BR, es, en e pt-PT não mudam. Todos os testes que já existem continuam passando.
- `const kFrenchCountries = {'FR','BE','CH','LU','CA','HT','CD','CM','CI','MG','BI','RW','BF','SN','TG','BJ','GA','CG'}`.
- `enum AppLanguage { pt, es, en, ptPT, fr }`. O `Locale` é `Locale('fr')`, e `dateLocale(fr) = 'fr'`.
- Escolha do idioma, na ordem atual com o francês acrescentado:
  - manual;
  - `pt` (com a regra de Portugal), `es`, `en`, `fr`;
  - outra língua num país de `kEnglishCountries` → en;
  - num país de `kSpanishCountries` → es;
  - num país de `kFrenchCountries` → fr;
  - senão en.
- Escolha do calendário:
  - fr com país em `kFrenchCountries` → o país;
  - senão `ROMANO`;
  - a escolha manual aceita os 18 países.
  - O Canadá usa um `CA.json` só, com os nomes em francês (vindos do `CA.fr.json`) quando o idioma é fr.
- Francês da França, com "vous" nas telas, como é o uso comum em apps religiosos franceses. As orações seguem o texto conferido.
- As 3 orações sem fonte ficam escondidas em fr: Offrande du jour, o final de Viens Esprit Saint e Jésus doux et humble.
- Nada de texto com direito autoral (lecionários da AELF). Só referências, nomes, datas, grau e cor.
- Continua sem internet, sem servidor, sem anúncio, sem assinatura e sem bloqueio.
- Gasto na ElevenLabs acima de US$ 6: parar e perguntar ao dono. Nunca imprimir chaves (`ELEVENLABS_KEY_FILE` = `C:\appcatolico\chave\elevenlabs.txt`).
- Testes com `cd app && flutter test`. Push ao fim de cada tarefa (`git push -u origin plano-9-frances`).

## Pontos de atenção da revisão

1. **`en_CA` continua inglês e `fr_CA` vira francês,** os dois com o calendário `CA`, cada um com os nomes no seu idioma.
   - Teste na Tarefa 1 e na Tarefa 2.
2. **Língua local africana,** como `ln_CD`, `wo_SN`, `rw_RW` e `mg_MG`, → francês com o país.
   - Teste na Tarefa 1.
3. **Festa nacional sem leitura nos 18 países.** O cartão nunca fica vazio.
   - Teste na Tarefa 2, de 2026 a 2030.
4. **Aparecida não aparece em francês.** Em 12/10, nenhum dos 18 países mostra Aparecida.
   - Teste na Tarefa 2.
5. **Francês com letra grande em 320 pontos.** As frases em francês são mais longas; nada pode estourar.
   - Teste na Tarefa 4.

---

### Task 1: Francês como quinto idioma

**Arquivos:**
- Modificar:
  - `locale_choice.dart`;
  - `app.dart` (`supportedLocales`);
  - os `switch` em `AppLanguage`, com `// TODO(fr) Tarefa N` onde o conteúdo e a liturgia ainda caem em outro idioma;
  - `app_fr.arb`: acrescentar as 12 chaves que faltam.
- Teste:
  - `locale_choice_test.dart`: `fr_FR` → fr/FR; `fr_CA` → fr/CA; `en_CA` → en/CA; `fr_US` → fr/ROMANO; `ln_CD`, `wo_SN`, `rw_RW` e `mg_MG` → fr com o país; `de_DE` → en; os casos antigos sem mudança;
  - o teste de chaves iguais exigindo também `app_fr.arb`.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar.
- [ ] **Passo 3:** `flutter gen-l10n && flutter test`. Esperado: PASSA. Commit `feat(idioma): francês como quinto idioma` e push.

### Task 2: Liturgia em francês e calendários dos 18 países

**Arquivos:**
- Criar:
  - `labels_fr.dart` (`santoral_names.json` do fr);
  - `refs_fr.dart` (abreviações da Bíblia da AELF, por exemplo `Jn 3, 16-18`, `Ac`, `Rm`, `1 Co`, `Ps`, e a numeração dos salmos usada pela AELF, conferida em 2 fontes);
  - `docs/pesquisa/leituras-fr.md`.
- Modificar:
  - `liturgy_providers.dart`: rótulos, referências e `readingsUrlFor` para fr. A AELF é o padrão; para o Canadá, ver a decisão do projeto. Conferir que a URL responde 200;
  - `rules_loader.dart`: os 18 países;
  - o Canadá: transformar `CA.fr.json` em nomes em francês para o `CA.json` (mesmo mecanismo do `US.en.names.json`) e apagar o `CA.fr.json`;
  - `pubspec.yaml`: `assets/conteudo/fr/`.
- Teste: `labels_fr_test.dart` e acréscimos em `national_calendars_test.dart`:
  - nenhum nome vazio de 2024 a 2032;
  - todo id próprio dos 18 países com nome em francês;
  - `national_proper_always_has_readings` com os 18;
  - 12/10 sem Aparecida;
  - pelo menos 3 datas por país em FR, BE, CH, LU e CA, tiradas de `docs/pesquisa` (por exemplo, FR: Ste Jeanne d'Arc em 30/5; CA: St André Bessette em 7/1);
  - `fr_CA` mostra nomes em francês e `en_CA` em inglês no mesmo dia;
  - todas as `ref` de `leituras.json` convertem.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar. O que não tem fonte (HT e África) fica listado em `docs/pesquisa/calendarios-fr/README.md` e não bloqueia.
- [ ] **Passo 3:** `flutter test`. Esperado: PASSA. Commit `feat(liturgia): calendários e nomes em francês` e push.

### Task 3: Conteúdo e vozes em francês

**Arquivos:**
- Modificar:
  - `contentPath(fr)`;
  - esconder as 3 orações sem fonte em fr;
  - padroeira Lourdes no lugar de Aparecida no que o fr mostra;
  - `gerar_voz.py` com `--idioma fr`;
  - `clips.dart` e pubspec: `fr_leo` e `fr_elena`;
  - créditos no `app_fr.arb`.
- Teste:
  - `content_fr_test.dart`: ids iguais aos do pt, exceto as 3 escondidas; 366 chaves MMDD; nada vazio; o terço monta nos 3 tipos e mostra "Je vous salue, Marie";
  - `clips_fr_test.dart`: todo passo dos 3 terços aponta para um arquivo em disco.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** ligar o conteúdo.
- [ ] **Passo 3:** escolher na biblioteca da ElevenLabs uma voz masculina e uma feminina francesas (França), claras e calmas. O dono delegou e não quer ouvir amostras.
  - Contar os caracteres; acima de US$ 6, parar.
  - Gerar os trechos com -16 LUFS, mono, 64 kbps. As vozes brutas ficam fora do git.
- [ ] **Passo 4:** `flutter test`. Esperado: PASSA. Commit `feat: terço, orações, santos, novenas e vozes em francês` e push.

### Task 4: Ajustes, avisos, widget e telas

**Arquivos:**
- Modificar:
  - `me_screen.dart`: opção "Français" e os 18 países;
  - `calendarCountryName` dos 18 países em todos os arb (pt, pt_PT, es, en e fr);
  - Dia das Mães em `docs/pesquisa/dias-especiais.md`, só com fonte;
  - `values-fr/strings.xml`;
  - iOS: `fr` em `CFBundleLocalizations`.
- Teste:
  - escolher Français muda tudo na hora;
  - lembretes reagendados em fr;
  - nomes dos países sem código cru em todos os idiomas;
  - `french_layout_test.dart`: as 13 telas em 320×640, com letra 1,3×.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar. Onde o texto estourar, encurtar no ARB.
- [ ] **Passo 3:** `flutter test`. Esperado: PASSA. Commit `feat: ajustes, avisos, widget e telas em francês` e push.

### Task 5: Loja e versão 1.4.0

**Arquivos:**
- Criar:
  - `docs/loja/ficha-fr.md`:
    - Play `fr-FR` e `fr-CA`, com o nome "Rosario Vivo : Saint Rosaire" (até 30 caracteres), descrição curta, descrição completa e as 4 ofertas;
    - Novidades 1.4.0 em pt-BR, pt-PT, es, en e fr;
  - as imagens em `docs/loja/saida-fr/`, geradas pelo `telas-loja.yml` com idioma `fr`, calendário FR e preços em euro.
- Modificar:
  - `fake_billing`: euro para fr;
  - `pubspec.yaml`: `version: 1.4.0+8`.

- [ ] **Passo 1:** escrever a ficha.
- [ ] **Passo 2:** gerar as fotos e montar. Olhar 3 delas.
- [ ] **Passo 3:** `flutter test` (tudo PASSA). Gerar o APK `C:\appcatolico\apk-teste\Rosario-Vivo-1.4.0-frances.apk`.
- [ ] **Passo 4:** commit `chore: versão 1.4.0 e ficha da loja em francês` e push. Não criar etiqueta `loja-*`.

**O envio à loja não faz parte deste plano.** Só depois da aprovação da 1.3.0 e com o ok do dono.
