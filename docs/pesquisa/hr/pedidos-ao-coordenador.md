# Pedidos ao coordenador (croata, plano 13)

Mudanças em arquivos comuns que o croata precisaria, ou avisos para a junção.
Nenhum arquivo comum foi editado (só a minha linha em `telas_test.dart`).

1. **Vozes (antes de gerar).** `tool/audio/idiomas/hr.json` tem
   `"modelo": "eleven_multilingual_v2"`: esse modelo TEM croata (API
   `/v1/models`, 20/12/2026) e as duas vozes escolhidas (Fran e Nina) são
   verificadas em hr nele. É o mesmo modelo fixo do `gerar_voz.py`, então o
   croata não depende do pedido do vietnamita/húngaro (ler o campo `modelo`),
   mas fica coerente com ele. Contagem: 32 trechos × 2 vozes = 7276
   caracteres. Depois de gerar: `audioPrefix: 'hr'` em `idioma_hr.dart` e
   tirar o `LEIAME.txt` de `assets/audio/hr_leo/` e `hr_elena/`; o
   `clips_hr_test.dart` já segue o prefixo configurado.
2. **Fotos da loja em euro.** Troquei só a minha linha de
   `integration_test/telas_test.dart` para `'hr' => FakeBilling.euroTips,`
   (a lista já existia; a Croácia usa o euro desde 2023).
3. **Dias especiais.** Fontes da padroeira (Majka Božja Bistrička, 13/7) e do
   Dia das Mães (2º domingo de maio, HR e BA) em
   `docs/pesquisa/hr/dias-especiais-hr.md` (juntar em
   `docs/pesquisa/dias-especiais.md`).
4. **Novidades da 1.8.0.** A frase em croata está em `docs/loja/ficha-hr.md`;
   a lista com todos os idiomas é do coordenador.
5. **Busca:** `searchLetters` = č→c, š→s, ž→z, đ→d (o `ć` já está no
   `normalize()`). O eslovaco e o lituano devem usar as mesmas trocas para
   č/š/ž: sem conflito na soma.
6. **Ficha da loja:** a seção 🎧 da descrição só deve ser publicada depois
   que as vozes croatas forem geradas (nota na ficha).
7. Nenhuma chave nova no ARB, nenhuma regra nova de calendário (a mudança de
   sv. Skolastika para 9/2 usa `quitar` + `propio`), nenhum país em comum com
   outra lista.
