# English calendars: pending items for the final review (part 1)

Countries done: PH, US (names only), GB (England), IE, CA, AU, NZ, IN. Part 2 (NG, UG, TZ, KE, GH, ZM, MW, ZA) is a later dispatch.

## Regras de transferência não confirmadas

No bishops' conference ordo could be read. Rules come from gcatholic (2026-2028) and Universalis, plus secondary pages:

- PH, CA, AU: Epiphany, Ascension and Corpus Christi on Sunday (both web sources agree).
- IE: Epiphany 6/1, Ascension Sunday, Corpus Christi Sunday (both agree).
- GB (England): Epiphany 6/1, Ascension Thursday, Corpus Christi Sunday (both agree; CNA 2017 confirms Epiphany and Ascension).
- NZ and IN: Sunday for all three (gcatholic; a NZ diocesan page; a Mumbai liturgy centre). Universalis shows 6/1 and Thursday for both, probably the generic calendar. Not confirmed by the bishops.
- US: US.json has Ascension on Sunday; six provinces keep Thursday.

## Engine limits found (cannot be written in the JSON)

- England and Wales: All Saints (31/10/2027), Peter and Paul and the Assumption move to Sunday only when the date is a Saturday or Monday, sometimes to the previous Sunday. `al_domingo` moves every year to the next Sunday.
- Eternal High Priest (Thursday after Pentecost) in PH and GB: no rule.
- Santo Nino (PH) written as 15/01 with `al_domingo`: works if `_sundayFrom` is used for the default case (it is); needs a test.
- Scotland and Wales have their own proper calendars: not done.

Files: app/assets/conteudo/calendarios/{PH,GB,IE,CA,AU,NZ,IN}.json, US.en.names.json, US.en.missing_propio.json, leituras_propias.en.json, en/santos.json (keys CODE.id).
