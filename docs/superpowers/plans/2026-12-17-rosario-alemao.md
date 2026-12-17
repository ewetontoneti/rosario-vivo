# Rosário Vivo em alemão (1.7.0): plano de construção

> **Para agentes:** SUB-HABILIDADE OBRIGATÓRIA: usar superpowers:subagent-driven-development, tarefa por tarefa. Os passos usam caixas (`- [ ]`).

**Objetivo:** o app inteiro em alemão, com:
- os calendários DE, AT e LI, e o CH e o LU com nomes em alemão;
- Nossa Senhora de Altötting como padroeira;
- vozes em alemão;
- a ficha da loja `de-DE`;
- as páginas legais em alemão no site.

Os idiomas pt-BR, es, en, pt-PT, fr, it e pl ficam exatamente como estão.

**Arquitetura:** a mesma dos outros idiomas, que já está pronta neste ramo:
- `AppLanguage` e `locale_choice.dart`;
- `CalendarRules` e `rules_loader.dart`;
- `LiturgyLabels` (`labels_*`) e `refs_*`;
- o conteúdo por pasta de idioma;
- o áudio por pasta de voz.

O alemão é o oitavo idioma. **Modelo a seguir: os commits do polonês** neste mesmo ramo (`git log --oneline f2b7c0d..2e1d6bc`):
- 74d756c (idioma);
- b08cd54 (liturgia e calendário);
- 0791da2 (conteúdo e vozes);
- 3eb0163 e fdf6bb5 (telas, Dia das Mães, Android e iOS);
- ea1625d e 2e1d6bc (loja, versão e ajustes da revisão final, incluindo a busca sem acentos em `normalize()`).

O caso de **Suíça com dois idiomas** já existe para o italiano (`CH.it.names.json` em `rules_loader.dart`). O alemão segue o mesmo caminho com `CH.de.names.json` e `LU.de.names.json`.

**Tecnologia:** Flutter, Riverpod, ARB, `intl`, `shared_preferences` e ElevenLabs (`tool/audio/gerar_voz.py`).

**Projeto:** `docs/superpowers/specs/2026-12-17-rosario-alemao-design.md`.

**Ramo:** `plano-12-alemao`, em `C:\appcatolico-alemao-app`.

## Regras gerais

### O que não pode mudar

- Os idiomas pt-BR, es, en, pt-PT, fr, it e pl não mudam. Todos os testes que já existem continuam passando.
- Nada de texto com direito autoral, como a Einheitsübersetzung, o Messlektionar e o Gotteslob na íntegra fora das orações conferidas. Só entram referências, nomes, datas, grau e cor.
- O app continua sem internet, sem servidor, sem anúncio, sem assinatura e sem bloqueio.

### Idioma, países e calendário

- `const kGermanCountries = {'DE', 'AT', 'LI'}`.
- `enum AppLanguage { pt, es, en, ptPT, fr, it, pl, de }`. O `Locale` é `Locale('de')`, e `dateLocale(de) = 'de'`.
- **Escolha do idioma**, na ordem atual com o alemão acrescentado:
  1. a escolha manual;
  2. o idioma do celular: `pt` (com a regra de Portugal), `es`, `en`, `fr`, `it`, `pl` ou `de`;
  3. as regras de país que já existem;
  4. num país de `kGermanCountries`, o alemão;
  5. senão, o inglês.
- **Escolha do calendário para o alemão:**
  - com o país DE, AT ou LI, usa o calendário do próprio país;
  - com o país CH, usa o CH com os nomes de `CH.de.names.json`;
  - com o país LU, usa o LU com os nomes de `LU.de.names.json`;
  - senão, usa o `ROMANO`.
  - A escolha manual também aceita DE, AT e LI.

### Textos e orações

- **Tratamento:** "du" nas telas. **Conferir o `app_de.arb` que veio pronto e deixar tudo nesse mesmo tratamento.** As orações seguem o texto conferido.
- **Plural:** só `one` e `other`.
- **Datas:**
  - o formato é "Donnerstag, 17. Dezember" e "Dezember 2026", sem o "de" do português;
  - o dia leva ponto ("17.").
- **Nome do app em alemão:** "Rosario Vivo", sem acento.
- **Orações escondidas em de:** o `bendito`, que é uma devoção brasileira, e toda fórmula tradicional sem texto alemão estabelecido.
  - A fonte é `docs/pesquisa/de/oracoes-de.md`: o status "TRADUÇÃO NOSSA" numa oração tradicional fixa.
  - As orações de intenção escritas por nós continuam, como em todos os idiomas.
  - A lista final é registrada no relatório.

### Gastos, chaves e entrega

- Gasto na ElevenLabs acima de US$ 6: parar e perguntar ao dono. Nunca imprimir chaves (`ELEVENLABS_KEY_FILE` = `C:\appcatolico\chave\elevenlabs.txt`).
- Testes com `cd app && flutter test`. Push ao fim de cada tarefa (`git push -u origin plano-12-alemao`).

## Pontos de atenção da revisão

1. **Escolha de idioma e calendário.** Os casos esperados são:

   | Celular | Resultado |
   |---|---|
   | `de_DE` | de/DE |
   | `de_AT` | de/AT |
   | `de_LI` | de/LI |
   | `de_CH` | de/CH (nomes em alemão) |
   | `de_LU` | de/LU (nomes em alemão) |
   | `de_US` | de/ROMANO |
   | `en_DE` | en, com o calendário que en_FR e en_PL usam |
   | `tr_DE` | de/DE |
   | `fr_CH` | igual a hoje |
   | `it_CH` | igual a hoje |

   Teste na Tarefa 1.
2. **Suíça em alemão.** Nenhum nome em francês aparece com o idioma de. O fr_CH e o it_CH continuam iguais. Teste na Tarefa 2.
3. **Festa nacional sem leitura.** O cartão nunca fica vazio, de 2026 a 2030, em DE, AT e LI. Teste na Tarefa 2.
4. **Aparecida não aparece em alemão.** Em 12/10 não há Aparecida. A padroeira das telas é Altötting, na data da pesquisa. Teste na Tarefa 2 e na Tarefa 3.
5. **Palavras alemãs longas com letra grande em 320 pontos.** Por exemplo "Barmherzigkeitsrosenkranz" e "Erinnerungen". Nada pode estourar; onde precisar, encurtar no ARB ou permitir quebra. Teste na Tarefa 4.

---

### Task 1: Alemão como oitavo idioma

**Arquivos:**
- Modificar:
  - `locale_choice.dart` (com os formatos de data em alemão);
  - `app.dart` (`supportedLocales`);
  - os `switch` em `AppLanguage`, com `// TODO(de) Tarefa N` onde o conteúdo e a liturgia ainda caem em outro idioma;
  - `app_de.arb`: acrescentar todas as chaves que existem no `app_pl.arb` e faltam no de (calendário, idioma, widget, convites e o que mais faltar), o nome sem acento e os plurais;
  - `languageDe` ("Deutsch") em todos os arb.
- Teste:
  - `locale_choice_test.dart` com os casos do ponto de atenção 1, e os antigos sem mudança;
  - datas em alemão;
  - o teste de chaves iguais exigindo também o `app_de.arb`.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar.
- [ ] **Passo 3:** `flutter gen-l10n && flutter test`. Esperado: PASSA. Commit `feat(idioma): alemão como oitavo idioma` e push.

### Task 2: Liturgia em alemão e calendários DE, AT, LI, CH e LU

**Arquivos:**
- Criar:
  - `labels_de.dart` (com o `santoral_names.json` do de);
  - `refs_de.dart`, com as siglas da Einheitsübersetzung (por exemplo `Joh 3,16-18`, `Apg`, `Röm`, `1 Kor`, `Ps`, `Lk`, `Mk`, `Offb`, `Sir`, `Weish`) e a numeração dos salmos do lecionário alemão (hebraica), conferida em 2 fontes;
  - `docs/pesquisa/leituras-de.md`.
- Modificar:
  - `liturgy_providers.dart`: os rótulos, as referências e o `readingsUrlFor` para de. Escolher uma página oficial em alemão com as leituras do dia (por exemplo o Schott da Abadia de Beuron, ou a página de evangelho do dia do Vatican News em alemão) e conferir que responde 200;
  - `rules_loader.dart`: carregar DE, AT e LI; para o de, carregar os nomes de CH.de e LU.de, como o CH.it;
  - carregar o `leituras_propias.de.json` para o de;
  - `pubspec.yaml`: `assets/conteudo/de/`;
  - `me_screen.dart`: os países DE, AT e LI na escolha manual.
- Teste: `labels_de_test.dart` e acréscimos em `national_calendars_test.dart`:
  - nenhum nome vazio de 2024 a 2032, em DE, AT, LI, CH e LU com o idioma de;
  - todo id próprio desses países com nome em alemão;
  - `national_proper_always_has_readings` com DE, AT e LI em de;
  - 12/10 sem Aparecida;
  - as datas e os graus tirados de `docs/pesquisa/de/calendarios/*.md` (pelo menos 3 por país, incluindo as regras de Epifania, Ascensão e Corpus Christi);
  - todas as `ref` convertem.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar. O que não tem fonte fica listado na pesquisa e não bloqueia.
- [ ] **Passo 3:** `flutter test`. Esperado: PASSA. Commit `feat(liturgia): calendários e nomes em alemão` e push.

### Task 3: Conteúdo e vozes em alemão

**Arquivos:**
- Modificar:
  - `contentPath(de)`;
  - esconder em de as orações da regra geral;
  - pôr Altötting no lugar de Aparecida em tudo o que o de mostra (convite, padroeira e novena), como o polonês fez com Częstochowa. O convite da festa só aparece com o idioma de (lição do polonês, fdf6bb5);
  - `normalize()` em `prayers_content.dart`: a busca sem acentos também para ä, ö, ü e ß ("ß" → "ss");
  - `gerar_voz.py` com `--idioma de`;
  - `clips.dart` e pubspec: `de_leo` e `de_elena`;
  - os créditos no `app_de.arb`;
  - `tip_screen.dart`: as páginas legais `datenschutz.html` e `nutzungsbedingungen.html` para de.
- Teste:
  - `content_de_test.dart`: ids iguais aos do pt, exceto os escondidos; 366 chaves MMDD; nada vazio; o terço monta nos 3 tipos e mostra "Gegrüßet seist du, Maria"; a busca por "gruss" acha a Ave-Maria;
  - `clips_de_test.dart`: todo passo dos 3 terços aponta para um arquivo em disco.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** ligar o conteúdo.
- [ ] **Passo 3:** escolher na biblioteca da ElevenLabs uma voz masculina e uma feminina alemãs, claras e calmas. O dono delegou a escolha e não quer ouvir amostras.
  - Contar os caracteres; se passar de US$ 6, parar.
  - Gerar os trechos com -16 LUFS, mono, 64 kbps. As vozes brutas ficam fora do git.
- [ ] **Passo 4:** `flutter test`. Esperado: PASSA. Commit `feat: terço, orações, santos, novenas e vozes em alemão` e push.

### Task 4: Ajustes, avisos, widget e telas

**Arquivos:**
- Modificar:
  - `me_screen.dart`: a opção "Deutsch";
  - o `calendarCountryName` de DE, AT e LI em todos os arb, e os nomes dos países já existentes no `app_de.arb`;
  - o Dia das Mães em `docs/pesquisa/dias-especiais.md`, com fonte: 2º domingo de maio para DE, AT, CH e LI; a data própria de LU;
  - `values-de/strings.xml`;
  - iOS: `de` em `CFBundleLocalizations`.
- Teste:
  - escolher Deutsch muda tudo na hora;
  - os lembretes são reagendados em de;
  - os nomes dos países aparecem sem código cru em todos os idiomas;
  - `german_layout_test.dart`: as 13 telas em 320×640, com letra 1,3×.

- [ ] **Passo 1:** escrever os testes. Rodar. Esperado: FALHA.
- [ ] **Passo 2:** implementar. Onde o texto estourar, encurtar no ARB.
- [ ] **Passo 3:** `flutter test`. Esperado: PASSA. Commit `feat: ajustes, avisos, widget e telas em alemão` e push.

### Task 5: Loja, site e versão 1.7.0

**Arquivos:**
- Criar:
  - `docs/loja/ficha-de.md`:
    - Play `de-DE`, com o nome "Rosario Vivo: Rosenkranz" (até 30 caracteres), a descrição curta, a descrição completa e as 4 ofertas ("Kleine Gabe", "Mittlere Gabe", "Große Gabe" e "Großzügige Gabe", com a descrição "Freiwillige Unterstützung, damit Rosario Vivo kostenlos bleibt. Schaltet nichts frei.");
    - as Novidades da 1.7.0 em pt-BR, pt-PT, es, en, fr, it, pl e de, com as tags de todas as fichas da Play (pt-BR, pt-PT, es-419, es-ES, es-US, en-US, en-GB, en-AU, en-CA, en-IN, en-SG, en-ZA, fr-FR, fr-CA, it-IT, pl-PL, de-DE);
    - um texto honesto: o que existe no app, sem prometer o que ele não tem;
  - as imagens em `docs/loja/saida-de/` e `saida-iphone-de/`, geradas pelo `telas-loja.yml` com o idioma `de`, o calendário DE e os preços em euro (`fake_billing`: 0,99 € / 1,99 € / 3,99 € / 9,99 €, como no francês);
  - `docs/loja/site-de/datenschutz.html` e `nutzungsbedingungen.html`, traduzidos das páginas em polonês (`docs/loja/site-pl/`), com o parágrafo da DSGVO. **Não publicar:** quem publica no site é o controlador.
- Modificar:
  - `pubspec.yaml`: `version: 1.7.0+11`.

- [ ] **Passo 1:** escrever a ficha e as 2 páginas.
- [ ] **Passo 2:** gerar as fotos e montar. Olhar 3 delas.
- [ ] **Passo 3:** `flutter test` (tudo PASSA). Gerar o APK `C:\appcatolico\apk-teste\Rosario-Vivo-1.7.0-alemao.apk`.
- [ ] **Passo 4:** commit `chore: versão 1.7.0 e ficha da loja em alemão` e push. Não criar etiqueta `loja-*`.

**O envio à loja não faz parte deste plano.** Ele só acontece com o ok do dono, depois da aprovação da 1.6.0.
