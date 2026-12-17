# United States - English names and missing entries

Fonte oficial pendente: USCCB blocks automated reading (HTTP 403); data from gcatholic US-D/US-H (2026-2028) and Universalis usa, already in docs/pesquisa/en/calendarios/US.md.

C:/appcatolico/app/assets/conteudo/calendarios/US.json already exists (Spanish names), so nothing competes with it. Files added:

- calendarios/US.en.names.json: id to English name for every id in US.json plus the two missing ones.
- calendarios/US.en.missing_propio.json: entries to merge into US.json later: Saint Damien de Veuster 10/05 (optional memorial) and Saint Elizabeth of Portugal 05/07 (optional memorial; general calendar has 04/07, US moves it).
- Saint texts `US.<id>` are in en/santos.json.

Doubts:
- US.json has ascension_domingo=true, but six provinces (Boston, Hartford, New York, Newark, Omaha, Philadelphia) keep Ascension on Thursday (gcatholic US-D). The engine has one rule per country.
- US.json id `john_neumann` etc. are US-specific ids; `isidore_the_farmer` appears in US and PH and others.
- Raymond of Penyafort 07/01 is the General Calendar date, nothing to add.
- Spanish name of Seelos: the US list says Blessed Francis Xavier Seelos.

## Verification (conference round, 16/12/2026)

- USCCB 2027 calendar (usccb.org/resources/2027cal.pdf) still returns 403; not read.
- Diocese of San Diego 2027 calendar (https://sdcatholic.org/wp-content/uploads/2026/08/DiocesanLitCal27_ENES_Eng.pdf) lists Ascension Sun 9 May 2027 and Immaculate Conception Wed 8 Dec (holy day of obligation); Guadalupe Sun 12 Dec (feast not observed, Sunday of Advent). Supports Sunday Ascension for most provinces.
- Ascension Thursday: search results (usccb.org 2027 calendar snippet, others) name Boston, Hartford, New York, Omaha, Philadelphia. Newark moved to Sunday in 2022 per Aleteia (not re-read; site unreachable in this round). The engine has one rule per country, so US stays on Sunday.
