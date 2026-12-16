# England and Wales (code GB) - liturgical calendar notes (English)

Official source read (conference Liturgy Office, see Verification). Access date 16/12/2026.

## Sources

- https://gcatholic.org/calendar/2027/QE-en (England, read)
- https://universalis.com/england/calendar-2027.htm (read)
- Official: CBCEW Liturgy Office Ordo https://www.liturgyoffice.org.uk/Calendar/2027/Ordo-2027.pdf (blocked/not read; the site pages were only seen in search)
- CNA 2017 on Epiphany and Ascension restored: https://www.catholicnewsagency.com/news/36732/epiphany-ascension-moved-back-to-original-dates-in-england-and-wales

## Transfer rules

Epiphany 6 January; Ascension Thursday; Corpus Christi Sunday.

JSON: epifania=6ene, ascension_domingo=False, corpus_domingo=True, al_domingo=[].

## National proper (file app/assets/conteudo/calendarios/GB.json)

| Date | Rank | Id | Name |
|---|---|---|---|
| 12/01 | facultativa | aelred_of_rievaulx_abbot | Saint Aelred of Rievaulx, Abbot |
| 19/01 | facultativa | wulstan_of_worcester_bishop | Saint Wulstan of Worcester, Bishop |
| 14/02 | festa | cyril_constantine_the_philosopher_monk_and_methodius_michael_of_thessaloniki_bishop | Saint Cyril, Monk, and Saint Methodius, Bishop |
| 01/03 | festa | david_of_wales_bishop | Saint David of Mynyw, Bishop |
| 17/03 | festa | patrick_of_ireland_bishop | Saint Patrick, Bishop |
| 23/04 | solenidade | george_of_lydda_martyr | Saint George, Martyr |
| 24/04 | facultativa | adalbert_of_prague_bishop | Saint Adalbert, Bishop and Martyr |
| 29/04 | festa | catherine_of_siena_virgin | Saint Catherine of Siena, Virgin and Doctor of the Church |
| 04/05 | festa | english_martyrs | The English Martyrs |
| 19/05 | facultativa | dunstan_of_canterbury_bishop | Saint Dunstan, Bishop |
| 25/05 | memoria | bede_the_venerable_priest | Saint Bede the Venerable, Priest and Doctor of the Church |
| 27/05 | festa | augustine_of_canterbury_bishop | Saint Augustine of Canterbury, Bishop |
| 09/06 | facultativa | columba_of_iona_abbot | Saint Columba, Abbot |
| 16/06 | facultativa | richard_of_chichester_bishop | Saint Richard of Chichester, Bishop |
| 20/06 | facultativa | alban_of_verulamium_martyr | Saint Alban, Martyr |
| 22/06 | festa | john_fisher_bishop_and_thomas_more_martyrs | Saint John Fisher, Bishop, and Saint Thomas More, Martyrs |
| 23/06 | facultativa | etheldreda_of_ely_abbess | Saint Etheldreda, Abbess |
| 01/07 | facultativa | oliver_plunkett_bishop | Saint Oliver Plunkett, Bishop and Martyr |
| 11/07 | festa | benedict_of_nursia_abbot | Saint Benedict, Abbot |
| 23/07 | festa | bridget_of_sweden_religious | Saint Bridget, Religious |
| 09/08 | festa | teresa_benedicta_of_the_cross_stein_virgin | Saint Teresa Benedicta of the Cross, Virgin and Martyr |
| 26/08 | facultativa | dominic_of_the_mother_of_god_priest | Blessed Dominic of the Mother of God, Priest |
| 30/08 | facultativa | margaret_clitherow_anne_line_and_margaret_ward_martyrs | Saint Margaret Clitherow, Saint Anne Line and Saint Margaret Ward, Martyrs |
| 31/08 | facultativa | aidan_of_lindisfarne_and_the_saints_of_lindisfarne | Saint Aidan, Bishop, and the Saints of Lindisfarne |
| 03/09 | festa | gregory_i_the_great_pope | Saint Gregory the Great, Pope and Doctor of the Church |
| 04/09 | facultativa | cuthbert_of_lindisfarne_bishop | Saint Cuthbert, Bishop |
| 19/09 | facultativa | theodore_of_canterbury_bishop | Saint Theodore of Canterbury, Bishop |
| 24/09 | festa | our_lady_of_walsingham | Our Lady of Walsingham |
| 09/10 | festa | john_henry_newman_priest | Saint John Henry Newman, Priest and Doctor of the Church |
| 10/10 | facultativa | denis_of_paris_bishop_and_companions_martyrs | Saint Denis, Bishop, and Companions, Martyrs |
| 10/10 | facultativa | john_leonardi_priest | Saint John Leonardi, Priest |
| 10/10 | facultativa | paulinus_of_york_bishop | Saint Paulinus of York, Bishop |
| 12/10 | facultativa | wilfrid_of_york_bishop | Saint Wilfrid, Bishop |
| 13/10 | facultativa | edward_the_confessor_king | Saint Edward the Confessor, King |
| 26/10 | facultativa | chad_and_cedd_bishops | Saint Chad and Saint Cedd, Bishops |
| 03/11 | facultativa | winifride_of_wales_abbess | Saint Winifride, Abbess and Martyr |
| 07/11 | facultativa | willibrord_of_utrecht_bishop | Saint Willibrord, Bishop |
| 16/11 | facultativa | edmund_of_abingdon_bishop | Saint Edmund of Abingdon, Bishop |
| 17/11 | facultativa | elizabeth_of_hungary_religious | Saint Elizabeth of Hungary, Religious |
| 17/11 | facultativa | hilda_of_whitby_abbess | Saint Hilda of Whitby, Abbess |
| 17/11 | facultativa | hugh_of_lincoln_bishop | Saint Hugh of Lincoln, Bishop |
| 29/12 | festa | thomas_becket_bishop | Saint Thomas Becket, Bishop and Martyr |

## Omissions and doubts

- SCOTLAND DIFFERS (own proper calendar: Saint Andrew, Ninian, Margaret, Kentigern 13/01 and others; Epiphany and Ascension appear on Sunday in gcatholic QS). Not done: needs its own code (no GB-SCT). This file is England; Wales has its own proper days (Saint David 1/03 is a feast also for England per gcatholic).
- All Saints: in 2027 both sources put it on Sunday 31/10 (1 November is a Monday). In 2025 (Saturday) the Liturgy Office moved it to Sunday 2/11. The engine `al_domingo` moves to the NEXT Sunday and cannot do "only when Saturday/Monday", nor the previous Sunday: NOT modelled. Likewise Peter and Paul and the Assumption appear on Sunday in 2026 (28/06, 16/08).
- Eternal High Priest (Thursday after Pentecost) and "Blessed Virgin Mary on Saturday" not modelled.
- Wales-only (Saint David is the only one kept), Scottish and Irish saints in the Welsh/Scottish proper not included.
- Saint Elizabeth of Hungary on 17/11 is optional (shared with Hilda and Hugh), per gcatholic.

## Readings

Feasts and solemnities have keys in leituras_propias.en.json. Unless the entry reuses a key (clave), the references are a Missal Common (marked "common" in the title); proper national readings were not found.

## Verification (conference round, 16/12/2026)

Read: CBCEW Liturgy Office "Calendar Notes 2027" (issued 30/4/26) https://www.liturgyoffice.org.uk/Calendar/2026/Ordo-2027.pdf and the draft notes https://www.liturgyoffice.org.uk/Calendar/2027/Ordo-2027.pdf (issued 30/6/25).

- Confirmed: Epiphany Wed 6 Jan 2027; Ascension Thu 6 May; Corpus Christi Sun 30 May; Peter and Paul Tue 29 Jun; Assumption Sun 15 Aug (a Sunday anyway); All Saints Sun 31 Oct (moved from Mon 1 Nov); Eternal High Priest Thu 20 May, Feast in England and Wales (engine has no rule); St George Fri 23 Apr; St David 1 Mar (Wales); Benedict 11 Jul, Bridget 23 Jul, Teresa Benedicta 9 Aug, Cyril and Methodius 14 Feb, Catherine of Siena 29 Apr (Europe patrons) and Fisher and More 22 Jun listed.
- Fix: "Additions to Universal Calendar: 5 September St Teresa of Calcutta (optional memorial)" added to GB.json (id teresa_of_calcutta_religious, text in en/santos.json).
- The notes list highlights only, not every propio rank; ranks of the remaining local saints still rest on gcatholic.
