# Relatório do coreano (ko) — plano 13, versão 1.8.0

Ramo `plano-13-ko` (worktree `C:\appcatolico-onda-ko`), feito sobre o esqueleto
`plano-13-oito-idiomas`. País: Coreia do Sul (KR). Padroeira: a Imaculada
Conceição, "한국 교회의 수호자" (8/12).

## O que foi feito
- **Configuração** (`app/lib/core/idiomas/idioma_ko.dart`): `contentFolder: 'ko'`;
  `audioPrefix` **continua `'en'`** (vozes não geradas); datas em coreano
  ("12월 17일 목요일", "2026년 12월", "12월 17일 (목)"); páginas legais
  `iyong-yakgwan.html` e `gaein-jeongbo.html`; leituras do dia no 매일미사 da
  CBCK (`https://missa.cbck.or.kr/DailyMissa`, HTTP 200); busca: o Hangul não
  tem acento, nada a acrescentar em `searchLetters`; padroeira em 8/12 em
  qualquer calendário; Dia das Mães = 어버이날 (8/5, data fixa).
- **Textos das telas** (`app_ko.arb`): todas as chaves traduzidas, registro
  polido (합니다/-세요); só ficam em latim o nome do app "Rosario Vivo", os nomes
  nativos dos idiomas, "ElevenLabs", "romcal" e o e-mail. Nomes dos países em
  coreano; convite de 8/12 nomeando a padroeira; sem plural (o coreano não
  flexiona: só `=1`/`other`). Créditos das vozes: "Jon과 Victoria(영어)", que é
  a verdade hoje.
- **Liturgia**: `labels_ko.dart` (nomes do Tempo do 매일미사: "대림 제1주일",
  "연중 제3주간 월요일", "재의 수요일", "성탄 팔일 축제 제6일"...),
  `refs_ko.dart` (siglas da 성경 2005, partes de versículo ㄱㄴㄷ, salmos com o
  hebraico primeiro "시편 126(125)", refrão "◎", "참조", "또는", "과/와"; agora
  também trata as variantes de digitação dos dados), `santoral_names.json`
  (231 celebrações).
- **Calendário KR** (`KR.json`, `nomes_pt.KR.json`, `leituras_propias.ko.json`):
  Epifania, Ascensão e Corpus Christi no domingo; 복자 윤지충 바오로와 동료
  순교자들 (29/5, memória, vermelho); 한국 순교 성인 (20/9, **solenidade**,
  vermelho, com leituras Sb 3,1-9; Sl 126(125); Rm 8,31b-39; Lc 9,23-26);
  8/12 com o nome de padroeira. Provas em `calendario-KR.md`.
- **Conteúdo** (`assets/conteudo/ko/`): terço (texto da CBCK; mistérios
  환희/빛/고통/영광의 신비), 48 orações, 15 novenas (**Santos Mártires da Coreia**
  no lugar de Aparecida, id `martires_da_coreia`, de 11 a 19/9; a novena da
  Imaculada leva o título de padroeira), **366 santos do dia** escritos por nós
  mais 3 cartões das festas próprias (`KR.*`), nomes do santoral.
- **Android**: widget em coreano (`values-ko/strings.xml`).
- **Loja**: `docs/loja/ficha-ko.md` (Play ko-KR e App Store; nome "Rosario
  Vivo: 묵주기도", 18 caracteres; curta 35; ofertas 작은/보통/큰/넉넉한 봉헌;
  novidades 1.8.0 em coreano), `docs/loja/textos/ko.json`, páginas legais
  `docs/loja/site-ko/` (traduzidas do modelo alemão, com parágrafo sobre a lei
  coreana de proteção de dados pessoais, 개인정보 보호법; **não publicadas**).
  A ficha **não promete voz em coreano**: diz que a voz é em inglês por enquanto.
- **Testes novos**: `test/core/korean_language_test.dart`,
  `test/l10n/korean_plural_test.dart`, `test/features/liturgy/labels_ko_test.dart`,
  `test/features/rosary/content_ko_test.dart`,
  `test/features/audio/clips_ko_test.dart`,
  `test/features/shell/korean_layout_test.dart` (320×640, letra 1,3). 50 testes.

## Fontes
- Calendário, nomes do Tempo e referências: 매일미사 da CBCK
  (missa.cbck.or.kr/DailyMissa/AAAAMMDD), páginas de 2025 e 2026 conferidas;
  GCatholic (Coreia).
- Orações: site da CBCK (cbck.or.kr/Catholic/Prayers) e a 가톨릭 기도서 do
  portal Goodnews (catholic.or.kr). Tabela de cada oração em `oracoes-ko.md`.
- Santos do dia: textos nossos, com fatos do Martirológio e de referências
  gerais; os mártires coreanos (103 santos canonizados em 6/5/1984 em Seul; 124
  beatos em 16/8/2014) conferidos no 매일미사 de 20/9 e 29/5.
- Dia das Mães e padroeira: `dias-especiais-ko.md`.

## Orações escondidas em coreano (12 + Aparecida)
`lembrai_vos`, `alma_de_cristo`, `comunhao_espiritual`,
`oracao_do_anjo_de_fatima`, `gracas_e_louvores`, `santo_anjo`, `sao_miguel`,
`sao_jose`, `bendito`, `louvores_divinos`, `oracao_de_sao_francisco`,
`jesus_manso_e_humilde`. Motivo: fórmula tradicional fixa sem texto coreano
conferido e livre (só teríamos tradução nossa). A oração
`nossa_senhora_aparecida` também saiu: a versão coreana usava a coleta do Missal
(texto litúrgico com direito autoral); a padroeira tem novena e convite.
O Terço da Misericórdia usa o texto do Goodnews (uma fonte só).

## Decisões do calendário e o que ficou sem fonte
- 20/9 é solenidade na Coreia; em 2026 cai no domingo e prevalece. Muitas
  paróquias celebram no domingo mais próximo; o app segue o ordo.
- 7/5 (김대건 안드레아): o 매일미사 diz que é missa devocional, "antes
  solenidade"; **não** entra no calendário.
- 29/5: o 매일미사 mostra o Beato Yun Ji-chung ao lado de São Paulo VI; o app põe
  o beato como memória (próprio) e Paulo VI segue como facultativa do Geral.
- **De fora**: missas de 설 e 추석 (datas lunares; o `rulesFromJson` não sabe —
  pedido 4).

## Vozes (NÃO geradas, nada gasto)
- Masculina (`leo`): **Jason**, `YBRudLRm83BV5Mazcr42` (meia-idade, tom médio-
  grave, suave, sotaque de Seul). Alternativa: Cha Woo - Calm, Clear and Steady
  `xMFDeM9Ex3CdGGx9m3uS`.
- Feminina (`elena`): **Sunny - Warm, Calm and Balanced**, `4p0HBzAAGyju0nYfNntV`
  (meia-idade, "ideal para meditação e oração"). Alternativa: Sumi - Warm,
  Meditative, Soft `hfY9LTyBpmCf5bUstZlU`.
- Anúncio do mistério: "환희의 신비 첫째 단. 마리아께서 예수님을 잉태하심."
- `python tool/audio/gerar_voz.py ffmpeg --idioma ko --contar`:
  **32 trechos × 2 vozes = 3.942 caracteres**.
- **Modelo**: conferido na API da ElevenLabs (`/v1/models`): o
  `eleven_multilingual_v2` (o do script) **tem coreano**, e as duas vozes são
  verificadas em coreano nele. O `ko.json` traz `"modelo": "eleven_multilingual_v2"`.
  Quando gerar: trocar `audioPrefix` para `'ko'`, os nomes das vozes no ARB
  (`voiceMale`, `voiceFemale`, `creditsVoices`), o teste `clips_ko_test.dart`
  ('en_' → 'ko_') e o parágrafo das vozes da ficha.

## Fotos da loja
Fluxo `telas-loja.yml` (run 50646196196, sucesso) com `idioma=ko`. As fotos do
app estão em coreano, sem corte (o Flutter mostra o Hangul com a fonte do
sistema). Os scripts de montagem usam Bricolage e Atkinson Hyperlegible, sem
Hangul: montei com `docs/pesquisa/ko/montar_imagens_ko.py`, que troca todas as
fontes pela Noto Sans KR (pedido 3). Conferidas olhando: `saida-ko/03-terco.png`,
`saida-ko/destaque-1024x500.png`, `saida-iphone-ko/05-oracoes.png` — sem
quadradinhos, nada cortado, nada em inglês. Os preços da tela Ofertar aparecem
em dólar (pedido 2).

## Telas e textos longos
O teste em 320×640 com letra 1,3 passa em todas as rotas (hoje, mês, terço,
rezar, concluído, ajustes, orações, novenas, Ave-Maria, ofertar, eu, lembretes,
plano de vida). O coreano é compacto; não houve corte.

## Dúvidas abertas
1. Uso dos textos de oração da CBCK: são as fórmulas tradicionais publicadas
   para os fiéis, mas o site não traz licença explícita. Se o dono quiser
   segurança total, pedir autorização por escrito à CBCK.
2. Salve Rainha (성모 찬송), Magnificat, Te Deum, Ladainha e algumas outras têm
   uma fonte só (Goodnews, portal oficial da Igreja na Coreia).
3. Revisão por falante nativo das 20 orações devocionais traduzidas por nós, das
   novenas e dos santos do dia.
4. Siglas bíblicas raras (Abdias, Sofonias, Ageu) não vistas numa página do
   매일미사.
5. Preço das ofertas na Coreia (sugestão na ficha: ₩1,200 / ₩2,500 / ₩5,500 /
   ₩13,000).

## Pedidos ao coordenador
Ver `pedidos-ao-coordenador.md`: (1) modelo por idioma — nada a mudar para o
coreano; (2) `wonTips` nas fotos (opcional); (3) fonte com Hangul nos scripts
das imagens da loja; (4) missas de 설/추석 (opcional); (5) busca com e sem
espaço (opcional); (6) juntar os dias especiais; (7) novidades da 1.8.0 nos
outros idiomas.
