# Pedidos ao coordenador (lituano, plano 13)

Mudanças em arquivos comuns que o lituano precisaria, ou avisos para a
junção. Nenhum arquivo comum foi editado (só a minha linha em
`telas_test.dart`).

1. **Vozes: o lituano NÃO funciona no modelo padrão.** A API `/v1/models`
   (20/12/2026) mostra `lt` só no **eleven_v3**, **eleven_v4** e
   **eleven_v4_turbo** — não no eleven_multilingual_v2 nem no
   eleven_flash_v2_5. `tool/audio/idiomas/lt.json` tem
   `"modelo": "eleven_v4_turbo"` (custo 0,5 por caractere, como o flash).
   A biblioteca só tem 3 vozes lituanas (`/v1/shared-voices?language=lt`), todas
   verificadas em lt no eleven_v4/eleven_v4_turbo (nenhuma no v3):
   leo = **Zilvinas – Lithuanian Male** `hc7JKc1Rb4jqyNlwvRDW` (a única
   masculina; jovem, tom de conversa), elena = **Elara – Warm & Natural**
   `bR66gpBwfB5HvADHd3Gx` (meia-idade, narrativa, calma). Alternativa
   feminina: Rima `FJ2AKho02ERpPiChMTcY`.
   - Precisa do `gerar_voz.py` que lê o campo `modelo` (ramo plano-13-vi).
     Conferir antes se os `voice_settings` que o script manda são aceitos pelo
     eleven_v4_turbo (é um modelo novo; testar 1 trecho antes do lote).
   - Contagem: **32 trechos × 2 vozes = 7892 caracteres** (≈ 3946 créditos no
     v4_turbo).
   - Depois de gerar: `audioPrefix: 'lt'` em `idioma_lt.dart`, tirar o
     `LEIAME.txt` de `assets/audio/lt_leo/` e `lt_elena/`, e trocar no
     `app_lt.arb` os nomes das vozes (`voiceMale`, `voiceFemale`,
     `creditsVoices` hoje dizem "Jon" e "Victoria", as vozes do inglês que o
     app usa agora) por "Žilvinas" e "Elara". O `clips_lt_test.dart` já segue
     o prefixo configurado.
2. **Fotos da loja em euro.** Troquei só a minha linha de
   `integration_test/telas_test.dart` para `'lt' => FakeBilling.euroTips,`
   (lista que já existia; a Lituânia usa o euro).
3. **Dias especiais.** Fontes da padroeira (Aušros Vartų Gailestingumo
   Motina, 16/11) e do Dia das Mães (1º domingo de maio) em
   `docs/pesquisa/lt/dias-especiais-lt.md` (juntar em
   `docs/pesquisa/dias-especiais.md`).
4. **Novidades da 1.8.0.** A frase em lituano está em `docs/loja/ficha-lt.md`.
5. **Busca:** `searchLetters` do lt = ą→a, č→c, ę→e, ė→e, į→i, š→s, ų→u,
   ū→u, ž→z. Conferido contra os outros 7 ramos: hr e sk mapeiam č/š/ž do
   mesmo jeito; hu, vi, id, ko, nl não usam essas letras — sem conflito na
   soma.
6. **`peter_of_alcantara_priest`** (19/10) está no `santoral.json` comum como
   facultativa para todos, mas não é do Calendário Romano Geral (é próprio
   da Espanha/Brasil). Pus em `quitar` do `LT.json` (o nl fez o mesmo). Talvez
   valha tirá-lo do geral para todos os países (arquivo comum).
7. Nenhuma chave nova no ARB, nenhuma regra nova de calendário, nenhum país
   em comum com outra lista. Polonês na Lituânia (`pl_LT`) fica pl com o
   calendário romano (LT não é país do pl) — comportamento atual, testado;
   se o dono quiser o calendário lituano para os poloneses da Lituânia, seria
   mudança em `resolveCalendarCountry` (comum).
