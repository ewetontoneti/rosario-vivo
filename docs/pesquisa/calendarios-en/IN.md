# India (Latin rite) - liturgical calendar notes (English)

Official diocesan ordo read (Archdiocese of Hyderabad, quoting the CDWDS-approved national calendar for India; see Verification). Access date 16/12/2026.

## Sources

- https://gcatholic.org/calendar/2027/IN-en (read, 2026-2028)
- https://universalis.com/india/calendar-2027.htm (read; differs, probably generic)
- Official: CBCI https://www.cbci.in (no calendar page); Liturgy Centre Bandra lists Epiphany, Ascension and Corpus Christi on Sunday for 2026 (seen in search)

## Transfer rules

Epiphany Sunday; Ascension Sunday; Corpus Christi Sunday (gcatholic and Mumbai liturgy centre; Universalis differs).

JSON: epifania=domingo, ascension_domingo=True, corpus_domingo=True, al_domingo=[].

## National proper (file app/assets/conteudo/calendarios/IN.json)

| Date | Rank | Id | Name |
|---|---|---|---|
| 14/01 | facultativa | devasahayam_pillai_martyr | Saint Devasahayam, Martyr |
| 16/01 | facultativa | joseph_vaz_priest | Saint Joseph Vaz, Priest |
| 27/01 | memoria | timothy_of_ephesus_and_titus_of_crete_bishops | Saint Timothy and Saint Titus, Bishops |
| 04/02 | memoria | john_de_britto_priest_martyr | Saint John de Britto, Priest and Martyr |
| 07/02 | memoria | gonsalo_garcia_martyr | Saint Gonsalo Garcia, Religious and Martyr |
| 08/06 | facultativa | thresia_chiramel_virgin | Saint Thresia Chiramel Mankidiyan, Virgin |
| 03/07 | solenidade | thomas_apostle | Saint Thomas, Apostle |
| 28/07 | memoria | alphonsa_of_the_immaculate_conception_virgin | Saint Alphonsa Muttathupadathu, Virgin |
| 30/08 | facultativa | euphrasia_eluvathingal_virgin | Saint Euphrasia, Virgin |
| 01/10 | festa | therese_of_the_child_jesus_and_the_holy_face_of_lisieux_virgin | Saint Thérèse of the Child Jesus, Virgin and Doctor of the Church |
| 16/10 | facultativa | augustine_thevarparambil_priest | Blessed Augustine Thevarparambil, Priest |
| 03/12 | solenidade | francis_xavier_priest | Saint Francis Xavier, Priest |

## Omissions and doubts

- No official calendar read: every entry comes from gcatholic only.
- Thomas and Francis Xavier solemnities and the Indian saints (Alphonsa, Euphrasia, Thresia, Devasahayam, Joseph Vaz, John de Britto, Gonsalo Garcia, Kunjachan) are as in gcatholic.
- Koriakose Chavara (2028 only, 18/02): left out; his Latin-rite date is 03/01 in some sources. Syro-Malabar and Syro-Malankara calendars are NOT covered (Latin rite only).
- Timothy and Titus 27/01 (Republic Day move) from gcatholic only.

## Readings

Feasts and solemnities have keys in leituras_propias.en.json. Unless the entry reuses a key (clave), the references are a Missal Common (marked "common" in the title); proper national readings were not found.

## Verification (conference round, 16/12/2026)

Read: Archdiocese of Hyderabad Ordo 2025-2026 https://www.archdioceseofhyderabad.org/downloads/ordo/Archdiocese-Hyderabad--ORDO-TCBC-2025-26.pdf, which reproduces "National Calendar for India, approved by CDWDS Prot. No. 255/14 of 2 March 2015" and the CCBI Liturgy Commission note on Chavara and Timothy and Titus.

- Transfers confirmed for 2026: Epiphany Sun 4 Jan, Ascension Sun 17 May, Corpus Christi Sun 7 Jun. Settles the NZ/IN disagreement (Sunday).
- St Thomas, Apostle of India, 3 Jul: Solemnity (red). Confirmed.
- Fix: St Francis Xavier 3 Dec is a FEAST (Patron of India), not a solemnity. IN.json changed.
- Fix: St Joseph Vaz 16 Jan is a memorial in the ordo (feast only for Mangalore). IN.json changed from optional to memorial.
- Added: St Kuriakose Elias Chavara 18 Feb (memorial; CCBI Liturgy Commission moved it from 3 Jan; rank per gcatholic 2025) and St Teresa of Calcutta 5 Sep (optional memorial).
- Already right: Devasahayam 14/1 memorial, Timothy and Titus 27/1, de Britto 4/2, Gonsalo Garcia 7/2, Mariam Thresia 8/6 optional, Alphonsa 28/7 memorial, Euphrasia 30/8, Therese 1/10 feast, Augustine Thevarparambil 16/10 optional, Assumption solemnity.
- Francis Xavier proper readings (1 Cor 9,16-19.22-23; Mk 16,15-20) already in leituras_propias.en.json; St Thomas uses key 0703.
