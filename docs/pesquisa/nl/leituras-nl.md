# Referências das leituras em holandês

O app mostra só a referência (nunca o texto do lecionário nem da Willibrordvertaling). `refNl`
(`app/lib/features/liturgy/refs_nl.dart`) converte a referência da CNBB para o estilo dos lecionários
católicos de língua holandesa (Países Baixos e Flandres), com as siglas da Willibrordvertaling
(KBS, 1995), as mesmas da liturgische kalender da rkkerk.nl e do Dagelijks Evangelie:

- Livros: Gen, Ex, Lev, Num, Deut, Joz, Re, Rut, 1 Sam, ..., Ps, Spr, Pred, Hgl, Wijsh, Sir, Jes, Jer,
  Klaagl, Bar, Ez, Dan, Hos, Joël, ..., Mt, Mc, Lc, Joh, Hand, Rom, 1 Kor, ..., Heb, Jak, 1 Petr,
  1 Joh, Jud, Apk. Livros numerados com espaço ("1 Kor").
- Capítulo e versículo com "," sem espaço; grupos com "." (igual à CNBB).
- Salmos na numeração hebraica (a do lecionário holandês e da Willibrord): "Sl 71(72)" → "Ps 72".
- "ou" → "of"; " e " entre versículos → " en "; refrão "(R. 7)" → "(Refr. 7)"; "cf." → "vgl."
  (vergelijk).
- Grafias estranhas dos dados tratadas (testadas com todos os dados do app em
  `labels_nl_test.dart`): "(R 33a)", "(R:.1)", "(R . 1)", "cf" sem ponto, "Cf.", "cf.18a",
  sufixos de letra ("113B(115)" → "115"), "[69]" e o erro "l-2" (letra l no lugar de 1).
- "(gr. 1-11)" e "(hebr. 22-33)" ficam como estão: as abreviações já são holandesas.

Página das leituras do dia: Dagelijks Evangelie (Evangelizo), https://dagelijksevangelie.org/NL —
leituras do dia em holandês; respondeu HTTP 200 em 18/12/2026 e 20/12/2026. Vale para NL, SR e BE
(a mesma tradução litúrgica nos Países Baixos e em Flandres).
