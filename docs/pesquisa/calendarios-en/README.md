# English calendars: pending items for the final review (part 1)

Countries done: PH, US (names only), GB (England), IE, CA, AU, NZ, IN. Part 2 (NG, UG, TZ, KE, GH, ZM, MW, ZA) is done, see below.

## Regras de transferência não confirmadas

No bishops' conference ordo could be read. Rules come from gcatholic (2026-2028) and Universalis, plus secondary pages:

- PH, CA, AU: Epiphany, Ascension and Corpus Christi on Sunday (both web sources agree).
- IE: Epiphany 6/1, Ascension Sunday, Corpus Christi Sunday (both agree).
- GB (England): Epiphany 6/1, Ascension Thursday, Corpus Christi Sunday: CONFIRMED by the Liturgy Office Calendar Notes 2027 (conference round).
- NZ and IN: RESOLVED in the conference round (16/12/2026). NZ National Calendar 2027 (NZCBC) has Ascension and Corpus Christi on Sunday; the Hyderabad ordo (CDWDS national calendar for India) has Epiphany, Ascension, Corpus Christi on Sunday. Universalis is the generic calendar.
- US: US.json has Ascension on Sunday; six provinces keep Thursday.

## Engine limits found (cannot be written in the JSON)

- England and Wales: All Saints (31/10/2027), Peter and Paul and the Assumption move to Sunday only when the date is a Saturday or Monday, sometimes to the previous Sunday. `al_domingo` moves every year to the next Sunday.
- Eternal High Priest (Thursday after Pentecost) in PH and GB: no rule.
- Santo Nino (PH) written as 15/01 with `al_domingo`: works if `_sundayFrom` is used for the default case (it is); needs a test.
- Scotland and Wales have their own proper calendars: not done.

Files: app/assets/conteudo/calendarios/{PH,GB,IE,CA,AU,NZ,IN}.json, US.en.names.json, US.en.missing_propio.json, leituras_propias.en.json, en/santos.json (keys CODE.id).

## Part 2 (NG, UG, TZ, KE, GH, ZM, MW, ZA)

Files: app/assets/conteudo/calendarios/{NG,UG,TZ,KE,GH,ZM,MW,ZA}.json, plus new keys in leituras_propias.en.json and en/santos.json; one doc per country. No official ordo read for any of them (CBCN, UEC, TEC, KCCB, GCBC, ZCCB, ECM, SACBC).

### Regras de transferência não confirmadas (part 2)

- NG, UG, KE, ZA: from gcatholic 2027 only (NG: Epiphany Sunday, Ascension Thursday, Corpus Christi Sunday; UG/KE/ZA: all three Sunday). ZA also backed by a Southern Cross article. Epiphany 3/1/2027 is a Sunday anyway, so "Sunday" for Epiphany is inferred.
- TZ, ZM, MW: no gcatholic page, nothing found; assumed Sunday for all three (AMECEA pattern).
- GH: no gcatholic page; assumed Epiphany Sunday, Ascension and Corpus Christi on Thursday (from a Ghana holiday list, year not stated).

### Other notes

- gcatholic has no page for TZ, GH, ZM, MW: their propio is the Africa-wide set (Mother of Africa 30/4, All Saints of Africa 6/11, Tansi 20/1, Daudi Okelo and Jildo Irwa 20/10, Anuarite 1/12), unconfirmed per country.
- Uganda: Uganda Martyrs 3/6 solemnity reuses the id of the general memorial (as IE does for Lwanga); the engine must let propio override the general entry.
- Readings are commons, no national proper found.
