# Relatório do vietnamita (vi) — plano 13, versão 1.8.0

Ramo `plano-13-vi` (worktree `C:\appcatolico-onda-vi`), feito sobre o esqueleto
`plano-13-oito-idiomas`. País: Vietnã (VN). Padroeira: Đức Mẹ La Vang.

## O que foi feito
- **Configuração** (`app/lib/core/idiomas/idioma_vi.dart`): `contentFolder: 'vi'`;
  `audioPrefix` **continua `'en'`** (vozes não geradas); datas em vietnamita
  ("Thứ Năm, 17 tháng 12", "Tháng 12 năm 2026", `d/M`); páginas legais
  `dieu-khoan.html` e `quyen-rieng-tu.html`; leituras do dia no Vatican News em
  vietnamita (`https://www.vaticannews.va/vi/loi-chua-hang-ngay.html`, HTTP 200);
  busca sem acentos (`searchLetters` com as letras vietnamitas, o `đ` e as
  marcas soltas: "kinh kinh mung" acha "Kinh Kính Mừng", também com texto
  decomposto); padroeira em 15/8 em qualquer calendário; sem Dia das Mães.
- **Textos das telas** (`app_vi.arb`): todas as chaves traduzidas (só ficam
  iguais ao inglês o nome do app "Rosario Vivo", os nomes nativos dos idiomas e
  "Brasil"); nomes dos países; convite de 15/8 nomeando Đức Mẹ La Vang; sem
  plural (o vietnamita não flexiona: só `other`). Créditos das vozes dizem
  "Jon e Victoria (tiếng Anh)", que é a verdade hoje.
- **Liturgia**: `labels_vi.dart` (nomes do Tempo: "Chúa Nhật II Mùa Vọng",
  "Thứ Hai Tuần XX Thường Niên"...), `refs_vi.dart` (siglas da Bíblia do
  lecionário vietnamita e salmos na numeração grega: Jo → Ga, Gn → St, Hb → Dt,
  "Sl 125(126)" → "Tv 125", refrão "(Đ. ...)"), `santoral_names.json`.
- **Calendário VN** (`VN.json`, `nomes_pt.VN.json`, `leituras_propias.vi.json`):
  Epifania, Ascensão e Corpus Christi no domingo; Santos Mártires do Vietnã
  (Anrê Dũng Lạc e companheiros) **solenidade em 24/11**, vermelho, com
  leituras (2 Mc 7; Sl 125(126); Rm 8,31b-39; Lc 9,23-26). Detalhes e provas
  em `calendario-VN.md`.
- **Conteúdo** (`assets/conteudo/vi/`): terço (mistérios "Năm Sự Vui / Sáng /
  Thương / Mừng"), 47 orações, 15 novenas (Đức Mẹ La Vang no lugar de
  Aparecida, id `duc_me_la_vang`), **366 santos do dia** escritos por nós
  (tamanho médio igual ao alemão), nomes do santoral.
- **Android**: widget em vietnamita (`values-vi/strings.xml`).
- **Loja**: `docs/loja/ficha-vi.md` (Play e App Store, nome "Rosario Vivo: Kinh
  Mân Côi", 26 caracteres; curta 72; completa ~3.130), `docs/loja/textos/vi.json`,
  páginas legais `docs/loja/site-vi/` (traduzidas do modelo; parágrafo "Nếu bạn
  ở Việt Nam" sobre a lei vietnamita de dados pessoais; **não publicadas**).
  A ficha e as imagens **não prometem voz em vietnamita**: dizem que a voz é
  em inglês por enquanto (frases marcadas "(VOZ)" para trocar depois).
- **Fotos da loja**: fluxo `telas-loja.yml` com `idioma=vi`; imagens em
  `docs/loja/saida-vi/` e `saida-iphone-vi/` (ver "Fotos" abaixo).
- **Testes novos**: `vietnamese_language_test.dart`, `labels_vi_test.dart`,
  `content_vi_test.dart`, `clips_vi_test.dart`, `vietnamese_layout_test.dart`
  (320×640, letra 1,3), `vietnamese_plural_test.dart`.

## Fontes
- Calendário e leituras: Vatican News em vietnamita, "Lời Chúa hằng ngày" (segue
  o lịch phụng vụ da HĐGMVN, conferido dia a dia em 2026); GCatholic, Lịch Phụng
  Vụ Việt Nam 2026/2027; aviso do Ủy ban Phụng tự da HĐGMVN (Cinzas/Tết 2026).
  O site hdgmvietnam.com não abriu para leitura automática e o ordo impresso não
  foi lido.
- Orações: livro de orações tradicional (hoatieu.vn), Wikipedia vietnamita,
  vi.wikisource e Vatican News vi. Tabela completa com o estado de cada oração
  em `oracoes-vi.md`.
- Santos do dia: textos nossos, com fatos do Martirológio e de referências
  gerais (datas de morte, canonização); no 24/11, os 117 mártires canonizados
  em 19/6/1988 (96 vietnamitas, 11 espanhóis, 10 franceses).
- Dia das Mães e padroeira: `dias-especiais-vi.md`.

## Orações escondidas em vietnamita (14)
`bendito`, `consagracao_a_nossa_senhora`, `o_maria_concebida`,
`oferecimento_do_dia`, `comunhao_espiritual`, `gracas_e_louvores`,
`louvores_divinos`, `sao_miguel`, `sao_jose`, `jesus_manso_e_humilde`,
`magnificat`, `te_deum`, `alma_de_cristo`, `oracao_do_anjo_de_fatima`.
Motivo: fórmula tradicional fixa sem texto vietnamita conferido e livre (só
teríamos tradução nossa), ou versão corrente com direito autoral (Magnificat e
Te Deum do lecionário/Giờ Kinh). O Terço da Misericórdia (`eterno_pai`,
`pela_sua_dolorosa`, `deus_santo`) fica com tradução nossa, porque o terço usa
os mesmos ids — conferir com o livreto vietnamita da Lòng Chúa Thương Xót.

## Decisões do calendário e o que ficou sem fonte
- Ascensão no domingo: o Vatican News vi (que segue o ordo) põe a Ascensão no
  domingo (17/5/2026); o GCatholic mostra a quinta com nota de transferência.
  Ficou o domingo.
- Mártires do Vietnã: muitas paróquias celebram também no domingo anterior; o
  app segue o Vatican News (24/11, solenidade). Em 2030 cai no domingo de Cristo
  Rei, que prevalece.
- Nossa Senhora do Rosário: fica a memória do Geral em 7/10 (a solenidade no 1º
  domingo de outubro do GCatholic não foi confirmada).
- **De fora**: as 3 missas do Tết (datas lunares; o `rulesFromJson` não sabe —
  pedido 4), a missa pela pátria em 2/9 (sem grau) e o Bem-aventurado André de
  Phú Yên (26/7; não aparece no calendário nacional nem no Vatican News).
- La Vang não tem festa litúrgica própria: o convite e o fim da novena ficam em
  15/8 (peregrinação nacional na Assunção).

## Vozes (NÃO geradas, nada gasto)
- Masculina (`leo`): **Huy Le – Calm, Clear and Professional**, `eZ248pfac00g3092s7h8`
  (meia-idade, sotaque do norte). Alternativa: Xuân Lượng `Vr1jwoqy1MDvyAPwDY9C`.
- Feminina (`elena`): **Ngân Nguyễn – Inspirational Narrator**, `DvG3I1kDzdBY3u4EzYh6`
  (meia-idade, calma). Alternativa: Giang `f5q6kePPoQAjCPYG6moa`.
- Anúncio do mistério igual ao da tela: "Sự Vui thứ nhất: Thiên Thần truyền tin
  cho Đức Bà chịu thai."
- `python tool/audio/gerar_voz.py ffmpeg --idioma vi --contar`:
  **32 trechos × 2 vozes = 8.388 caracteres**.
- **Modelo**: conferido na API da ElevenLabs (`/v1/models`): o
  `eleven_multilingual_v2` NÃO tem vietnamita; têm `eleven_flash_v2_5`,
  `eleven_turbo_v2_5`, `eleven_v3` e `eleven_v4`. O `vi.json` traz
  `"modelo": "eleven_flash_v2_5"`, mas o `gerar_voz.py` (compartilhado) ainda
  usa o v2 fixo — pedido 1. Quando gerar: trocar `audioPrefix` para `'vi'`,
  os nomes das vozes no ARB (`voiceMale`, `voiceFemale`, `creditsVoices`) e as
  frases "(VOZ)" da ficha.

## Fotos da loja
Fluxo `telas-loja.yml` (run 50643619167, sucesso) com `idioma=vi`. As fotos do
app estão em vietnamita, sem corte. Os scripts de montagem usam a Atkinson
Hyperlegible, que não tem as letras vietnamitas (saíam quadradinhos nos
subtítulos e etiquetas): montei com `montar_imagens_vi.py` trocando só essa
fonte pela Be Vietnam Pro (pedido 7). Conferidas: `saida-vi/03-terco.png`,
`destaque-1024x500.png`, `saida-iphone-vi/05-oracoes.png`. Os preços da tela
Ofertar aparecem em dólar (pedido 2).

## Telas e textos longos
O teste em 320×640 com letra 1,3 passa em todas as rotas (hoje, mês, terço,
rezar, concluído, ajustes, orações, novenas, Ave-Maria, ofertar, eu, lembretes,
plano de vida). O vietnamita tem palavras curtas; não houve corte.

## Dúvidas abertas
1. Conferência oficial (HĐGMVN) dos textos fixos (Lạy Cha, Kính Mừng, Tin Kính);
   o Credo e a oração de Fátima têm uma fonte só.
2. Oração e novena de Đức Mẹ La Vang são textos nossos (não há oração oficial
   publicada localizada).
3. Revisão por falante nativo das orações devocionais traduzidas por nós e dos
   santos do dia.
4. Siglas bíblicas que não aparecem no Vatican News foram tiradas da tabela da
   Bíblia CGKPV de memória do padrão; conferir com o Sách Bài Đọc.
5. Preço das ofertas no Vietnã (sugestão na ficha).

## Pedidos ao coordenador
Ver `pedidos-ao-coordenador.md`: (1) modelo da ElevenLabs por idioma em
`gerar_voz.py`; (2) `dongTips` nas fotos; (3) aviso sobre as marcas soltas
somadas no `normalize` (nada a mudar); (4) missas do Tết (opcional);
(5) novidades da 1.8.0 nos outros idiomas; (6) juntar os dias especiais;
(7) fonte com letras vietnamitas nos scripts das imagens da loja.
