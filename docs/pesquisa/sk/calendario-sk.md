# Calendário litúrgico da Eslováquia (SK) — fontes e decisões

Fonte principal: o **Liturgický kalendár** oficial da Konferencia biskupov
Slovenska, página diária `https://lc.kbs.sk/?den=AAAAMMDD`. Baixamos as 730
páginas de 2026 e 2027 (20/12/2026) e conferimos dia, nome, grau ("lcTYP") e
cor ("Liturgická farba") de cada celebração própria. Exemplos:
https://lc.kbs.sk/?den=20260705, https://lc.kbs.sk/?den=20260214,
https://lc.kbs.sk/?den=20270809, https://lc.kbs.sk/?den=20261026.

## Regras gerais (`SK.json`)
- Zjavenie Pána (Epifania): **6/1**, dia santo de guarda (`epifania: 6ene`).
- Nanebovstúpenie Pána (Ascensão): **quinta-feira** (14/5/2026).
- Najsvätejšieho Kristovho Tela a Krvi: **quinta-feira** (4/6/2026, 27/5/2027).
- Dias santos de guarda ("PRIKÁZANÁ SLÁVNOSŤ"): 1/1, 6/1, Páscoa, Ascensão,
  Corpus Christi, 29/6, 15/8, 1/11, 8/12, 25/12.

## Próprio nacional (todos conferidos no lc.kbs.sk 2026/2027)
| Data | Nome (eslovaco) | Grau | Cor |
|---|---|---|---|
| 23/4 | Svätého Vojtecha, biskupa a mučeníka | memória | vermelho |
| 24/4 | Svätého Juraja, mučeníka (sai de 23/4) | facultativa | vermelho |
| 29/4 | Svätej Kataríny Sienskej, ... patrónky Európy | festa | branco |
| 4/5 | Svätého Floriána, mučeníka | facultativa | vermelho |
| 11/5 | Blahoslavenej Sáry Salkaháziovej, panny a mučenice | facultativa | vermelho |
| 16/5 | Svätého Jána Nepomuckého, kňaza a mučeníka | memória | vermelho |
| 5ª-feira depois de Pentecostes | Nášho Pána Ježiša Krista, najvyššieho a večného kňaza | festa | branco |
| 2/7 | Návšteva preblahoslavenej Panny Márie (sai de 31/5) | festa | branco |
| 5/7 | Svätých Cyrila ... a Metoda ..., patrónov Európy (sai de 14/2) | **solenidade** (vence o domingo, como em 2026) | branco |
| 7/7 | Svätého Antona Máriu Zaccariu, kňaza (sai de 5/7) | facultativa | branco |
| 11/7 | Svätého Benedikta, opáta, patróna Európy | festa | branco |
| 17/7 | Svätých Andreja-Svorada a Beňadika, pustovníkov | memória | branco |
| 23/7 | Svätej Brigity, rehoľníčky, patrónky Európy | festa | branco |
| 27/7 | Svätých Gorazda a spoločníkov | memória | branco |
| 30/7 | Blahoslavenej Zdenky Cecílie Schelingovej, panny a mučenice | facultativa | vermelho |
| 9/8 | Svätej Terézie Benedikty od Kríža, ... patrónky Európy | festa | vermelho |
| 18/8 | Svätej Heleny | facultativa | branco |
| 7/9 | Svätých Marka Križina, Melichara Grodzieckeho a Štefana Pongrácza, kňazov a mučeníkov | memória | vermelho |
| 15/9 | Sedembolestnej Panny Márie, patrónky Slovenska | **solenidade** | branco (assim no lc.kbs.sk) |
| 16/10 | Svätého Gála, kňaza | facultativa | branco |
| 25/10 | Svätého Maura, biskupa | facultativa | branco |
| 4/12 | Svätej Barbory, panny a mučenice | facultativa | vermelho |

- 14/2: na Eslováquia **não há celebração** (dia de semana; só missa votiva
  opcional de Cirilo e Metódio). O próprio usa o mesmo id do Geral, então a
  memória de 14/2 sai do dia.
- 31/5: dia de semana em 2027 (a Visitação está em 2/7).

## Deixados de fora (só diocesanos ou só em igrejas consagradas)
- 26/10 Výročie posviacky chrámov (só nas igrejas consagradas com data
  desconhecida).
- Sv. Ladislav (27/6) e sv. Imrich (5/11): só nas dioceses de Trnava, Nitra,
  Banská Bystrica e Rožňava. Bl. Anna Kolesárová (20/11): só em Košice.
- Graus maiores diocesanos (Ján Nepomucký em Rožňava, Andrej-Svorad em Nitra,
  sv. Martin em Bratislava e Spiš etc.).
- Não aparecem no calendário latino da KBS em 2026/2027: sv. Margita Uhorská,
  bl. Metod Dominik Trčka, bl. Ján Havlík, sv. Ján Sarkander, sv. Klement
  Hofbauer; bl. Pavol Peter Gojdič é greco-católico.

## Nomes do Tempo (`labels_sk.dart`)
Formas copiadas do lc.kbs.sk: "Pondelok 1. týždňa v Cezročnom období",
"Utorok po 1. adventnej nedeli" (também de 17 a 24/12, sem a data),
"Štvrtok po Popolcovej strede", "Pondelok Svätého týždňa", "Pondelok vo
Veľkonočnej oktáve", "Piaty deň v oktáve narodenia Pána", "2. nedeľa po
narodení Pána", "Palmová (Kvetná) nedeľa – Nedeľa utrpenia Pána",
"2. veľkonočná nedeľa alebo Nedeľa Božieho milosrdenstva", "Nášho Pána Ježiša
Krista, Kráľa neba i zeme".

## Leituras próprias (`leituras_propias.sk.json`, só referências)
Festas e solenidades do próprio, conferidas no lc.kbs.sk: Katarína (1 Jn 1,
5 – 2, 2; Ž 103; Mt 11, 25-30), Cyril a Metod (Sir 44; Ž 117; Ef 4, 1-7.
11-13; Mt 28, 16-20), Sedembolestná (Sk 1, 12-14; Lk 1, 46-55; 1 Pt 4, 13-16;
Jn 19, 25-27 alebo Lk 2, 33-35), Benedikt, Brigita, Terézia Benedikta.
**Kristus, najvyšší a večný kňaz:** o lecionário muda por ano (2026: Gn 22,
9-18 alebo Hebr 10, 4-10; Ž 40; Mt 26, 36-42 — 2027: Jer 31, 31-34 alebo Hebr
10, 11-18; Ž 110; Mk 14, 22-25). O app só tem uma entrada para próprios (sem
ciclo), então as duas séries entram como alternativas ("alebo"); a série do
ano C não foi conferida. A Visitação (2/7) usa as leituras do Geral (31/5).
