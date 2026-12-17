# Leituras e nomes da liturgia em francês (Tarefa 2)

Só fatos: referências bíblicas e nomes de celebrações. Nenhum texto de lecionário foi copiado.

## Link das leituras

Padrão: AELF (Association Épiscopale Liturgique pour les pays Francophones), https://www.aelf.org/ (200 em 17/12/2026). A página inicial mostra a missa do dia e tem seletor de calendário (romain, Afrique du Nord, Belgique, Canada, France, Luxembourg, Suisse, Monaco).
Padrão de URL por data, todos com 200 em 17/12/2026: `https://www.aelf.org/2026-12-18/romain/messe`, `.../belgique/messe`, `.../canada/messe`, `.../suisse/messe`, `.../afrique/messe`. `/aujourdhui` dá 404, então o app usa a página inicial (sem data), que é estável.
Canadá: o site da CECC (https://www.cccb.ca/fr/) devolveu 403 e `eveques.ca` não respondeu; não há página diária estável e legível. A AELF tem zona «canada», então todos os países, Canadá inclusive, usam `https://www.aelf.org/`.
Alternativa que também dá 200: Vatican News, https://www.vaticannews.va/fr/evangile-du-jour.html (não usada).

## Numeração dos salmos

Decisão: manter a numeração da AELF, que é a da Vulgata/Septuaginta com a hebraica entre parênteses, a mesma lógica da CNBB. `Sl 71(72),1-2` vira `Ps 71 (72), 1-2`; `Sl 113A(114)` vira `Ps 113A (114)`; sem parênteses, o número é o mesmo nas duas (`Ps 149`).
Fontes conferidas (as duas concordam):

1. AELF, leituras de 17/12/2026: «Ps 71 (72), 1-2, 3-4, 7-8, 17»; de 14/2/2027: «Ps 24 (25), 4-5ab, 6-7bc, 8-9»; de 6/6/2027: «Ps 129 (130), 1-2, 3-4, 5-6ab, 7bc-8». O índice da Bíblia da AELF (https://www.aelf.org/bible) lista `Ps/113A` e `Ps/113B`.
2. Wikipédia francesa, «Psaume 23 (22)»: «Le psaume 23 (22 dans la numérotation grecque)», a mesma convenção.

## Abreviações dos livros

Português (CNBB) para a AELF: tabela em `app/lib/features/liturgy/refs_fr.dart` (`_books`). Conferida contra o índice da Bíblia da AELF (https://www.aelf.org/bible) e contra as leituras de 120 datas de 2027.
AELF: Gn, Ex, Lv, Nb, Dt, Jos, Jg, Rt, 1 S, 2 S, 1 R, 2 R, 1 Ch, 2 Ch, Esd, Ne, Tb, Jdt, Est, 1 M, 2 M, Jb, Ps, Pr, Qo, Ct, Sg, Si, Is, Jr, Lm, Ba, Ez, Dn, Os, Jl, Am, Ab, Jon, Mi, Na, Ha, So, Ag, Za, Ml, Mt, Mc, Lc, Jn, Ac, Rm, 1 Co, 2 Co, Ga, Ep, Ph, Col, 1 Th, 2 Th, 1 Tm, 2 Tm, Tt, Phm, He, Jc, 1 P, 2 P, 1 Jn, 2 Jn, 3 Jn, Jude, Ap.
Pontos de atenção: `Jo` (João) vira `Jn` e `Jn` (Jonas) vira `Jon`; `At` vira `Ac`; `Hb` vira `He`; `Tg` vira `Jc`; `Nm` vira `Nb`.
Formato: capítulo e versículo com «, » (`Jn 3, 16-18`); grupos de versículos nas leituras com «.» (`Ac 3, 13-15.17-19`) e nos salmos com «, » (`Ps 71 (72), 1-2, 3-4`); passagem entre capítulos com « – » (`2 Co 4, 13 – 5, 1`); «e» entre versículos vira «et»; «ou» continua «ou».
Limite: os cânticos fora do Saltério (por exemplo `Is 12`) vêm como leitura comum e ficam com «.» entre os grupos, não com «, » como a AELF.

## Nomes das celebrações

Do Tempo (`labels_fr.dart`): «Nativité du Seigneur», «Mercredi des Cendres», «Dimanche des Rameaux et de la Passion du Seigneur», «Lundi de la 1re semaine du temps ordinaire», «1er dimanche de l’Avent», «2e dimanche de Carême» etc.
Do santoral: `app/assets/conteudo/fr/santoral_names.json` (231 ids, os do `santoral.json` e as 2 memórias móveis).
Próprio dos países: os JSON dos países francófonos já têm o nome em francês no `nombre`.

## Canadá em dois idiomas

O `CA.json` (em inglês) é o calendário do Canadá nos dois idiomas. Os ids do `CA.fr.json` (vindo da fusão) diferiam em 8 casos (`andre_bessette_religious` × `andre_bessette`, `kateri_tekakwitha_virgin` × `kateri_tekakwitha` etc.), mas datas, graus e cores eram iguais às do `CA.json`. Regras (Epifania e Ascensão no domingo, Corpus Christi no domingo) idênticas nos dois; o `CA.json` ficou como estava.
`CA.fr.names.json` (26 ids do `CA.json` → nome em francês, tirados do `CA.fr.json` por data) entra só com o app em francês; o `CA.fr.json` foi apagado. Único id que o francês não tinha: `our_lady_of_guadalupe` (12/12, festa), em francês «Notre-Dame de Guadalupe».
