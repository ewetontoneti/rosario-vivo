# New Zealand - liturgical calendar notes (English)

Official source read (NZ Catholic Bishops Conference National Calendar 2027, see Verification). Access date 16/12/2026.

## Sources

- https://gcatholic.org/calendar/2027/NZ-en (read, 2026-2028)
- https://universalis.com/newzealand/calendar-2027.htm (read; shows Thursday/Epiphany 6 Jan, probably the generic calendar)
- NZ National Calendar 2027 https://www.catholic.org.nz/assets/FINAL-National-Calendar-2027.pdf and https://catholic.org.nz/resources/national-calendar-2026 (seen in search, not read)
- Diocese of Hamilton page (secondary): Epiphany to Sunday, Ascension to the 7th Sunday of Easter

## Transfer rules

Epiphany Sunday; Ascension Sunday; Corpus Christi Sunday. gcatholic and a diocesan page agree; Universalis differs. NO official text read.

JSON: epifania=domingo, ascension_domingo=True, corpus_domingo=True, al_domingo=[].

## National proper (file app/assets/conteudo/calendarios/NZ.json)

| Date | Rank | Id | Name |
|---|---|---|---|
| 07/02 | memoria | paul_miki_and_companions_martyrs | Saint Paul Miki and Companions, Martyrs |
| 17/03 | festa | patrick_of_ireland_bishop | Saint Patrick, Bishop |
| 27/04 | facultativa | louis_grignion_de_montfort_priest | Saint Louis Grignion de Montfort, Priest |
| 28/04 | festa | peter_chanel_priest | Saint Peter Chanel, Priest and Martyr |
| 24/05 | memoria | our_lady_help_of_christians | Our Lady Help of Christians |
| 06/06 | facultativa | marcellin_champagnat_priest | Saint Marcellin Champagnat, Priest |
| 03/08 | memoria | dominic_de_guzman_priest | Saint Dominic, Priest |
| 08/08 | festa | mary_of_the_cross_mackillop_religious | Saint Mary of the Cross MacKillop, Religious |

## Omissions and doubts

- Paul Miki moves to 07/02 (Waitangi Day is 06/02). Marcellin Champagnat 06/06 and Mary MacKillop 08/08 from 2026/2028 data.
- The NZ National Calendar is the best official source: it lists the Assumption moved to Sunday (16/08/2026), which the engine can only do for every year, so it is NOT modelled.
- Peter Chanel is a feast and Patrick a feast (gcatholic).

## Readings

Feasts and solemnities have keys in leituras_propias.en.json. Unless the entry reuses a key (clave), the references are a Missal Common (marked "common" in the title); proper national readings were not found.

## Verification (conference round, 16/12/2026)

Read: https://www.catholic.org.nz/assets/FINAL-National-Calendar-2027.pdf (NZCBC).

- Confirmed: Ascension Sunday 9 May 2027 (S); Body and Blood of Christ Sunday 30 May; Peter Chanel Wed 28 Apr (F, Patron of Oceania); Assumption Sun 15 Aug (S, patronal feast of Aotearoa NZ); Peter and Paul Tue 29 Jun; All Saints Mon 1 Nov. This settles the NZ/IN disagreement: Sunday for Ascension and Corpus Christi (Universalis shows the generic dates).
- Epiphany is not listed in the national calendar; Sunday (3 Jan) kept from gcatholic and the Hamilton diocesan page.
- Annunciation moved to Mon 5 Apr 2027 (Holy Week), a general rule the engine already applies.
- Mary MacKillop 8 Aug and the other local ranks are not in this sheet; still gcatholic.
