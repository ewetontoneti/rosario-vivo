# Relatório — lituano (lt), plano 13

Ramo `plano-13-lt` (worktree `C:\appcatolico-onda-lt`), sobre o esqueleto
`plano-13-oito-idiomas`. País: **LT (Lituânia)**.

## O que foi feito
- **Configuração** (`idioma_lt.dart`): conteúdo em `assets/conteudo/lt/`;
  `audioPrefix` continua `en` (vozes não geradas); datas "gruodžio 17 d.,
  ketvirtadienis", "2026 m. gruodis", lista do mês "Gruodžio 1 d., an",
  começo da novena "lapkričio 7 d."; páginas legais `naudojimo-salygos.html`
  e `privatumo-politika.html`; leituras em https://lk.katalikai.lt/ (200);
  busca ą č ę ė į š ų ū ž; padroeira 16/11; Dia das Mães 1º domingo de maio.
- **Telas** (`app_lt.arb`): todas as chaves em lituano (tratamento "jūs"),
  plural one/few/other (1 diena, 2 dienos, 10 dienų, 21 diena), países em
  lituano, convite da padroeira "Aušros Vartų Gailestingumo Motina, melsk už
  mus!". Só `app_localizations_lt.dart` mudou no gen-l10n.
- **Liturgia**: `LtLabels` com as formas das páginas diárias do
  lk.katalikai.lt ("I Gavėnios sekmadienis", "Didysis Pirmadienis", "II
  Velykų sekmadienis – Atvelykis (Dievo Gailestingumo sekmadienis)",
  "Gruodžio 18 diena", "Kalėdų penktoji diena"...). `refLt` no estilo do
  lecionário ("Jn 3, 16–18", "Ps 72, 1–2. 12–13", "(P. 7)", "arba", "ir",
  "plg."), tratando as grafias estranhas dos dados; testado com todas as
  referências reais (leituras.json + próprios de todos os idiomas).
- **Calendário LT** (`LT.json`, `nomes_pt.LT.json`,
  `leituras_propias.lt.json`): ver `calendario-lt.md`. Comparado por script
  com o "Visuotinis Romos kalendorius Lietuvoje" (todas as datas/graus
  batem) e conferido nas páginas diárias de 2026/2027 (nomes do Tempo, datas
  dos próprios, Ascensão e Corpus no domingo, leituras das festas).
- **Conteúdo**: terço e orações (do ramo antigo `plano-10-lituano`, revistos;
  a oração da padroeira com id `nossa_senhora_da_porta_da_aurora`), 15
  novenas (Aušros Vartų Gailestingumo Motina no lugar de Aparecida, festa
  16/11; todas com `encerramento`), `santos.json` com as 366 chaves MMDD
  (seguindo o calendário lituano; textos nossos de 425–663 caracteres) + a
  chave `LT.jesus_christ_eternal_high_priest`, `santoral_names.json` com
  todos os ids do santoral.
- **Android**: widget em lituano (`values-lt/strings.xml`).
- **Loja**: `ficha-lt.md` (nome "Rosario Vivo: Rožinis", 21/30; descrição
  curta 59/80; Play 3319/4000; App Store 3346/4000; novidades 1.8.0; 4
  ofertas; sugestão de preço em euro), `textos/lt.json`, páginas legais em
  `site-lt/` (com o parágrafo do GDPR e a VDAI como autoridade lituana; não
  publicadas). Imagens geradas pelo workflow `telas-loja.yml` (run
  50661293355, idioma lt) e montadas em `saida-lt/` e `saida-iphone-lt/`;
  conferidas a olho 01-hoje, 04-novenas, 08-ofertar, destaque e 06-mes
  (iPhone): nada cortado, nada em inglês, letras ą ė į ų ū č š ž aparecem.
  Preços das fotos em euro (`FakeBilling.euroTips`, só a minha linha do
  `telas_test.dart`).
- **Testes novos**: `labels_lt_test.dart`, `content_lt_test.dart`,
  `clips_lt_test.dart`, `special_days_lt_test.dart`,
  `lithuanian_layout_test.dart` (320×640, texto 1,3: sem estouro em 14
  telas), `lithuanian_plural_test.dart`.

## Fontes
- Calendário e leituras: https://lk.katalikai.lt/lkalendorius/vrk_lt e as
  páginas diárias https://lk.katalikai.lt/AAAA/MM/DD (LVK / Katalikų
  interneto tarnyba).
- Dia das Mães: lei lituana das datas memoráveis (1º domingo de maio).
- Vozes: API da ElevenLabs `/v1/models` e `/v1/shared-voices?language=lt`
  (20/12/2026; só listagem, sem gasto).

## Orações escondidas
`bendito`, `consagracao_a_nossa_senhora`, `oferecimento_do_dia`,
`comunhao_espiritual`, `gracas_e_louvores`, `sao_miguel`, `sao_jose`,
`louvores_divinos` (ver `oracoes-lt.md`).

## Decisões de calendário / sem fonte
- `quitar: peter_of_alcantara_priest` (não está no calendário lituano).
- Dias de semana: o site escreve só o dia ("Pirmadienis"); o app junta a
  semana ("I eilinės savaitės pirmadienis").
- Santos do dia sem celebração no calendário lituano: o mesmo santo do
  sk/de (martirológio), com o nome lituanizado. Formas sem grafia lituana
  fixa (ex.: "Šv. Teresė Jornet", "Šv. Mikalojus iš Fliu", "Pal. Jonas
  Fjezolietis") e alguns costumes populares citados (giz K+M+B em 6/1,
  velas de Grabnyčios, pão de sta. Ágata, Jurginės) merecem a revisão de um
  falante nativo.

## Vozes (NÃO geradas, nenhum crédito gasto)
- O lituano **não** está no eleven_multilingual_v2 nem no eleven_flash_v2_5;
  está no eleven_v3, eleven_v4 e **eleven_v4_turbo** (escolhido: metade do
  crédito). `"modelo": "eleven_v4_turbo"` em `tool/audio/idiomas/lt.json`.
- leo = Zilvinas – Lithuanian Male `hc7JKc1Rb4jqyNlwvRDW`; elena = Elara –
  Warm & Natural `bR66gpBwfB5HvADHd3Gx` (as duas verificadas em lt no
  eleven_v4_turbo; só existem 3 vozes lituanas na biblioteca).
- `gerar_voz.py --idioma lt --contar`: **32 trechos × 2 vozes = 7892
  caracteres** (≈ 3946 créditos no v4_turbo).

## Layout
Sem estouro nas 14 telas a 320×640 com texto 1,3. Palavras longas
("Ketvirtadienis", "Švč. Mergelės Marijos Nekaltasis Prasidėjimas") quebram
em duas linhas sem cortar.

## Dúvidas abertas
- Revisão de um falante nativo dos textos novos (santos, novenas, orações
  não fixas, ficha).
- Fatos marcados "pasak tradicijos" em alguns santos (0423 Jurginės, 0614
  Matulionis, 0702 Šeimų Karalienė na ladainha em 1995, 0908 Šiluva 1608,
  1116 a semana de atlaidai).
- Pedidos ao coordenador: `pedidos-ao-coordenador.md`.
