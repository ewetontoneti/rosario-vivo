# Relatório do croata (hr) — plano 13

Ramo `plano-13-hr`, sobre o esqueleto `plano-13-oito-idiomas`. Países: Croácia
(HR) e Bósnia e Herzegovina (BA, para os católicos croatas).

## O que foi feito
- **Configuração** (`idioma_hr.dart`): pasta `hr`, datas em croata
  ("Petak, 18. prosinca", "Prosinac 2026."), páginas legais
  `uvjeti-koristenja.html` / `pravila-privatnosti.html`, leituras no hilp.hr,
  busca sem č/š/ž/đ (o ć já estava no `normalize()`), padroeira Majka Božja
  Bistrička (13/7, HR e BA), Dia das Mães no 2º domingo de maio (HR e BA).
  `audioPrefix` continua `en` (vozes ainda não geradas).
- **Textos das telas** (`app_hr.arb`): tudo traduzido, plural croata
  (one/few/other), nomes dos países em croata; convite da padroeira com
  Majka Božja Bistrička. Teste de telas pequenas (320×640, letra 1,3) passa.
- **Liturgia**: `labels_hr.dart` (Tempo litúrgico em croata, como nos
  calendários da HBK) e `refs_hr.dart` (siglas da Bíblia croata, salmos na
  numeração hebraica como o lecionário croata; ver `leituras-hr.md`). O
  conversor foi testado com TODAS as referências dos dados (leituras.json e
  todos os leituras_propias), inclusive "(R 33a)", "(R:.1)", "cf" sem ponto,
  "(gr. ...)" e "Sl 23(24),l-2".
- **Calendários** HR e BA com próprio, graus, cores, nomes em croata e em
  português; Epifania 6/1, Ascensão e Corpus Christi na quinta-feira. Detalhes e
  fontes em `calendario-hr.md`. Leituras próprias (só referências) das festas.
- **Conteúdo**: terço, 52 orações, 15 novenas (Majka Božja Bistrička no lugar
  de Aparecida, novena de 4 a 12/7), `santos.json` com as 366 chaves MMDD
  (textos nossos, adaptados do inglês, com os nomes do Hrvatski misal) e 15
  textos próprios `HR.*` / `BA.*` (Stepinac, Leopold Mandić, Ćiril i Metod,
  Marko Križevčanin, Nikola Tavelić, Bistrička, Ivan Merz, Ozana Kotorska,
  Marija Petković, Augustin Kažotić, sv. Ilija, Klement Ohridski, Drinske
  mučenice, Skolastika em 9/2).
- **Android**: widget em croata (`values-hr/strings.xml`).
- **Loja**: `docs/loja/ficha-hr.md` (Play e App Store, ofertas, novidades da
  1.8.0), `docs/loja/textos/hr.json`, páginas legais em `docs/loja/site-hr/`
  (com GDPR; não publicadas), imagens em `docs/loja/saida-hr/` e
  `saida-iphone-hr/` (fluxo "Telas da loja" com idioma hr, run 50654174021).
  Conferi 5 imagens: č ć đ š ž aparecem certos, nada cortado, nada em inglês;
  preços de exemplo em euro.

## Orações escondidas em croata
`bendito`, `comunhao_espiritual`, `consagracao_a_nossa_senhora`,
`gracas_e_louvores`, `louvores_divinos`, `oferecimento_do_dia`, `sao_jose`,
`sao_miguel`, `te_deum` (texto tradicional existe, mas não conferido numa
fonte) e `nossa_senhora_aparecida` (trocada por `majka_bozja_bistricka`).
Ver `oracoes-hr.md`. Revisão de um padre/falante nativo ainda recomendada.

## Decisões de calendário e o que ficou sem fonte
- Fonte: calendários HR e BA do gcatholic.org (2026 e 2027), que seguem a HBK
  e a BK BiH; não achamos a lista oficial publicada no hbk.hr.
- A pesquisa parcial anterior punha sv. Ilija e as Drinske mučenice também na
  Croácia: tirados da HR (só BA). Na BA, sv. Ilija é **festa**.
- Sv. Skolastika passa de 10/2 para 9/2 nos dois países (por causa do
  Stepinac), como no gcatholic.
- Leituras da festa de sv. Ilija (BA): **escolha nossa** (1Rs 19,9a.11-16;
  Sl 27; Lc 9,28b-36), sem fonte da BK BiH.
- Dia das Mães na BiH: mesma regra da Croácia, sem fonte oficial.

## Vozes (não geradas, nenhum crédito gasto)
- leo = **Fran - Calm, Narrative** `TRnNlYQWHAJwo9K75wNE` (masc., Zagreb,
  calma); elena = **Nina - Calm, Warm & Resonant** `FXlzTee7Zx2caYKIAwBF`
  (fem., clara). Alternativas: Tomislav `O9XgmQnaZveORWl6mTHm`, Zlata
  `V5O4WAcdw7w3Ccfvma8Z`.
- Modelo: **eleven_multilingual_v2** — tem croata (API `/v1/models`,
  20/12/2026) e as duas vozes são verificadas em hr nele.
- `gerar_voz.py --idioma hr --contar`: **32 trechos × 2 vozes = 7276
  caracteres**.
- Anúncio do mistério: "Prvo radosno otajstvo: ...".

## Testes
- `flutter analyze` sem nada; `flutter test --concurrency=1`: 806 testes
  passando (antes da formatação final dos testes do hr).

## Dúvidas em aberto
- Conferir com a HBK/BK BiH o próprio (em especial graus de Ivan Merz,
  Ozana, Kažotić e a festa de sv. Ilija na BiH) e as leituras de sv. Ilija.
- Te Deum croata ("Tebe Boga hvalimo") pode voltar se conferido numa fonte.
- Seção 🎧 da ficha só depois das vozes croatas.

Pedidos ao coordenador: `pedidos-ao-coordenador.md`.
