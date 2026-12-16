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
