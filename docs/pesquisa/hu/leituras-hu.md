# Leituras em húngaro: referências e link (plano 13)

## O que o app mostra
Só a **referência** de cada leitura (livro, capítulo e versículos), convertida
do padrão da CNBB por `refHu` (`app/lib/features/liturgy/refs_hu.dart`). Nenhum
texto do lecionário húngaro nem da Bíblia da Szent István Társulat foi copiado.

## Estilo (Igenaptár da MKPK)
- Siglas da Bíblia católica húngara (Szent István Társulat), como o Igenaptár:
  `Ter, Kiv, Lev, Szám, MTörv, Józs, Bír, Rut, 1Sám, 2Sám, 1Kir, 2Kir, 1Krón,
  2Krón, Ezd, Neh, Tób, Jud, Eszt, 1Mak, 2Mak, Jób, Zsolt, Péld, Préd, Én,
  Bölcs, Sir, Iz, Jer, Siral, Bár, Ez, Dán, Oz, Jo, Ám, Abd, Jón, Mik, Náh, Hab,
  Szof, Ag, Zak, Mal, Mt, Mk, Lk, Jn, ApCsel, Róm, 1Kor, 2Kor, Gal, Ef, Fil, Kol,
  1Tessz, 2Tessz, 1Tim, 2Tim, Tit, Filem, Zsid, Jak, 1Pét, 2Pét, 1Jn, 2Jn, 3Jn,
  Júd, Jel`.
- Livros numerados sem espaço ("1Kor"), capítulo e versículo com vírgula sem
  espaço ("Jn 3,16-18"), grupos com ponto.
- **Salmos na numeração da Vulgata** (a do lecionário húngaro): o Igenaptár de
  1/12/2026 traz "Zsolt 71" para o salmo 72 hebraico; a CNBB escreve
  "Sl 71(72)" e o app mostra "Zsolt 71".
- "ou" → "vagy"; "e" entre grupos de versículos → "és"; refrão "(R. 7)" →
  "(V. 7)" (válasz); "cf." → "vö." (vesd össze).
- Grafias estranhas dos dados também são tratadas (teste com **todas** as
  referências de `leituras.json` e dos próprios de vários países): refrão sem
  ponto ou com dois-pontos ("(R 33a)", "(R:.1)", "(R . 1)"), "cf" sem ponto ou
  com maiúscula ("cf 1a", "Cf. 11", "cf.18a"), numeração grega/hebraica
  ("(gr. 1-11)" → "(gör. 1-11)", "(hebr. 22-33)" → "(héb. 22-33)"), letras de
  versículo ("113A", "8abcd") e um erro de digitação ("Sl 23(24),l-2" → "1-2").
- Os nomes que trocam de lugar (Jo = João → "Jn"; Jn = Jonas → "Jón";
  Jl = Joel → "Jo"; Jt = Judite → "Jud"; Jd = Judas → "Júd") são convertidos
  numa passada só.

## Link "ler as leituras de hoje"
`https://igenaptar.katolikus.hu/nap/index.php` — o Igenaptár da Conferência
dos Bispos da Hungria, página das leituras do dia. Conferido em 20/12/2026:
resposta HTTP 200. É o site oficial da MKPK (katolikus.hu).
