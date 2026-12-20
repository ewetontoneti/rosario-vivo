# Relatório do holandês (nl) — plano 13, versão 1.8.0

Ramo `plano-13-nl` (worktree `C:\appcatolico-onda-nl`), feito sobre o esqueleto
`plano-13-oito-idiomas`. Países: **Países Baixos (NL)** e **Suriname (SR)**; na **Bélgica (BE)** o
app em holandês usa o calendário belga com os nomes em holandês.

## O que foi feito
- **Configuração** (`idioma_nl.dart`): pasta de conteúdo `nl`, datas em holandês ("donderdag
  17 december", minúsculas e sem ponto), páginas legais `gebruiksvoorwaarden.html` /
  `privacybeleid.html`, leituras do dia em https://dagelijksevangelie.org/NL (HTTP 200 em 18 e
  20/12/2026), padroeira Onze Lieve Vrouw ter Nood (15/8, só NL), Moederdag no 2º domingo de maio
  (NL e SR). `searchLetters` vazio: o `normalize()` já trata ë, ï, é, ü. `audioPrefix` continua
  `'en'` (vozes não geradas).
- **Textos das telas** (`app_nl.arb`): todos os valores traduzidos, tratamento "je" (informal, como
  nos apps holandeses), nomes dos países em holandês. Sem chave nova. `app_localizations_nl.dart`
  regenerado (só ele mudou).
- **Liturgia**: `labels_nl.dart` com os nomes do Tempo em holandês ("1e zondag van de Advent",
  "Maandag in week 1 door het jaar", "Aswoensdag", "Paasmaandag"...); `refs_nl.dart` com as siglas da
  Willibrordvertaling e os salmos na numeração hebraica (ver `leituras-nl.md`). O conversor foi
  testado com **todas** as referências dos dados do app (mais de 1000), inclusive as grafias
  estranhas ("(R 33a)", "(R:.1)", "cf" sem ponto, "113B(115)", "l-2").
- **Calendários**: `NL.json` (12 próprios, regras, `quitar`), `SR.json` (Peerke Donders), nomes em
  português (`nomes_pt.NL.json`, `nomes_pt.SR.json`), `BE.nl.names.json` (10 nomes em holandês do
  próprio belga) e `leituras_propias.nl.json` (10 festas/solenidades com leituras, só referências).
  Fontes e decisões em `calendarios/NL.md`, `SR.md`, `BE.md`.
- **Conteúdo** (`assets/conteudo/nl/`): terço (3 tipos), 51 orações, 15 novenas (com
  `nossa_senhora_ter_nood` no lugar de Aparecida, novena de 6 a 14/8), `santos.json` com as 366 datas
  MMDD + cartões `NL.*` e `BE.*` dos próprios (textos curtos escritos por nós, no estilo do alemão),
  `santoral_names.json` (todos os ids do santoral).
- **Android**: widget em `values-nl/strings.xml`.
- **Loja**: `docs/loja/ficha-nl.md` (Play nl-NL e App Store; nome "Rosario Vivo: Rozenkrans",
  24 letras; descrição curta 72; descrições completas ~3600; novidades da 1.8.0; 4 ofertas),
  `docs/loja/textos/nl.json`, páginas `docs/loja/site-nl/` (com o parágrafo da AVG/GDPR e as
  autoridades de NL e BE). Nada publicado, nada mexido na Play Console.
- **Imagens da loja**: ver a seção "Telas".
- **Testes novos**: `labels_nl_test.dart` (19 testes: conversor, nomes, todos os dias 2024-2032 em
  NL/SR/BE/ROMANO sem nome estrangeiro, regras de NL e SR, leituras próprias, idioma e calendário,
  Moederdag e padroeira, NL e BE carregados no app, francês na Bélgica continua francês, cartão do
  santo do dia), `content_nl_test.dart`, `clips_nl_test.dart`, `dutch_plural_test.dart`,
  `dutch_layout_test.dart`.

## Orações escondidas em holandês (10)
`consagracao_a_nossa_senhora`, `o_maria_concebida`, `oferecimento_do_dia`, `comunhao_espiritual`,
`gracas_e_louvores`, `sao_miguel`, `sao_jose`, `bendito`, `louvores_divinos`,
`jesus_manso_e_humilde`. Motivo: devoção brasileira ou fórmula sem texto holandês conferido em fonte.
A oração da padroeira é um texto nosso (o toewijdingsgebed do bispado de Haarlem é moderno e tem
direitos). Detalhes em `oracoes-nl.md`.

## Calendário: decisões e o que ficou sem fonte
- **NL** (gcatholic.org NL-nl 2026-2028): Epifania no domingo, Ascensão na quinta, Corpus no
  domingo; Willibrord (7/11) solenidade; Lidwina, Gorcum, Hogepriester, Verkondigers e os padroeiros
  da Europa como festas; Petrus Chanel e Titus Brandsma memórias.
- **SR**: sem ordo publicado. Regras da Conferência Episcopal das Antilhas pelo calendário de
  Trinidad e Tobago (Epifania e Ascensão no domingo, Corpus na quinta) — **dúvida aberta**.
  Peerke Donders (14/1) entrou como facultativa (grau não confirmado).
- **BE**: regras e próprio do francês sem mudança; só os nomes em holandês.
- Lidwina, Gorcum, Verkondigers e Willibrord usam leituras dos comuns (não há lecionário próprio
  holandês público).

## Comportamento de idioma e calendário (testado)
- `nl_NL` → nl/NL; `nl_SR` → nl/SR; `nl_BE` → nl/BE; `nl_DE`, `nl_AW`, `nl` sem país → nl/ROMANO.
- Outra língua nos Países Baixos ou no Suriname (`tr_NL`, `fy_NL`, `hi_SR`) → nl com o país.
- `en_NL` → en/ROMANO; `de_NL` → de/ROMANO (línguas que o app já tem ficam com elas).
- Bélgica: `fr_BE` → fr/BE (sem mudança); outra língua na Bélgica (`tr_BE`) → fr/BE (a lista do
  francês vem antes).

## Vozes (NÃO geradas, nenhum crédito gasto)
- `leo` = **Serge de Beer – Professional Narrator** (`UNBIyLbtFB9k7FKW8wJv`), masculina, calma,
  meia-idade, sotaque padrão.
- `elena` = **Jennifer – Pleasant Dutch** (`D6MRWCKoavI2xUJXmaCb`), feminina, meditativa,
  meia-idade.
- Alternativas: Arjen (`62klqbsYqbynbr66ypRt`) e Marianne (`tfweP7lGJyLeNV9dH1Rm`).
- **Modelo:** `eleven_multilingual_v2` tem neerlandês (API `/v1/models`, 20/12/2026) e as duas vozes
  são verificadas em `nl` nele (e no `eleven_flash_v2_5` e `eleven_v4`). Campo `"modelo"` posto em
  `tool/audio/idiomas/nl.json`.
- Contagem (`python tool/audio/gerar_voz.py ffmpeg --idioma nl --contar`):
  **32 trechos × 2 vozes = 8576 caracteres**.
- Anúncio do mistério: "Het eerste blijde geheim: ..." / "Het eerste geheim van het licht: ...".
- Enquanto isso o terço em holandês fala com as vozes do inglês (Jon e Victoria); a ficha da loja
  diz isso (frases marcadas "(VOZ)").

## Telas e espaço na tela
- Teste de espaço em tela pequena (320×640, letra 1,3×) passou nas 13 telas.
- Imagens da loja: fluxo "Telas da loja" (execução 50651133293, idioma `nl`, calendário dos Países
  Baixos) e os scripts comuns (`montar_imagens.py`, `montar_imagens_iphone.py`,
  `montar_destaque.py`) → `docs/loja/saida-nl/` e `saida-iphone-nl/` (ícone copiado de `saida-de`).
  Conferi 01-hoje, 04-novenas, o destaque e a tela de ofertas do iPhone: nada cortado, nada em
  inglês, ë e trema certos; preços em euro. Leituras em holandês na tela ("Ps 72,... (Refr. vgl. 7)").
- Observação: o app escreve "Noveens" (título da tela) e a loja "novenen"; os dois plurais são
  corretos em holandês (Van Dale). Pode-se unificar depois, se o dono quiser.

## Testes
`flutter analyze` sem nada; suíte inteira `flutter test --concurrency=1`: **805 testes passando**.

## Dúvidas abertas e pedidos
Ver `pedidos-ao-coordenador.md`. Resumo: regras do Suriname a confirmar; revisão humana das orações
"TRADUÇÃO NOSSA"; fonte dos dias especiais para juntar no arquivo comum; vozes a gerar quando o dono
aprovar (8576 caracteres).
