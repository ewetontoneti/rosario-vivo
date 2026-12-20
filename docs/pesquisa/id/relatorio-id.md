# Relatório: indonésio (id, Indonésia) no Rosário Vivo — plano 13

Ramo `plano-13-id`, a partir de `plano-13-oito-idiomas`. Versão do app não
mudou (1.8.0+12). Detalhes em `oracoes-id.md`, `calendario-id.md`,
`leituras-id.md`, `dias-especiais-id.md` e `pedidos-ao-coordenador.md`.

## O que foi feito (itens 1 a 8 do esqueleto)
1. **Conteúdo** (`app/assets/conteudo/id/`): terço, 48 orações, 15 novenas
   (a da Assunção no lugar de Aparecida), 231 nomes do santoral e o santo de
   cada um dos 366 dias, mais 3 santos do próprio indonésio. Aproveitado do
   ramo antigo `C:\appcatolico-indonesio`, com as fórmulas do terço e as
   orações básicas alinhadas às formas correntes nas paróquias indonésias.
2. **Calendário da Indonésia** (`calendarios/ID.json`): Epifania e Corpus
   Christi no domingo, Ascensão na quinta. Datas próprias: Independência
   (17/8), os Beatos Dionísio e Redento (1/12) e São Francisco Xavier
   como festa (3/12). Leituras próprias em `leituras_propias.id.json`.
3. **Nomes litúrgicos** (`labels_id.dart`): "Hari Minggu Biasa XXXIII",
   "Rabu Pekan Adven I", "Kamis Putih" etc., com semanas em números romanos.
4. **Referências das leituras** (`refs_id.dart`): com as siglas da Alkitab,
   "Yoh 3:16", salmos com o número hebraico e "Ref." no refrão.
5. **Textos do app** (`app_id.arb` e `app_localizations_id.dart`), datas
   em indonésio, o botão das leituras abre o Iman Katolik, o Dia das Mães é
   em 22/12 e a padroeira é a Assunção (15/8). Os textos do widget do Android
   ficam em `values-in/strings.xml`.
6. **Vozes**: só foram escolhidas e contadas (ver abaixo). Nenhum áudio
   foi gerado e nenhum crédito foi gasto.
7. **Loja**: `docs/loja/ficha-id.md` (Play e App Store), `textos/id.json`,
   imagens em `saida-id/` (8 telas, destaque e ícone) e
   `saida-iphone-id/` (8 telas), páginas `site-id/ketentuan.html` e
   `site-id/privasi.html`. O site não foi publicado e a Play Console não foi
   mexida.
8. **Testes novos** (43): `labels_id_test` (12), `content_id_test` (11),
   `clips_id_test` (3), `indonesian_texts_id_test` (4) e `id_layout_test`
   (13 telas, em 320×640 com letra 1,3×, sem nada estourando).

## Fontes principais
GCatholic (calendário da Indonésia de 2025 a 2030), Iman Katolik
(kalender.php), Liputan6, paróquias de Pulogebang (Jacarta) e Minomartani
(Semarang), katolikharian.web.id e o Keppres 316/1959 (Hari Ibu).
Nenhum texto protegido foi copiado: nem a Alkitab LAI, nem o Puji Syukur, nem
o lecionário. As leituras aparecem só pela referência.

## Orações escondidas em indonésio (13)
bendito, consagracao_a_nossa_senhora, o_maria_concebida,
oferecimento_do_dia, comunhao_espiritual, gracas_e_louvores,
louvores_divinos, sao_miguel, sao_jose, jesus_manso_e_humilde, te_deum,
magnificat, oracao_do_anjo_de_fatima. O motivo de cada uma está em `oracoes-id.md`.

## Calendário: decisões e o que ficou sem fonte
- A Independência entrou como solenidade porque o GCatholic a mostra assim.
  Não achei o "Kalender Liturgi" da KWI na internet para conferir.
- Os versículos das leituras da Independência têm uma fonte só (Liputan6),
  e o salmo ficou sem refrão.
- O link das leituras (imankatolik.or.id) não é um site oficial da KWI.
  O Vatican News em indonésio não tem uma página com as leituras do dia.

## Vozes (NADA foi gerado)
- Escolhidas na biblioteca pública da ElevenLabs, que só foi consultada (de
  graça): homem "Bram" (X8n8hOy3e8VLQnHTUcc5) e mulher "Maya"
  (U3dExJoUNcmTY5H6GMuG). Alternativas: Kang Nandar (aK834gEOxQEtviMPgurT) e
  Serena (fpsPI3vlnQ0anCTPiHk5). Modelo eleven_multilingual_v2, que fala indonésio.
- Pela contagem (`gerar_voz.py --contar`) são **32 trechos × 2 vozes = 8672 caracteres**.
- Antes de gerar: o dono ouve e aprova as vozes, e talvez seja preciso
  adicioná-las à biblioteca da conta.
- Enquanto isso, o app em indonésio usa as vozes do inglês
  (`audioPrefix: 'en'`, Jon e Victoria). A ficha da loja e os créditos dizem isso.

## Telas e espaço na tela
- As fotos foram tiradas pelo fluxo "Telas da loja" (execução 50347403820).
  Conferi 01-hoje, 06-mes, o destaque e a tela de ofertas do iPhone: nada
  cortado. O teste de espaço em tela pequena passou nas 13 telas.
- Na tela de ofertas os preços aparecem em dólar (ver pedido 1).

## Verificação final
`flutter analyze` sem problemas; `flutter test --concurrency=1` com 799 testes, todos passando. `flutter gen-l10n` só mudou os arquivos do indonésio.

## Dúvidas para o dono
- Padroeira: a escolha da Assunção é nossa, porque a Indonésia não tem uma
  padroeira mariana nacional oficial. Também não é feriado nacional.
- Antes de publicar, um católico indonésio deve ler as orações e as novenas
  escritas por nós.
- Preços das ofertas em rupias: sugestão na ficha (Rp 15.000 a 149.000).

## Pedidos ao coordenador
Estão em `pedidos-ao-coordenador.md`: preços de exemplo em rupias nas fotos
(`rupiahTips`) e as novidades da 1.8.0 nos outros idiomas.
