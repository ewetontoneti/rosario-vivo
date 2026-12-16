# Philippines - liturgical calendar notes (English)

Fonte oficial pendente: the official conference ordo was not read (only seen in search results or blocked). Names are in English. Access date 16/12/2026.

## Sources

- https://gcatholic.org/calendar/2027/PH-en (read, 2026-2028)
- https://universalis.com/philippines/calendar-2027.htm (read)
- Official: CBCP https://cbcponline.net (no calendar page read)

## Transfer rules

Epiphany Sunday, Ascension Sunday, Corpus Christi Sunday (both sources agree for 2026-2028).

JSON: epifania=domingo, ascension_domingo=True, corpus_domingo=True, al_domingo=['santo_nino'].

## National proper (file app/assets/conteudo/calendarios/PH.json)

| Date | Rank | Id | Name |
|---|---|---|---|
| 09/01 | festa_senhor | jesus_nazareno | Our Lord Jesus Christ, Señor Jesús Nazareno |
| 15/01 | festa_senhor | santo_nino | Santo Niño (Holy Child Jesus) |
| 06/02 | memoria | paul_miki_and_companions_martyrs | Saints Pedro Bautista, Paul Miki and Companions, Martyrs |
| 15/05 | memoria | isidore_the_farmer | Saint Isidore the Farmer |
| 16/08 | facultativa | roch_of_montpellier | Saint Roch |
| 19/08 | facultativa | ezequiel_moreno_diaz_bishop | Saint Ezequiel Moreno Díaz, Bishop |
| 28/09 | festa | lawrence_ruiz_and_companions_martyrs | Saint Lorenzo Ruiz and Companions, Martyrs |
| 21/10 | festa | pedro_calungsod_martyr | Saint Pedro Calungsod, Martyr |
| 12/12 | memoria | our_lady_of_guadalupe | Our Lady of Guadalupe |

## Omissions and doubts

- Our Lord Jesus Christ, the Eternal High Priest (Thursday after Pentecost, 20/05/2027): movable, the engine has no rule for it.
- Saint Eugene de Mazenod 25/05: only gcatholic; Universalis shows the weekday. Left out.
- Santo Nino: third Sunday of January. Modelled as 15/01 + `al_domingo` (next Sunday from the 15th = third Sunday). Needs a test in the engine.
- Pedro Calungsod: both sources 21/10 (feast). Some Philippine sources give 02/04. Kept 21/10; check with CBCP.
- Readings: Jesus Nazareno uses the Exaltation of the Cross set (key 0914) as a stand-in; Santo Nino a common set. Replace with CBCP proper readings.

## Readings

Feasts and solemnities have keys in leituras_propias.en.json. Unless the entry reuses a key (clave), the references are a Missal Common (marked "common" in the title); proper national readings were not found.
