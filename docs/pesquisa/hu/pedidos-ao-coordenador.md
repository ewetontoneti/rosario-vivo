# Pedidos ao coordenador (húngaro, plano 13)

Mudanças em arquivos comuns que o húngaro precisaria, mas que não fiz
(não são arquivos meus).

1. **Modelo da ElevenLabs por idioma (necessário antes de gerar as vozes).**
   O `eleven_multilingual_v2`, fixo em `tool/audio/gerar_voz.py`, **não tem
   húngaro** (conferido na API `/v1/models` em 20/12/2026: 29 línguas, sem `hu`;
   o `eleven_flash_v2_5`, o `eleven_turbo_v2_5` e o `eleven_v3` têm). As duas
   vozes escolhidas são verificadas em húngaro no `eleven_flash_v2_5` /
   `eleven_turbo_v2_5`. O `tool/audio/idiomas/hu.json` já tem
   `"modelo": "eleven_flash_v2_5"`. É o mesmo pedido do vietnamita: `gerar()`
   receber o modelo e, para os idiomas novos,
   `modelo = (idioma_novo(idioma) or {}).get("modelo", MODELO)`.
2. **Preços de exemplo em forintes nas fotos da loja.** Em
   `app/test/helpers/fake_billing.dart`, uma lista `forintTips` (sugestão:
   390 Ft / 790 Ft / 1590 Ft / 3990 Ft, sem casas decimais) e, em
   `integration_test/telas_test.dart`, trocar a minha linha para
   `'hu' => FakeBilling.forintTips,`. Enquanto isso, as fotos em húngaro
   mostram preços em dólar.
3. **Novidades da 1.8.0 nos outros idiomas.** A frase em húngaro está em
   `docs/loja/ficha-hu.md`; a lista das novidades da 1.8.0 em todas as línguas
   da loja é do coordenador.
4. **Dias especiais.** Fonte da padroeira (Magyarok Nagyasszonya, 8/10) e do
   Dia das Mães (1º domingo de maio) em `docs/pesquisa/hu/dias-especiais-hu.md`
   (juntar em `docs/pesquisa/dias-especiais.md`).
5. **Busca:** só `ő` e `ű` em `searchLetters` (o `normalize()` já trata á, é,
   í, ó, ö, ú, ü). Nenhum conflito esperado na soma dos 8 idiomas (o → o, u → u).
6. Nenhuma chave nova no ARB, nenhuma regra nova de calendário e nenhum país
   em comum com outra lista. A fonte das imagens da loja (Atkinson
   Hyperlegible) já tem ő e ű: os scripts comuns servem sem mudança.
