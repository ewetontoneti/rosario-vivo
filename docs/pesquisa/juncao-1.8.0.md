# Junção dos 8 idiomas na 1.8.0 (plano 13)

Ramo `plano-13-oito-idiomas` (esqueleto cfaf2ac, versão 1.8.0+12). Feito em
20/12/2026. Nada foi juntado ao `main`, nenhum APK foi gerado e nada foi mexido
na Play Console nem no site.

## 1. O que foi juntado

Um `git merge --no-ff` por idioma, nesta ordem (todos os ramos já estavam no
GitHub e as pastas de trabalho estavam limpas):

| Ordem | Ramo | Idioma | Commit da junção |
|---|---|---|---|
| 1 | `plano-13-id` | indonésio | 99fd5b0 |
| 2 | `plano-13-vi` | vietnamita | aaf111f |
| 3 | `plano-13-ko` | coreano | 2aae242 |
| 4 | `plano-13-hu` | húngaro | 3a5ae84 |
| 5 | `plano-13-nl` | holandês | 02aead9 |
| 6 | `plano-13-hr` | croata | 5af248f |
| 7 | `plano-13-sk` | eslovaco | 093c21c |
| 8 | `plano-13-lt` | lituano | 9b64826 |

## 2. Conflitos e como foram resolvidos

**Nenhum conflito.** O git juntou sozinho os dois arquivos comuns:

- `app/integration_test/telas_test.dart`: cada idioma mexeu só na sua linha
  (separadas por comentários de propósito); ficaram as 8 linhas.
- `tool/audio/gerar_voz.py`: vi, hu e nl traziam a MESMA mudança (o
  `gerar()` recebe o modelo e lê o campo `"modelo"` de
  `tool/audio/idiomas/<código>.json`); ficou essa versão, uma vez só.

Depois da junção, `flutter gen-l10n` não mudou nenhum texto e
`flutter analyze` ficou sem nada.

## 3. Pedidos ao coordenador que foram feitos

1. **Preços de exemplo nas fotos da loja** (id, vi, ko, hu): listas
   `rupiahTips` (Rp 15.000 a 149.000), `dongTips` (25.000 ₫ a 249.000 ₫),
   `wonTips` (₩1,200 a ₩13,000) e `forintTips` (390 a 3990 Ft) em
   `app/test/helpers/fake_billing.dart`, e as linhas de id/vi/ko/hu em
   `telas_test.dart` apontando para elas. **As fotos já tiradas de id, vi, ko e
   hu ainda mostram preços em dólar: é preciso rodar de novo o fluxo "Telas da
   loja" desses 4 idiomas** (e montar as imagens de novo).
2. **Dias especiais**: as fontes do Dia das Mães e das padroeiras dos 8
   idiomas foram juntadas em `docs/pesquisa/dias-especiais.md` (linhas novas
   na tabela do Dia das Mães e uma tabela das padroeiras).
3. **Novidades da 1.8.0**: `docs/loja/novidades-1.8.0.md`, com o texto para
   as 16 línguas do Play (as 8 antigas dizem "agora também em indonésio,
   vietnamita, coreano, húngaro, holandês, croata, eslovaco e lituano"; as 8
   novas usam a frase de cada `ficha-<código>.md`). Todas abaixo de 500
   caracteres (contadas por script).
4. **Busca sem acentos com as letras dos 8 idiomas somadas**: conferido, sem
   conflito. Teste novo `test/features/prayers/search_16_idiomas_test.dart`:
   (a) cada letra de cada `searchLetters` vira o que o seu idioma pediu depois
   da soma; (b) uma busca sem acentos acha uma oração em cada uma das 16
   línguas (ex.: "kinh kinh mung", "udvozlegy, maria", "cin vjere",
   "otce nas", "teve musu", "성모송").
5. **São Pedro de Alcântara (19/10)**: tirado dos países onde não é celebrado (fica no Brasil e na Espanha); ver a seção 4.
6. **Newman (9/10)**: canonizado em 2019 e declarado doutor da Igreja em
   1º/11/2025 por Leão XIV. O texto do santo do dia (chave `1009`) dava a
   entender que ele virou doutor em 2019 (ou não dizia quando) em pt-BR,
   pt-PT, de, fr, hu, id, ko, sk, pl e lt; todos agora dizem 2025 e o Papa
   Leão XIV. en, es, nl, hr e vi já estavam certos. Em italiano o dia 9/10
   fala de São João Leonardi (sem Newman).

## 4. São Pedro de Alcântara (19/10)

O lituano e o holandês avisaram que ele estava no `santoral.json` comum como
memória facultativa para todos os países, mas não é do Calendário Romano
Geral (saiu em 1969). Conferido no gcatholic.org (calendários de 2026):

- **Calendário Romano Geral**: não tem (19/10 só Brébeuf/Jogues e Paulo da
  Cruz).
- **Brasil**: tem, memória facultativa (ele é copadroeiro do Brasil).
- **Espanha**: tem, memória facultativa.
- Os outros 52 países com calendário no gcatholic (AO AR AT AU BA BE BO CA CD
  CH CL CO CR CV DE EC FR GB GT HR HT HU ID IE IN IT KE KR LI LT LU MX NG NL NZ
  PA PE PH PL PR PT RW SK SM ST TL UG US VA VE VN ZA): não têm.
- 23 países do app não têm calendário nacional no gcatholic (BF BI BJ CG CI CM
  DO GA GH GQ GW HN MG MW MZ NI PY SN SR SV TG TZ UY ZM): ficam com o Geral,
  isto é, sem ele.

Mudança: o id `peter_of_alcantara_priest` entrou em `brazilOnlyIds`
(`app/lib/features/liturgy/calendar_rules.dart`, como Aparecida, Anchieta etc.)
e voltou no próprio da Espanha (`calendarios/ES.json`, facultativa). O
calendário do Brasil não muda (o teste com o retrato de 2024 a 2032 continua
igual). Nos outros países ele só some. O `quitar` que o LT e o NL já tinham
ficou (não atrapalha). Para a Espanha: nome em português em `calendarios/nomes_pt.json` e cartão do santo em espanhol (`es/santos.json`, chave `ES.peter_of_alcantara_priest`). Teste novo:
`app/test/features/liturgy/pedro_de_alcantara_test.dart`.

## 5. Pedidos deixados para depois (opcionais)

- **Missas de datas lunares**: Tết no Vietnã (3 missas) e 설/추석 na Coreia.
  Precisa de um campo novo no calendário (ex.: `"datas_por_ano"`). Hoje esses
  dias mostram a féria.
- **Busca em coreano sem ligar para os espaços** ("성모 송" achar "성모송").
- **Nome da padroeira com o sufixo do país** (ex.: eslovaco em 15/9 sem
  ", patrónky Slovenska"): mudaria a ordem dos nomes para todos os idiomas.
- **Fonte das imagens da loja por idioma** (vi e ko precisaram de scripts
  próprios com Be Vietnam Pro e Noto Sans KR): campo `fonte_texto` /
  `fonte_titulo` em `docs/loja/textos/<código>.json`.
- **Leituras com ciclo nos próprios** (eslovaco: Cristo Sumo Sacerdote muda
  por ano; hoje as duas séries aparecem como alternativas).
- **Poloneses na Lituânia** (`pl_LT`) com o calendário lituano: hoje ficam com
  o romano.

## 6. Pontos abertos por idioma

| Idioma | Orações escondidas | Precisa de revisão de um falante nativo | Calendário sem confirmação |
|---|---|---|---|
| id | 13 | orações e novenas escritas por nós | a Independência (17/8) como solenidade (só GCatholic); salmo dela sem refrão; o site das leituras (imankatolik.or.id) não é oficial da KWI; a padroeira (Assunção) é escolha nossa |
| vi | 14 | orações devocionais, santos do dia, oração e novena de La Vang (textos nossos); Credo e oração de Fátima com uma fonte só; siglas bíblicas raras | Ascensão no domingo; Nossa Senhora do Rosário como memória; ficaram de fora as missas do Tết, a missa pela pátria (2/9) e o Bem-aventurado André de Phú Yên |
| ko | 12 (+ a oração de Aparecida) | 20 orações devocionais, novenas e santos do dia; uso dos textos da CBCK sem licença explícita (pedir autorização se o dono quiser segurança total) | 7/5 (Santo André Kim) não entra; missas de 설/추석 de fora |
| hu | 14 | orações escritas por nós (inclusive à Magyarok Nagyasszonya e o Terço da Misericórdia), novenas, santos; nomes de alguns beatos | Szent László (27/6) sem leituras próprias |
| nl | 10 | orações marcadas "TRADUÇÃO NOSSA" em `oracoes-nl.md` | Suriname (regras tiradas de Trinidad e Tobago; Peerke Donders como facultativa sem grau confirmado) |
| hr | 9 (+ Aparecida trocada pela Bistrička) | orações (Te Deum pode voltar se conferido) | graus de Ivan Merz, Ozana, Kažotić; festa de sv. Ilija na Bósnia e as leituras dela (escolha nossa); Dia das Mães na Bósnia sem fonte oficial |
| sk | 5 (+ Aparecida trocada) | os 375 textos de santos (nomes pouco usados) | leituras de Cristo Sumo Sacerdote no ano C |
| lt | 8 | santos, novenas, orações não fixas, ficha; fatos "pasak tradicijos" em alguns santos | nada pendente (tudo conferido no calendário lituano) |

Vozes: id, vi, ko, hu e nl já têm os áudios no app. **hr, sk e lt ainda falam
com as vozes do inglês** (`audioPrefix: 'en'`); as vozes já estão escolhidas e
contadas (hr 7276, sk 7852, lt 7892 caracteres; lt só funciona no modelo
`eleven_v4_turbo`). Depois de gerar: trocar o `audioPrefix`, tirar os
`LEIAME.txt` das pastas de áudio, e no lituano trocar os nomes das vozes no
`app_lt.arb`.

## 7. O que falta antes de publicar a 1.8.0

1. Rodar de novo o fluxo "Telas da loja" de **id, vi, ko e hu** (preços na
   moeda local) e montar as imagens de novo (vi e ko com os scripts próprios
   de `docs/pesquisa/vi/` e `docs/pesquisa/ko/`).
2. Publicar no site as páginas legais de cada idioma
   (`docs/loja/site-<código>/`).
3. Na Play Console: as 8 fichas novas (`docs/loja/ficha-<código>.md`), as
   imagens, as novidades (`docs/loja/novidades-1.8.0.md`), os nomes das 4
   ofertas em cada língua, os países e os preços locais.
4. Vozes de **hr, sk e lt** em janeiro (quando houver crédito); até lá as
   fichas desses 3 não publicam a parte "🎧" das vozes.
5. Revisões de falantes nativos (seção 6), se o dono quiser antes de lançar.
6. Depois de tudo: juntar `plano-13-oito-idiomas` ao `main` e gerar o pacote
   para a loja.

## 8. Verificação final

`flutter gen-l10n` sem mudança, `flutter analyze` sem nada e
`flutter test --concurrency=1` com **1163 testes, todos passando** (20/12/2026).
