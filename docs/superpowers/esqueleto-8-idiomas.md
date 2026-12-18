# Esqueleto dos 8 idiomas novos (plano 13, versão 1.8.0)

Ramo `plano-13-oito-idiomas`, feito sobre a 1.7.0 (alemão, commit 670b2f3).

Os 8 idiomas já existem no app, **todos funcionando como o inglês**:

| Código | Idioma | Países (lista no arquivo do idioma) | Calendário |
|---|---|---|---|
| `id` | indonésio | `kIndonesianCountries = {'ID'}` | ID |
| `vi` | vietnamita | `kVietnameseCountries = {'VN'}` | VN |
| `ko` | coreano | `kKoreanCountries = {'KR'}` | KR |
| `hu` | húngaro | `kHungarianCountries = {'HU'}` | HU |
| `nl` | holandês | `kDutchCountries = {'NL', 'SR'}` | NL, SR; na Bélgica, BE com `BE.nl.names.json` |
| `hr` | croata | `kCroatianCountries = {'HR', 'BA'}` | HR, BA |
| `sk` | eslovaco | `kSlovakCountries = {'SK'}` | SK |
| `lt` | lituano | `kLithuanianCountries = {'LT'}` | LT |

Regras que já funcionam (teste `app/test/core/new_languages_skeleton_test.dart`):
- idioma do celular `id` (ou `in`, o nome antigo do Android), `vi`, `ko`, `hu`, `nl`, `hr`, `sk` ou `lt` → esse idioma;
- outra língua (não en/es/pt/fr/it/pl/de) num país da lista → o idioma do país (ex.: `ru_LT` → lt/LT, `sr_BA` → hr/BA);
- calendário: o país do celular se está na lista do idioma (nl também aceita BE); senão `ROMANO`;
- a escolha manual do calendário aceita os 10 países novos, com qualquer idioma;
- **mudou um caso antigo:** `nl_BE` era inglês/ROMANO e agora é nl/BE (o teste antigo foi ajustado).

## A ideia: cada agente mexe só nos arquivos do seu idioma

Tudo o que muda por idioma e não é texto do ARB fica num objeto `IdiomaNovo`
em `app/lib/core/idiomas/idioma_<código>.dart`. Os `switch` dos arquivos
compartilhados já têm um braço para cada idioma que **lê desse objeto** (ou
chama `labels_<código>.dart` / `refs_<código>.dart`). Então o agente **não
precisa** editar `locale_choice.dart`, `liturgy_providers.dart`,
`readings.dart`, `rules_loader.dart`, `clips.dart`, `tip_screen.dart`,
`novenas_screen.dart`, `month_screen.dart`, `special_days.dart`,
`prayers_content.dart`, `me_screen.dart`, `app.dart`, `pubspec.yaml`,
`Info.plist`, `nomes_pt.json`, nem os testes que já existem.

Se você achar que precisa mexer num desses, **pare e avise o coordenador**
(veja "Pontos que ainda podem dar conflito" no fim).

## Checklist de cada idioma

Troque `xx` pelo código (`id`, `vi`, `ko`, `hu`, `nl`, `hr`, `sk`, `lt`) e
`Xx` pelo código com inicial maiúscula (`Id`, `Vi`...). O conteúdo antigo,
já pesquisado, está no ramo congelado `C:\appcatolico-<nome>` (indonesio,
vietnamita, coreano, hungaro, holandes, croata, eslovaco, lituano): pasta
`app/assets/conteudo/xx/` e `app/lib/l10n/app_xx.arb`. Confira antes de
copiar: esses ramos são antigos e não têm as chaves novas.

### 1. Configuração — `app/lib/core/idiomas/idioma_xx.dart` (marcador `TODO(xx)`)

Hoje o arquivo só tem `code` e `countries` (o nl tem também
`calendarAlsoIn: {'BE'}`). Os outros campos de `IdiomaNovo`
(`app/lib/core/idiomas/idioma_novo.dart`) estão no padrão do inglês. Para
ligar o idioma, preencha no `const idiomaXx = IdiomaNovo(...)`:

- [ ] `contentFolder: 'xx'` — só depois que os 5 JSON do item 4 estiverem em `assets/conteudo/xx/`;
- [ ] `audioPrefix: 'xx'` — só depois que os mp3 do item 5 estiverem em `assets/audio/xx_leo/` e `xx_elena/`;
- [ ] `dateLocale: 'xx'` e os formatos `longDate`, `monthYear`, `shortDate`, `monthDay` (lista do mês), `novenaStart` (começo da novena) — ex. do alemão: `'EEEE, d. MMMM'`, `'MMMM y'`;
- [ ] `termsPage` e `privacyPage` — os nomes das páginas legais no site (as páginas em si ficam em `docs/loja/site-xx/`; **não publicar**);
- [ ] `readingsUrl` (e `readingsUrlByCountry`, se um país tiver outro site) — página oficial com as leituras do dia, conferida com resposta 200;
- [ ] `searchLetters` — letras com acento → sem acento, para a busca das orações (ex.: `{'ő': 'o', 'ű': 'u'}`); as letras que `normalize()` já trata (á, é, ä, ö, ü, ç, ñ, ą, ł, ś, ź, ż...) não precisam;
- [ ] `patroness: PatronessDay(mês, dia, countries: {...})` — dia da padroeira do idioma (o convite usa a chave `offeringInviteAparecida` do seu ARB, que deve nomear a SUA padroeira; com `countries: null` vale em qualquer calendário). Aparecida já não aparece nos 8 idiomas;
- [ ] `mothersDay: {'HU': MothersDayRule.nthSunday(5, 1)}` — Dia das Mães de cada país seu, com fonte (`.fixed(mês, dia)`, `.nthSunday(mês, n)`, `.lastSunday(mês)`). BE já está na tabela antiga e não muda.

Se mudar `countries`, mude também o `expect` correspondente em
`new_languages_skeleton_test.dart` (é a única linha desse teste que é sua).

### 2. Textos das telas — `app/lib/l10n/app_xx.arb`

- [ ] Hoje é uma cópia do `app_en.arb` (só `@@locale` muda). Traduza **todos os valores**, sem criar nem apagar chaves (o teste de chaves iguais compara com `app_pt.arb`).
- [ ] `calendarCountryName`: os nomes dos países na sua língua (ID, VN, KR, HU, NL, SR, HR, BA, SK e LT já estão no fim da lista, em inglês). Os outros 8 ARB já têm os 10 países novos traduzidos.
- [ ] `languageXx` e os outros `language..` ficam com o nome nativo (não traduzir).
- [ ] Plural: pode usar `one`, `few`, `many`, `other` (lt, sk, hr têm few/many); o gen-l10n aceita. Escreva um teste seu, como `test/l10n/polish_plural_test.dart`.
- [ ] Nome do app, créditos das vozes, convite da padroeira (`offeringInviteAparecida`).
- [ ] Rode `flutter gen-l10n`: **só** `app_localizations_xx.dart` pode mudar. Se `app_localizations.dart` mudar, você criou/apagou chave — desfaça.

### 3. Liturgia — `app/lib/features/liturgy/labels_xx.dart` e `refs_xx.dart`

- [ ] `labels_xx.dart`: `class XxLabels extends EnLabels` (marcador `TODO(xx)`). Troque por `class XxLabels implements LiturgyLabels` com os nomes do Tempo na sua língua (modelo: `labels_de.dart`), mantendo o construtor `const XxLabels([this.saintNames = const {}])` e um `cacheId` próprio. Não mexa em `santoralNamesXxProvider`, `xxLiturgyLabels` e `xxLabelsLoading` (o `liturgy_providers.dart` chama essas 3); o nl tem também `beNamesNlProvider`.
- [ ] `refs_xx.dart`: `refXx` hoje devolve `refEn` (marcador `TODO(xx)`). Escreva as siglas da Bíblia na sua língua e a numeração dos salmos (modelo: `refs_de.dart`), com a pesquisa em `docs/pesquisa/leituras-xx.md`.
- [ ] Os santos do dia em `assets/conteudo/xx/santoral_names.json` (id → nome), lido por `santoralNamesXxProvider` pela `contentPath`.

### 4. Calendário — `app/assets/conteudo/calendarios/`

Para **cada país** seu (`CC`):
- [ ] `CC.json`: hoje é o Calendário Romano Geral sem próprio (`"propio": []`). Preencha `epifania`, `ascension_domingo`, `corpus_domingo`, `al_domingo`, `quitar` e o `propio` (com `nombre` na sua língua), com fonte em `docs/pesquisa/xx/`. Apague o `_nota` se quiser.
- [ ] `nomes_pt.CC.json`: o nome em **português** de cada próprio (`"CC.id": "nome"`). O teste `labels_pt_names_test.dart` exige um nome para cada entrada do `propio`. **Não** use o `nomes_pt.json` (é compartilhado).
- [ ] As leituras próprias (só referências) das festas que não são facultativas: `app/assets/conteudo/leituras_propias.xx.json` (hoje `{}`), chave `CC.<id>`, no formato do `leituras_propias.de.json`.
- [ ] **nl:** `BE.nl.names.json`, chave `nomes`: id do próprio de `BE.json` → nome em holandês (como `CH.de.names.json`).

### 5. Conteúdo e vozes

- [ ] `app/assets/conteudo/xx/`: `terco.json`, `oracoes.json`, `novenas.json`, `santos.json` e `santoral_names.json` (hoje só tem `LEIAME.txt`; pode apagá-lo quando os JSON entrarem). Depois troque `contentFolder` (item 1).
  - orações escondidas: tirar do `oracoes.json` do idioma (o `bendito` e toda fórmula tradicional sem texto estabelecido na língua);
  - padroeira no lugar de Aparecida no `novenas.json` (id próprio, nunca `nossa_senhora_aparecida`).
- [ ] Vozes: `tool/audio/idiomas/xx.json` (vozes da ElevenLabs, frase do anúncio do mistério, ordinais e adjetivos; hoje vazio/inglês). Rode `python tool/audio/gerar_voz.py <ffmpeg> --idioma xx --contar` antes de gastar; o limite de gasto e a chave seguem as regras do plano. Os mp3 vão para `app/assets/audio/xx_leo/` e `xx_elena/` (apague o `LEIAME.txt`). Depois troque `audioPrefix` (item 1).

### 6. Android, loja e site

- [ ] Widget no Android: `app/android/app/src/main/res/values-xx/strings.xml` (hoje em inglês). **Indonésio: a pasta é `values-in`** (nome que o Android usa).
- [ ] iOS: nada a fazer (`Info.plist` já tem os 8 códigos).
- [ ] Imagens da loja: `docs/loja/textos/xx.json` (`selo`, `imagens`, `destaque`; hoje em inglês). Os scripts `montar_imagens.py`, `montar_imagens_iphone.py` e `montar_destaque.py` leem esse arquivo sozinhos (`python docs/loja/montar_imagens.py PASTA xx`).
- [ ] Fotos das telas: o workflow `telas-loja.yml` com `idioma=xx` já abre o app em xx com o 1º país da lista. Preços de exemplo: a linha `'xx' => FakeBilling.dollarTips,` em `app/integration_test/telas_test.dart` (troque só a SUA linha; se precisar de outra moeda, crie a lista em `test/helpers/fake_billing.dart` com um nome seu, ex. `forintTips`, no fim do arquivo — é ponto de conflito, avise).
- [ ] Ficha da loja `docs/loja/ficha-xx.md` e páginas `docs/loja/site-xx/`.

### 7. Testes (só arquivos novos, com o código no nome)

Modelos do alemão: `labels_de_test.dart`, `content_de_test.dart`,
`clips_de_test.dart`, `german_plural_test.dart`, `german_layout_test.dart`.
Crie os seus (`labels_xx_test.dart`, `content_xx_test.dart`,
`clips_xx_test.dart`, `xx_layout_test.dart`...), incluindo:
- os casos de idioma/calendário do seu idioma;
- nenhum nome vazio de 2024 a 2032 nos seus países;
- toda festa própria não facultativa com leituras (carregue `leituras.json` + `leituras_propias.xx.json`, como em `national_calendars_test.dart`);
- todo passo dos 3 terços com mp3 em disco;
- Dia das Mães e padroeira (`isSpecialOfferDay` / `isMothersDay`).

**Não edite** os testes que já existem (`locale_choice_test.dart`,
`national_calendars_test.dart`, `calendar_country_names_test.dart`,
`no_hardcoded_portuguese_test.dart`...). `labels_xx.dart`, `refs_xx.dart` e
`idioma_xx.dart` já estão liberados no teste de "português preso no código".

### 8. Antes de entregar

- [ ] `flutter gen-l10n`, `flutter analyze` sem nada, `flutter test --concurrency=1` passando.
- [ ] `git diff --stat main...` (ou contra este esqueleto) só com arquivos seus: `idioma_xx.dart`, `labels_xx.dart`, `refs_xx.dart`, `app_xx.arb`, `app_localizations_xx.dart`, `assets/conteudo/xx/`, `assets/audio/xx_*/`, `calendarios/CC.json`, `calendarios/nomes_pt.CC.json` (nl: `BE.nl.names.json`), `leituras_propias.xx.json`, `values-xx/` (`values-in/`), `tool/audio/idiomas/xx.json`, `docs/loja/textos/xx.json`, `docs/loja/ficha-xx.md`, `docs/loja/site-xx/`, `docs/pesquisa/xx/`, seus testes novos e a sua linha em `telas_test.dart`.
- [ ] Não mudar a versão do `pubspec.yaml` (já é 1.8.0+12; quem junta os 8 cuida disso).

## Onde cada braço está (para conferir, não para editar)

| Arquivo | Função / lugar | O que o braço do idioma faz |
|---|---|---|
| `lib/core/locale_choice.dart` | `enum AppLanguage` (id, vi, ko, hu, nl, hr, sk, lt depois de de) | — |
| | `idiomaNovo(AppLanguage)` | devolve `idiomaXx` |
| | `resolveLanguage` | idioma do celular e lista de países |
| | `resolveCalendarCountry` | `countries` + `calendarAlsoIn`, senão ROMANO |
| | `kNewLanguageCountries` | soma as 8 listas (calendário manual) |
| | `dateLocale`, `longDatePattern`, `monthYearPattern`, `shortDatePattern`, `contentPath`, `manualLanguage` | leem `idiomaXx` |
| `lib/features/liturgy/liturgy_providers.dart` | `readingsTableProvider` | carrega `leituras_propias.xx.json` |
| | `ptNamesProvider` | soma os `nomes_pt.CC.json` |
| | `liturgyLabelsProvider` | `xxLiturgyLabels(ref)` |
| | `liturgicalDayProvider` | espera `xxLabelsLoading(ref)` |
| | `readingsUrlFor` | `idiomaXx.readingsUrlFor(country)` |
| `lib/features/liturgy/readings.dart` | `readingRefFor` | `refXx(ref)` |
| `lib/features/liturgy/rules_loader.dart` | `rulesByCodeProvider` | carrega `CC.json` dos 10 países |
| `lib/features/audio/clips.dart` | `_folder` | `${idiomaXx.audioPrefix}_<voz>` |
| `lib/features/offering/tip_screen.dart` | páginas legais | `idiomaXx.termsPage` / `privacyPage` |
| `lib/features/offering/special_days.dart` | Aparecida, padroeira, `isMothersDay` | sem Aparecida; `patroness`; `mothersDay` |
| `lib/features/prayers/prayers_content.dart` | `normalize` | soma `searchLetters` |
| `lib/features/novenas/novenas_screen.dart` | `_startLabel` | `novenaStart` + `dateLocale` |
| `lib/features/liturgy/month_screen.dart` | rótulo do dia | `monthDay` |
| `lib/features/me/me_screen.dart` | idioma e país do calendário | nome nativo; os 10 países |
| `pubspec.yaml` | assets | `assets/conteudo/xx/`, `assets/audio/xx_leo/`, `xx_elena/` |
| `ios/Runner/Info.plist` | `CFBundleLocalizations` | os 8 códigos |

## Pontos que ainda podem dar conflito

1. **Chave nova de ARB.** Criar ou apagar uma chave mexe nos 16 ARB e no `app_localizations.dart`. Não faça; se for indispensável, peça ao coordenador para criar a chave em todos de uma vez.
2. **Comportamento que o `IdiomaNovo` não cobre** (ex.: coreano sem espaço na busca, vietnamita com acentos combinados que precisam de outra `normalize`, regra de calendário que `rulesFromJson` não sabe, outra moeda nas fotos). Isso exige mexer em arquivo compartilhado: avise o coordenador antes.
3. **`docs/pesquisa/dias-especiais.md`** é um arquivo só. Em vez de editá-lo, ponha a fonte do Dia das Mães e da padroeira em `docs/pesquisa/xx/dias-especiais-xx.md`; o coordenador junta depois.
4. **`test/helpers/fake_billing.dart`** (moeda nova para as fotos) e as linhas de `telas_test.dart` vizinhas da sua: mude só a sua linha.
5. **`new_languages_skeleton_test.dart`**: só a linha `expect(kXxCountries, ...)` do seu idioma, e só se mudar a lista de países.
6. **Países em comum**: BE (francês e holandês) já está resolvido. Se um idioma quiser outro país que já é de outra lista, avise (a ordem em `resolveLanguage` decide).
7. `pubspec.yaml` (versão), notas de versão e fichas de "Novidades" com todos os idiomas: quem junta os 8 faz no fim.
