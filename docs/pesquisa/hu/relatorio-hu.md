# Relatório: húngaro (hu, Hungria) no Rosário Vivo — plano 13

Ramo `plano-13-hu`, a partir de `plano-13-oito-idiomas`. Versão do app não
mudou (1.8.0+12). Detalhes em `oracoes-hu.md`, `calendario-HU.md`,
`leituras-hu.md`, `dias-especiais-hu.md` e `pedidos-ao-coordenador.md`.

## O que foi feito (itens 1 a 8 do esqueleto)
1. **Conteúdo** (`app/assets/conteudo/hu/`): terço, 47 orações, 15 novenas
   (a da Magyarok Nagyasszonya, de 29/9 a 7/10, no lugar de Aparecida), 231
   nomes do santoral e o santo de cada um dos 366 dias, mais 26 textos de santos
   do próprio húngaro (chaves `HU.<id>`). Aproveitado do ramo antigo
   `C:\appcatolico-hungaro` (orações e novenas já pesquisadas, santos de
   janeiro e começo de fevereiro), completado com o resto do ano.
2. **Calendário da Hungria** (`calendarios/HU.json`, 56 celebrações próprias):
   Epifania em 6/1; Ascensão e Corpus Christi no domingo; Santo Estêvão (20/8)
   e Magyarok Nagyasszonya (8/10) como solenidades; Visitação em 2/7 e São
   Matias em 24/2; padroeiros da Europa como festas; beatos húngaros. Leituras
   próprias (só referências) de 13 festas em `leituras_propias.hu.json`.
3. **Nomes litúrgicos** (`labels_hu.dart`): "Évközi 33. vasárnap",
   "1. adventi hét, szerda", "Nagycsütörtök" etc. Quando o próprio húngaro dá
   um título mais longo que contém o nome do santoral ("Szent István király,
   Magyarország fővédőszentje"; "Sarlós Boldogasszony (Szűz Mária látogatása
   Erzsébetnél)"), vale o título do próprio — só na Hungria.
4. **Referências das leituras** (`refs_hu.dart`): siglas da Bíblia católica
   húngara ("Jn 3,16-18", "ApCsel 2,1-11", "1Kor 7,25-35"), salmos na
   numeração da Vulgata ("Zsolt 71"), "(V. 7)", "vö.", "vagy", "és". Testado com
   **todas** as referências dos dados, inclusive as grafias estranhas (refrão
   "(R 33a)", "(R:.1)", "(R . 1)"; "cf" sem ponto e "Cf."; "(gr. …)" e
   "(hebr. …)"; letras de versículo; "l-2" por "1-2").
5. **Textos do app** (`app_hu.arb`, `app_localizations_hu.dart`), datas em
   húngaro ("december 17., csütörtök", "2026. december"), busca sem ő/ű
   (`searchLetters`), o botão das leituras abre o Igenaptár da MKPK, Dia das
   Mães no 1º domingo de maio, padroeira Magyarok Nagyasszonya (8/10). O rótulo
   do mistério ficou "1. örvendetes titok" / "A világosság 1. titka". Os créditos
   das vozes dizem que Jon e Victoria falam em inglês. Widget do Android em
   `values-hu/strings.xml`.
6. **Vozes**: só foram escolhidas e contadas (ver abaixo). Nenhum áudio foi
   gerado e nenhum crédito foi gasto.
7. **Loja**: `docs/loja/ficha-hu.md` (Play hu-HU e App Store), `textos/hu.json`,
   imagens em `saida-hu/` e `saida-iphone-hu/`, páginas
   `site-hu/adatvedelem.html` (com o parágrafo do RGPD e a NAIH) e
   `site-hu/felhasznalasi-feltetelek.html`. O site não foi publicado e a Play
   Console não foi mexida.
8. **Testes novos** (5 arquivos, 47 testes): `labels_hu_test`, `content_hu_test`,
   `clips_hu_test`, `hungarian_plural_test` e `hungarian_layout_test` (13 telas
   em 320×640 com letra 1,3×, sem nada estourando).

## Fontes principais
Igenaptár da Conferência dos Bispos da Hungria (igenaptar.katolikus.hu,
dez/2026–nov/2027, e as páginas de cada dia), GCatholic (calendário da Hungria
2026–2028), Compêndio do Catecismo em húngaro (vatican.va) e páginas de
paróquias para as orações (lista em `oracoes-hu.md`). Nenhum texto protegido foi
copiado: nem a Bíblia da Szent István Társulat, nem o lecionário, nem o
Éneklő Egyház. As leituras aparecem só pela referência.

## Orações escondidas em húngaro (14)
bendito, gracas_e_louvores, consagracao_a_nossa_senhora, o_maria_concebida,
oferecimento_do_dia, comunhao_espiritual, louvores_divinos, sao_miguel,
sao_jose, jesus_manso_e_humilde, oracao_do_anjo_de_fatima,
vinde_espirito_santo, ladainha_nossa_senhora, oracao_de_sao_francisco.
O motivo de cada uma está em `oracoes-hu.md`.

## Calendário: decisões e o que ficou sem fonte
- **Szent László (27/6, festa)** ficou sem leituras próprias: o Igenaptár só
  mostra dez/2026 a nov/2027 e em 2027 o dia é domingo; não achei outra fonte.
  O app mostra as leituras do dia (o teste registra a exceção).
- Graus: quando GCatholic e Igenaptár divergem, vale o Igenaptár.
- Os nomes de alguns beatos devem ser conferidos por um húngaro.

## Vozes (NADA foi gerado)
- **Modelo:** o `eleven_multilingual_v2` (fixo no `gerar_voz.py`) **não tem
  húngaro** (API `/v1/models`, 20/12/2026). O `hu.json` pede
  `"modelo": "eleven_flash_v2_5"` (também servem `eleven_turbo_v2_5` e
  `eleven_v3`). Antes de gerar, o `gerar_voz.py` precisa ler esse campo (pedido 1).
- Escolhidas na biblioteca pública da ElevenLabs (só consultada, de graça),
  verificadas em húngaro no flash/turbo v2.5: homem **"Erik - Deep Hungarian
  Baritone"** (`A9fIUjJSvi6o6ft9W7Eh`) e mulher **"Réka - Polished and
  Assured"** (`E8fGKK3OUNrGTdmkyRdt`). Alternativas: Balázs - Calm, Rich and
  Confident (`xQ7QVYmweeFQQ6autam7`) e Noémi - Calm and Educational
  (`3w3wekuD5gl2p2VY6XPZ`).
- Anúncio do mistério: "Az örvendetes rózsafüzér első titka: Az angyali
  üdvözlet." / "A világosság harmadik titka: …".
- Pela contagem (`gerar_voz.py --contar`): **32 trechos × 2 vozes = 8498
  caracteres**.
- Antes de gerar: o dono ouve e aprova as vozes (talvez seja preciso
  adicioná-las à biblioteca da conta).
- Enquanto isso, o app em húngaro usa as vozes do inglês (`audioPrefix: 'en'`,
  Jon e Victoria). A ficha da loja e os créditos dizem isso.

## Telas e espaço na tela
- As fotos foram tiradas pelo fluxo "Telas da loja" (execução 50648519259,
  idioma `hu`, calendário da Hungria) e montadas com os scripts comuns
  (`montar_imagens.py`, `montar_imagens_iphone.py`, `montar_destaque.py`): a
  Atkinson Hyperlegible e a Bricolage já têm ő e ű (conferido desenhando cada
  letra), então não foi preciso script próprio. Conferi 01-hoje, 04-novenas,
  o destaque e a tela de ofertas do iPhone: nada cortado, nada em inglês,
  sem quadradinhos ("emlékeztetővel", "Kezdődik", "Előfizetés").
- O teste de espaço em tela pequena passou nas 13 telas (320×640, letra 1,3×).
- Na tela de ofertas os preços aparecem em dólar (pedido 2).

## Verificação final
`flutter analyze` sem problemas; `flutter test --concurrency=1` com **803 testes, todos passando**. `flutter gen-l10n` só mudou os arquivos do húngaro. `git diff --stat plano-13-oito-idiomas...HEAD` só mostra arquivos do húngaro.

## Dúvidas para o dono
- Antes de publicar, um católico húngaro deve ler as orações escritas por nós
  (inclusive a oração à Magyarok Nagyasszonya e as fórmulas do Terço da
  Misericórdia), as novenas e os textos dos santos.
- Preços das ofertas em forintes: sugestão na ficha (390 a 3990 Ft).

## Pedidos ao coordenador
Estão em `pedidos-ao-coordenador.md`: modelo da ElevenLabs por idioma
(o v2 não fala húngaro), preços de exemplo em forintes nas fotos
(`forintTips`), novidades da 1.8.0 nos outros idiomas e a junção dos dias
especiais.
