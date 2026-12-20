# Pedidos ao coordenador (eslovaco, plano 13)

Mudanças em arquivos comuns que o eslovaco precisaria, ou avisos para a
junção. Nenhum arquivo comum foi editado (só a minha linha em
`telas_test.dart`).

1. **Vozes (antes de gerar).** `tool/audio/idiomas/sk.json` tem
   `"modelo": "eleven_flash_v2_5"` (metade do crédito do v2). A API
   `/v1/models` (20/12/2026) mostra `sk` no eleven_flash_v2_5, no
   eleven_multilingual_v2 e no eleven_v3, e as duas vozes escolhidas (Dušan
   `5wX6BPiNfXvFj6d0MzVa` e Jolana `GsFe19Xn8iGqNR2RxINi`) são verificadas em
   sk no flash v2.5 (e no v2). Para usar o flash, o `gerar_voz.py` precisa ler
   o campo `modelo` (mesmo pedido do vietnamita/húngaro). Se ficar no v2 fixo,
   o eslovaco também funciona, só custa o dobro. Contagem:
   **32 trechos × 2 vozes = 7852 caracteres** (≈ 3926 créditos no flash).
   Depois de gerar: `audioPrefix: 'sk'` em `idioma_sk.dart` e tirar o
   `LEIAME.txt` de `assets/audio/sk_leo/` e `sk_elena/`; o `clips_sk_test.dart`
   já segue o prefixo configurado. Os nomes das vozes já estão no ARB
   ("Dušan a Jolana").
2. **Fotos da loja em euro.** Troquei só a minha linha de
   `integration_test/telas_test.dart` para `'sk' => FakeBilling.euroTips,`
   (lista que já existia; a Eslováquia usa o euro).
3. **Dias especiais.** Fontes da padroeira (Sedembolestná, 15/9) e do Dia das
   Mães (2º domingo de maio) em `docs/pesquisa/sk/dias-especiais-sk.md`
   (juntar em `docs/pesquisa/dias-especiais.md`).
4. **Novidades da 1.8.0.** A frase em eslovaco está em `docs/loja/ficha-sk.md`.
5. **Busca:** `searchLetters` do sk = č→c, ď→d, ľ→l, ĺ→l, ň→n, ŕ→r, š→s,
   ť→t, ý→y, ž→z (á, ä, é, í, ó, ô, ú já estão no `normalize()`). Mesmas
   trocas do hr/lt para č/š/ž: sem conflito na soma; o hu não usa nenhuma
   dessas letras.
6. **Nome da padroeira no dia 15/9 (opcional).** O `SkLabels.saint()` usa o
   `santoral_names.json` antes do `nombre` do `SK.json`, então em 15/9 o dia
   aparece "Sedembolestnej Panny Márie" sem ", patrónky Slovenska" (o
   lc.kbs.sk escreve com). Não é erro; mudaria só se o coordenador quiser
   que o `nombre` do próprio do país vença o nome geral para ids repetidos
   (mudança em arquivo comum, para todos os idiomas).
7. **Leituras de Cristo Sumo e Eterno Sacerdote** mudam por ano no lecionário
   eslovaco (2026 ≠ 2027); o app não tem ciclo para próprios, então pus as
   duas séries como alternativas. Se um dia o `readingsKeyFor` aceitar
   `.a/.b/.c` em próprios, dá para separar.
8. Nenhuma chave nova no ARB, nenhuma regra nova de calendário, nenhum país
   em comum com outra lista. Húngaro na Eslováquia (`hu_SK`) fica hu com o
   calendário romano (SK não é país do hu) — comportamento atual, testado.
