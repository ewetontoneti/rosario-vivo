# Pedidos ao coordenador (coreano, plano 13)

Mudanças em arquivos comuns que o coreano pede ou que valem conferir ao juntar.
Nenhuma foi feita por mim.

1. **Modelo da ElevenLabs por idioma: para o coreano, nada a mudar.** O
   `eleven_multilingual_v2` (fixo em `tool/audio/gerar_voz.py`) tem coreano
   (conferido na API `/v1/models` em 20/12/2026), e as duas vozes escolhidas
   são verificadas em coreano nesse modelo. O `tool/audio/idiomas/ko.json` traz
   `"modelo": "eleven_multilingual_v2"` só para ficar explícito, no mesmo
   formato do vietnamita (pedido 1 do vi: `gerar_voz.py` ler esse campo).
2. **Preços de exemplo em wons nas fotos da loja (opcional).** Em
   `app/test/helpers/fake_billing.dart`, uma lista `wonTips` (sugestão:
   ₩1,200 / ₩2,500 / ₩5,500 / ₩13,000, sem casas decimais) e, em
   `integration_test/telas_test.dart`, trocar a minha linha para
   `'ko' => FakeBilling.wonTips,`. Hoje as fotos em coreano mostram dólar.
3. **Fonte das imagens da loja sem Hangul.** A Bricolage Grotesque (título) e a
   Atkinson Hyperlegible (subtítulos, etiquetas, selo) não têm letras coreanas:
   tudo sairia em quadradinhos. As imagens em `docs/loja/saida-ko/` e
   `saida-iphone-ko/` foram montadas com `docs/pesquisa/ko/montar_imagens_ko.py`,
   que troca **todas** as fontes pela **Noto Sans KR** (OFL, fonte variável:
   peso 800 no título, 700 no negrito, 400 no resto). Mesma proposta do
   vietnamita: um campo `"fonte_titulo"`/`"fonte_texto"` em
   `docs/loja/textos/<idioma>.json` e as fontes em `docs/loja/fontes/`. No app
   não há problema (o Flutter usa a fonte do sistema para o Hangul).
4. **Missas de 설 (Ano-Novo lunar) e 추석 (Chuseok) — opcional, para depois.**
   O Missal coreano tem missas próprias nesses dias do calendário lunar (como o
   Tết do vietnamita, pedido 4 do vi). Uma solução única para os dois idiomas:
   um campo `"datas_por_ano": {"2027": "MM-DD", ...}` numa entrada do `propio`.
   Hoje ficam de fora (os dias mostram a féria).
5. **Busca em coreano com e sem espaço (opcional).** O Hangul não tem acento e a
   busca já funciona ("성모송", "주님의 기도"). Mas quem digita "성모 송" ou
   "주님의기도" não acha, porque o espaçamento coreano varia. Proposta: no
   `normalize()` de `prayers_content.dart`, quando a busca é feita com o app em
   ko, comparar também o texto e a busca sem espaços
   (`s.replaceAll(' ', '')`). Precisaria de um campo novo no `IdiomaNovo`
   (ex.: `bool searchIgnoresSpaces`). Não é indispensável.
6. **Dias especiais.** Fonte da padroeira (Imaculada Conceição, 8/12, "한국
   교회의 수호자") e do Dia das Mães (어버이날, 8/5) em
   `docs/pesquisa/ko/dias-especiais-ko.md` (juntar em
   `docs/pesquisa/dias-especiais.md`). Atenção: em 8/12 o convite da padroeira
   (coreano) toma o lugar do convite geral da Imaculada — é o esperado.
7. **Novidades da 1.8.0 nos outros idiomas.** A frase em coreano está em
   `docs/loja/ficha-ko.md`.
8. Nenhuma chave nova no ARB e nenhum país em comum com outra lista
   (`kKoreanCountries = {'KR'}`; `ko_KP` fica com o calendário romano).
