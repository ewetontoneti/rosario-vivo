# South Africa - liturgical calendar notes (English)

Source status (conference round 2, 16/12/2026): the SACBC proper calendar and transfer rules were read as printed in the Jesuit Province of Southern Africa Ordo (a religious-province publication that reproduces the SACBC proper; sacbc.org.za itself was not read). "Fonte oficial pendente" dropped on that basis; treat as official-text-via-secondary-publisher. Names are in English.

## Sources (all read 16/12/2026)

- https://ordo.jesuitssouthern.africa/sacbc.php (SACBC introduction + Proper Calendar of the SACBC) and the 2026 PDF https://ordo.jesuitssouthern.africa/sapordo2026en.pdf (same text, pages xi-xii)
- https://universalis.com/africa.safrica/calendar-2027.htm (2027 dates: Epiphany Sun 3/1, Ascension Sun 9/5, Eternal High Priest Thu 27/5, Corpus Christi Sun 30/5, Assumption Sun 15/8, All Saints Sun 7/11, Benedict Daswa 1/2, Mother of Africa 30/4 Feast)
- https://gcatholic.org/calendar/2027/ZA-en (earlier round); https://www.scross.co.za/2016/04/ascension-assumption-days/ (Southern Cross, secondary)

## Transfer rules (SACBC introduction)

Epiphany to the Sunday between 2 and 8 January; Ascension to the following Sunday; Body and Blood of Christ to the Sunday after Trinity; Assumption to the Sunday following 15 August; All Saints to the following Sunday (Universalis 2027: 7/11). Holy day of obligation besides Sunday: Christmas only.

JSON: epifania=domingo, ascension_domingo=True, corpus_domingo=True, al_domingo=['assumption_of_the_blessed_virgin_mary','all_saints'] (added this round; the Assumption is already Sunday 15/8/2027).

Not modelled: Eternal High Priest is moved to the Thursday before Corpus Christi (27/5/2027) in SACBC territories (Cape Town, Durban, Johannesburg dioceses). The Jesuit ordo says non-SACBC territories (Zambia, Malawi, Zimbabwe) keep it with the universal Thursday after Pentecost. The Jesuit province ordo lists Ascension and Corpus Christi on Sunday for the whole province, which suggests the same for ZM/MW, but its text says the Corpus Christi transfer is "in SACBC territories only": ZM/MW remain unconfirmed.

## National proper (file app/assets/conteudo/calendarios/ZA.json)

| Date | Rank | Id | Name |
|---|---|---|---|
| 20/01 | facultativa | cyprian_michael_iwene_tansi_priest | Blessed Cyprian Michael Iwene Tansi, Priest |
| 01/02 | memoria | benedict_daswa_martyr | Blessed Benedict Daswa, Martyr (rank CORRECTED from optional: SACBC lists Memorial) |
| 28/04 | facultativa | pius_v_pope | Saint Pius V, Pope (added; moved from 30/4) |
| 30/04 | festa | our_lady_mother_of_africa | Our Lady, Mother of Africa |
| 24/05 | memoria | our_lady_help_of_christians | Our Lady, Help of Christians (added, Memorial) |
| 29/05 | facultativa | joseph_gerard_priest | Blessed Joseph Gerard, Priest (added) |
| 12/08 | facultativa | isidore_bakanja_martyr | Blessed Isidore Bakanja, Martyr |
| 18/08 | facultativa | victoria_rasoamanarivo | Blessed Victoria Rasoamanarivo |
| 10/10 | memoria | daniel_comboni_bishop | Saint Daniel Comboni, Bishop (added, Memorial) |
| 20/10 | facultativa | daudi_okelo_and_jildo_irwa_martyrs | Blessed Daudi Okelo and Blessed Jildo Irwa, Martyrs |
| 06/11 | memoria | all_saints_of_africa | All Saints of Africa |
| 01/12 | facultativa | marie_clementine_anuarite_nengapeta_virgin_martyr | Blessed Marie-Clementine Anuarite Nengapeta, Virgin and Martyr |

## Omissions and doubts

- In the SACBC list but NOT added (optional memorials, low value): Adrian of Canterbury 9/1, Alexander of Alexandria 26/2, Benedict the Moor 4/4 (falls in Easter octave 2027), Zeno 12/4, Marcellinus 20/4, Onuphrius 12/6, Victor I 28/7, Justin de Jacobis 30/7, Maurice and Companions 22/9.
- Josephine Bakhita (8/2) and Charles Lwanga (3/6) are General Calendar.

## Readings

Feasts and solemnities have keys in leituras_propias.en.json (commons, marked "common"). The Jesuit ordo lists the Mass readings only for Jesuit days; no SACBC proper readings were found for Mother of Africa. Saint texts: keys ZA.<id> in en/santos.json (new: pius_v_pope, our_lady_help_of_christians, joseph_gerard_priest, daniel_comboni_bishop).
