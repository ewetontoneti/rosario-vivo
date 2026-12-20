# Calendário litúrgico da Lituânia (LT)

Fonte principal: **Liturginis kalendorius** (lk.katalikai.lt), site da
Katalikų interneto tarnyba com a Comissão de Liturgia da Conferência
Episcopal Lituana (LVK):

- "Visuotinis Romos kalendorius Lietuvoje" (calendário romano geral com as
  mudanças da Lituânia marcadas ❋): https://lk.katalikai.lt/lkalendorius/vrk_lt
  ("Kalendorius aktualus nuo 2021-01-26. Paskutinis pakeitimas 2021-02-04").
- Páginas diárias (https://lk.katalikai.lt/AAAA/MM/DD), conferidas dia a dia
  para 2026 e 2027 nas datas abaixo e nos nomes do Tempo (ver
  `labels_lt_test.dart`).

## Regras
- Epifania (Trys Karaliai): **6/1** (`"epifania": "6ene"`).
- Ascensão (Šeštinės): **domingo** (VII domingo da Páscoa) —
  `ascension_domingo: true` (página 17/5/2026).
- Corpus Christi (Devintinės): **domingo** — `corpus_domingo: true`
  (página 7/6/2026).
- `quitar`: `peter_of_alcantara_priest` (19/10): o `santoral.json` do app o
  tem como facultativa, mas o calendário lituano não (só Brebefas/Žogas e
  Kryžiaus Paulius em 19/10).

## Próprio (`LT.json`, nomes em lituano como o lk.katalikai.lt)
| Data | Celebração | Grau |
|---|---|---|
| 27/1 | Pal. Jurgis Matulaitis, vyskupas | memória |
| 29/1 | Šv. Angelė Meriči (sai de 27/1) | facultativa |
| 14/2 | Šv. Kirilas ir Metodijus, Europos globėjai | festa |
| 4/3 | Šv. Kazimieras, Lietuvos globėjas | solenidade |
| 9/3 | Šv. Bonifacas (Brunonas) Kverfurtietis, vysk., kankinys | memória |
| 10/3 | Šv. Pranciška Romietė (sai de 9/3) | facultativa |
| 23/4 | Šv. Jurgis, kankinys, antrasis Lietuvos globėjas | memória |
| 24/4 | Šv. Adalbertas (Vaitiekus), vysk., kankinys | memória |
| 26/4 | Šv. Fidelis Sigmaringietis (sai de 24/4) | facultativa |
| 29/4 | Šv. Kotryna Sienietė, Europos globėja | festa |
| 16/5 | Šv. Andriejus Bobola | facultativa |
| 14/6 | Pal. Teofilius Matulionis, vysk., kankinys | facultativa |
| qui. depois de Pentecostes | Jėzus Kristus, Aukščiausiasis ir Amžinasis Kunigas | festa |
| 2/7 | Švč. Mergelė Marija, Šeimų Karalienė | festa |
| 11/7 | Šv. Benediktas, Europos globėjas | festa |
| 23/7 | Šv. Brigita, Europos globėja | festa |
| 9/8 | Šv. Kryžiaus Teresė Benedikta, Europos globėja | festa |
| 17/8 | Šv. Hiacintas | facultativa |
| 8/9 | Švč. Mergelės Marijos Gimimas (Šilinė) | solenidade |
| 5/10 | Šv. Faustina Kovalska | memória |
| 14/11 | Šv. Margarita Škotė; Šv. Gertrūda (saem de 16/11) | facultativas |
| 16/11 | Švč. Mergelė Marija, Gailestingumo Motina (Aušros Vartai) | solenidade |
| 20/11 | Šv. Rapolas Kalinauskas | memória |

Comparação automática (script) do calendário do app com a lista do
lk.katalikai.lt: depois do `quitar` acima, todas as datas e graus batem.

Nomes em português de cada próprio: `calendarios/nomes_pt.LT.json`.
Cores: branco nas festas de Nossa Senhora e confessores; vermelho nos mártires.

## Leituras próprias (`leituras_propias.lt.json`, só referências)
Todas as solenidades e festas próprias têm leituras; conferidas nas páginas
diárias do lk.katalikai.lt (4/3, 16/11, 2/7, 8/9, 28/5, 27/1, 14/2, 29/4,
11/7, 23/7 de 2026 e 9/8/2027). As memórias usam o comum (as leituras do dia).

## Sem fonte / decisões
- Nas semanas, o lk.katalikai.lt escreve só "Pirmadienis" com a semana num
  cabeçalho à parte; o app escreve junto: "I eilinės savaitės pirmadienis",
  "I Gavėnios savaitės pirmadienis", "II Velykų savaitės antradienis".
- 17–24/12 e dias depois da Epifania: "Gruodžio 18 diena", "Sausio 4 diena",
  como o site.
