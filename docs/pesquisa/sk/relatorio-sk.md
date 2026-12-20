# Relatório do eslovaco (sk) — plano 13

Ramo `plano-13-sk`, sobre o esqueleto `plano-13-oito-idiomas`. País:
Eslováquia (SK). Trabalho começado por um agente anterior (2 commits:
textos/configuração e calendário/nomes/referências, mais 4 JSON não salvos);
revisei, mantive o que estava bom e completei o resto.

## O que foi feito
- **Configuração** (`idioma_sk.dart`): pasta `sk`, datas em eslovaco
  ("štvrtok, 17. decembra", "december 2026"), páginas legais
  `podmienky-pouzivania.html` / `ochrana-sukromia.html`, leituras no
  Liturgický kalendár da KBS (`https://lc.kbs.sk/`, HTTP 200 em 20/12/2026),
  busca sem č ď ľ ĺ ň ŕ š ť ý ž (á ä é í ó ô ú já estavam no `normalize()`),
  padroeira Sedembolestná Panna Mária (15/9), Dia das Mães no 2º domingo de
  maio. `audioPrefix` continua `en` (vozes ainda não geradas).
- **Textos das telas** (`app_sk.arb`): tudo traduzido (só "Advent" e os nomes
  próprios iguais ao inglês), plural eslovaco (one/few/many/other: 1 deň,
  2–4 dni, 5 dní), países em eslovaco, convite da padroeira com a
  Sedembolestná. Teste de telas pequenas (320×640, letra 1,3) passa nas 14
  rotas; nenhum problema de layout.
- **Liturgia**: `labels_sk.dart` com as formas exatas do lc.kbs.sk (corrigi
  do trabalho anterior: advento de 17 a 24/12 sem a data, "oktáve narodenia
  Pána", "2. nedeľa po narodení Pána", "Palmová (Kvetná) nedeľa…",
  "2. veľkonočná nedeľa alebo Nedeľa Božieho milosrdenstva"). `refs_sk.dart`:
  siglas da Bíblia eslovaca, salmos com numeração hebraica, refrão "(Odp.: …)",
  "porov.", "alebo"; agora trata as grafias estranhas dos dados ("(R 33a)",
  "(R:.1)", "cf" sem ponto, "(gr.15-20)", "Sl 23(24),l-2") e o teste passa por
  TODAS as referências de todos os arquivos de leituras.
- **Calendário SK**: 22 próprios + regras gerais, todos conferidos nas 730
  páginas diárias do lc.kbs.sk de 2026/2027 (`calendario-sk.md`). Leituras
  próprias (só referências) das festas e solenidades conferidas no lc.kbs.sk.
- **Conteúdo**: terço, 56 orações, 15 novenas (Sedembolestná no lugar de
  Aparecida, novena de 6 a 14/9; acrescentei o `encerramento` que faltava no
  conteúdo antigo), `santoral_names.json` completo (faltavam 7 ids do Brasil),
  `santos.json` com as 366 chaves MMDD (textos nossos, adaptados dos textos
  alemão/croata já conferidos, sem as menções a países de língua alemã) e 9
  textos próprios `SK.*` (Vojtech, Ján Nepomucký, Kristus najvyšší kňaz,
  Návšteva 2/7, Cyril a Metod, Andrej-Svorad a Beňadik, Gorazd, Košickí
  mučeníci, Sedembolestná).
- **Android**: widget em eslovaco (`values-sk/strings.xml`).
- **Loja**: `docs/loja/ficha-sk.md` (Play e App Store, ofertas, novidades da
  1.8.0, contagens), `docs/loja/textos/sk.json`, páginas legais em
  `docs/loja/site-sk/` (com GDPR e o Úrad na ochranu osobných údajov SR; não
  publicadas), imagens em `docs/loja/saida-sk/` e `saida-iphone-sk/` (fluxo
  "Telas da loja" idioma sk, run 50657025836). Olhei 01-hoje, 02-pintura,
  04-novenas e 08-ofertar: todas as letras (ď ň ť ž ý ô ľ č š) aparecem,
  nada cortado, nada em inglês, preços em euro.

## Orações escondidas em eslovaco
`bendito`, `consagracao_a_nossa_senhora`, `oferecimento_do_dia`,
`comunhao_espiritual`, `gracas_e_louvores`; `nossa_senhora_aparecida`
trocada por `nossa_senhora_das_dores` (oração à padroeira, texto nosso). Ver
`oracoes-sk.md` (o Magnificat usa o texto corrente das Vésperas; pode ser
escondido se o dono preferir).

## Decisões de calendário e o que ficou sem fonte
- Tudo do próprio nacional tem fonte (lc.kbs.sk). 14/2 sem celebração;
  Visitação em 2/7; Cirilo e Metódio solenidade em 5/7 (vence o domingo).
- Deixados de fora por serem só diocesanos: sv. Ladislav, sv. Imrich,
  bl. Anna Kolesárová, dedicação das igrejas (26/10), graus maiores locais.
- Cristo Sumo e Eterno Sacerdote: as leituras mudam por ano; pus as séries de
  2026 e 2027 como alternativas ("alebo"); a do ano C não foi conferida.
- No dia 15/9 o nome aparece "Sedembolestnej Panny Márie" (sem ", patrónky
  Slovenska"), porque o nome geral vence o `nombre` do próprio (ver pedidos).

## Vozes (não geradas, nenhum crédito gasto)
- leo = **Dušan - Ideal storyteller** `5wX6BPiNfXvFj6d0MzVa` (masc., meia-idade,
  calma, sotaque central); elena = **Jolana** `GsFe19Xn8iGqNR2RxINi` (fem.,
  meia-idade, "gentle"). Alternativas: Andrej - Mild & Calm
  `Gbg7vqyL0sYjsoEqVw0j`, Ivana - Calm `WRDS9wgqjRDxow7GyX3w`.
- Modelo: **eleven_flash_v2_5** (metade do crédito); `sk` está no flash v2.5,
  no multilingual v2 e no v3 (API `/v1/models`, 20/12/2026) e as duas vozes
  são verificadas em sk no flash v2.5.
- `gerar_voz.py --idioma sk --contar`: **32 trechos × 2 vozes = 7852
  caracteres** (≈ 3926 créditos no flash).
- Anúncio do mistério: "Prvé tajomstvo radostného ruženca: …".

## Testes
- `flutter gen-l10n` sem mudança; `flutter analyze` sem nada; `flutter test --concurrency=1`: **806 testes passando** (20/12/2026, depois da última mudança de código).
- Testes novos: `labels_sk_test.dart`, `content_sk_test.dart`, `clips_sk_test.dart`, `special_days_sk_test.dart`, `slovak_plural_test.dart`, `slovak_layout_test.dart`.

## Dúvidas em aberto
- Revisão de um falante nativo/padre dos 375 textos de santos (nomes pouco
  usados em eslovaco: p. ex. Gacián z Tours, Ewald Čierny a Biely, Chlodoald,
  Barachisius; 1009 Newman: "svätorečený 2019 a neskôr vyhlásený za učiteľa
  Cirkvi").
- Seção 🎧 da ficha só depois das vozes eslovacas.

Pedidos ao coordenador: `pedidos-ao-coordenador.md`.
