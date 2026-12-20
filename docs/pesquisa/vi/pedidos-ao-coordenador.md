# Pedidos ao coordenador (vietnamita, plano 13)

Mudanças em arquivos comuns que o vietnamita precisaria, mas que não fiz
(não são arquivos meus).

   **FEITO em 20/12 pelo coordenador no ramo plano-13-vi (gerar_voz.py lê "modelo"); ao juntar os ramos, manter essa versão.**
1. **Modelo da ElevenLabs por idioma (necessário antes de gerar as vozes).**
   O `eleven_multilingual_v2`, fixo em `tool/audio/gerar_voz.py`
   (`MODELO = "eleven_multilingual_v2"`), **não tem vietnamita**. As duas vozes
   escolhidas são verificadas em vietnamita no `eleven_flash_v2_5` /
   `eleven_turbo_v2_5` (e no `eleven_v3`). O `tool/audio/idiomas/vi.json` já
   tem `"modelo": "eleven_flash_v2_5"`. Mudança proposta em `gerar_voz.py`:
   ```python
   def gerar(chave: str, voz_id: str, texto: str, modelo: str = MODELO) -> bytes:
       body = json.dumps({"text": texto, "model_id": modelo,
                          "voice_settings": AJUSTES}).encode()
   ```
   e, onde `gerar(...)` é chamado para um idioma novo,
   `modelo = (idioma_novo(idioma) or {}).get("modelo", MODELO)` passado como
   último argumento. Os outros idiomas não mudam (sem o campo, fica o v2).
   O húngaro e o lituano devem precisar do mesmo.
2. **Preços de exemplo em dongues nas fotos da loja.** Em
   `app/test/helpers/fake_billing.dart`, uma lista `dongTips` (sugestão:
   25.000 ₫ / 49.000 ₫ / 99.000 ₫ / 249.000 ₫, sem casas decimais) e, em
   `integration_test/telas_test.dart`, trocar a minha linha para
   `'vi' => FakeBilling.dongTips,`. Enquanto isso, as fotos em vietnamita
   mostram preços em dólar.
3. **Busca sem acentos: nada a mudar em `normalize()`.** O `searchLetters` do
   `idioma_vi.dart` cobre as letras compostas (NFC) do vietnamita, o `đ` e
   também as marcas soltas (U+0300, U+0301, U+0302, U+0303, U+0306, U+0309,
   U+031B, U+0323 → ""), porque o `normalize` percorre o texto por unidade
   UTF-16 e cada marca solta chega sozinha. Só um aviso: como os
   `searchLetters` dos 8 idiomas são somados numa tabela só, essas marcas
   soltas passam a sumir na busca de **todos** os idiomas (efeito bom: texto
   decomposto em qualquer língua também casa sem acento). Se outro idioma
   mapear a mesma letra para outra coisa, há conflito na soma — conferir ao
   juntar.
4. **Missas do Tết (Ano-Novo lunar) — opcional, para depois.** O ordo do
   Vietnã tem 3 missas próprias (Mồng Một, Mồng Hai, Mồng Ba) em datas do
   calendário lunar. O `rulesFromJson` só sabe dia/mês fixo e distância da
   Páscoa. Proposta mínima: um campo `"datas_por_ano": {"2027": "02-06",
   ...}` numa entrada do `propio`, ou uma tabela de datas do Tết de 2026 a
   2035. Hoje ficam de fora (os dias mostram a féria do Tempo).
5. **Novidades da 1.8.0 nos outros idiomas.** A frase em vietnamita está em
   `docs/loja/ficha-vi.md`; a lista das novidades da 1.8.0 em todas as
   línguas da loja é do coordenador.
6. **Dias especiais.** Fonte da padroeira (Đức Mẹ La Vang, 15/8) e da decisão
   de não ter Dia das Mães no Vietnã em `docs/pesquisa/vi/dias-especiais-vi.md`
   (juntar em `docs/pesquisa/dias-especiais.md`).
7. **Fonte das imagens da loja sem letras vietnamitas.** A Atkinson
   Hyperlegible (`app/assets/fonts/`, usada nos subtítulos, etiquetas e selo
   de `montar_imagens.py`, `montar_imagens_iphone.py` e `montar_destaque.py`)
   não tem ễ, ụ, ả, ầ, ư, ơ... (saíam quadradinhos; a Atkinson Hyperlegible
   Next também não tem). O título (Bricolage) está bom. As imagens em
   `saida-vi/` e `saida-iphone-vi/` foram montadas com
   `docs/pesquisa/vi/montar_imagens_vi.py`, que troca só a fonte pela
   **Be Vietnam Pro** (OFL) sem mexer nos scripts. Proposta: nos 3 scripts,
   uma fonte por idioma (ex.: campo `"fonte_texto"` em
   `docs/loja/textos/<idioma>.json`) e a Be Vietnam Pro em `docs/loja/fontes/`.
   No app não há problema (o Flutter cai na fonte do sistema; as fotos do
   app saíram certas).
8. Nenhuma chave nova no ARB e nenhum país em comum com outra lista.
