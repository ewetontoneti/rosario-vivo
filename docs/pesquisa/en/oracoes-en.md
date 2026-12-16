# English prayers: sources and status

Texts live in `app/assets/conteudo/en/oracoes.json` and `terco.json` (same ids as the Portuguese files). Style: traditional "thee/thy" for the classic Marian prayers (Hail Mary, Our Father, Hail Holy Queen, Memorare); plain "you" where the official sources use it (Acts of Faith/Hope/Love, Magnificat, Regina Caeli, Te Deum).

## Sources used (all fetched on 16/12/2026)

- **V** = Vatican, Compendium of the Catechism of the Catholic Church, Appendix "Common Prayers": https://www.vatican.va/archive/compendium_ccc/documents/archive_2005_compendium-ccc_en.html
- **L** = Catholic Bishops' Conference of England and Wales, Liturgy Office, Traditional Prayers (reproduces the Compendium): https://liturgyoffice.org/Prayer/Traditional/Prayers.shtml , `/Mary.shtml`, `/Acts.shtml`, `/Holy-Spirit.shtml`, `/Other.shtml`
- **VN** = Vatican News, Prayers (Vatican-hosted, Biblioteca Apostolica Vaticana): https://www.vaticannews.va/en/prayers.html (one page per prayer, e.g. `/en/prayers/the-hail-mary.html`)
- **E** = EWTN (published devotional): https://www.ewtn.com/pray/prayers-of-the-rosary and https://www.ewtn.com/catholicism/devotions/divine-mercy-chaplet-378
- **U** = USCCB: Hail Mary and Our Father pages read directly (https://www.usccb.org/prayers/hail-mary , `/our-father`). The rest of the USCCB site returned HTTP 403 to every later request, so USCCB could not be used as a second source for the other prayers.

Caveat: L reproduces V, so V+L are not independent. Wherever possible a third source (VN, E or U) was checked.

## Status per prayer

A = identical in 2+ sources checked (counting VN/E/U as independent of V). B = one source checked plus a widely published traditional text (needs a human or 2nd source before release). C = no established English text, translated by us ("tradução nossa").

| id | Status | Sources / note |
|---|---|---|
| sinal | A | V, L, E (long Brazilian formula "Pelo sinal da Santa Cruz" omitted: English uses the short form) |
| pai_nosso | A | V, L, VN, U, E |
| ave_maria | A | V, L, VN, U, E |
| gloria | A | V, L, VN. E says "Holy Ghost": we use "Holy Spirit" |
| creio | A (see divergence) | V, VN identical (Apostles' Creed, traditional). E differs (see below) |
| o_meu_jesus | B | E; catholic.org differs in punctuation/form. Text = E |
| ato_de_fe, ato_de_esperanca, ato_de_caridade | A | V, L (Acts of Faith/Hope/Love); Love also VN. Our Portuguese texts differ in wording; English is the Compendium text |
| salve_rainha | A (see divergence) | V (UK and US versions), L, VN, E. V/R lines from V rosary prayer |
| sob_a_vossa_protecao | A | V, L, VN ("We fly to thy protection") |
| lembrai_vos | A | V, L, VN (Memorare) |
| magnificat | A | V (USA version), VN |
| angelus | A | V, L (VN omits the closing prayer; same V/R) |
| regina_caeli | A (see divergence) | V (US version), VN, L (UK version is shorter) |
| santo_anjo | A | V, L, VN (Angel of God) |
| sao_miguel | B | VN (Leo XIII short form). Second source pending |
| alma_de_cristo | A | V, L, VN (Anima Christi, Newman translation) |
| comunhao_espiritual | B | VN (St. Alphonsus Liguori). Second source pending |
| ato_de_contricao | A | V, L, VN ("traditional" form; we use thee/thy as printed) |
| eterno_descanso | A | V, L, VN (V/R layout is ours; wording identical) |
| vinde_espirito_santo | B | Traditional pre-2011 text; V/L/VN only carry the sequence "Come, Holy Spirit, come!" and Veni Creator. Second source pending |
| te_deum | B | VN (modern text, US form). V gives UK and US versions; ours = VN/US |
| louvores_divinos | B | Traditional "Divine Praises"; not fetched from the sources above. Second source pending |
| oracao_de_sao_francisco | B | L ("Prayer for Peacemakers"); title says "attributed", as L notes it was probably written in the early 20th century |
| sao_jose | B | Leo XIII text, widely published; not fetched. VN carries a different prayer (Patris Corde). Second source pending |
| ladainha_nossa_senhora | B | Litany of Loreto, traditional English wording including the 2020 additions (Mother of the Church, Mother of mercy, Mother of hope, Comfort of migrants). Not fetched. Pending |
| jesus_manso_e_humilde | B | Litany of the Sacred Heart invocation; pending |
| o_maria_concebida | B | Miraculous Medal invocation; pending |
| antes_da_refeicao, depois_da_refeicao | B | Traditional graces; pending |
| oracao_do_anjo_de_fatima | B | Standard English ("trust" for Portuguese "espero"); pending |
| eterno_pai, pela_sua_dolorosa, deus_santo | A | VN and E identical (Divine Mercy Chaplet). The Diary translation is (c) Marians of the Immaculate Conception; these prayers are in free circulation in the Church's own sites, but check before commercial use |
| oferecimento, agradecimento, consagracao_a_nossa_senhora, nossa_senhora_aparecida, oferecimento_do_dia, gracas_e_louvores, bendito | C | Brazilian devotion or Brazilian wording; translated faithfully by us. "oferecimento_do_dia" follows the Apostleship of Prayer morning offering in spirit but is our translation of the Portuguese |
| oracao_ao_acordar, oracao_antes_do_trabalho, oracao_ao_sair_de_casa, oracao_da_noite, pedido_dos_dons, antes_da_missa, depois_da_comunhao, diante_do_santissimo, santo_antonio, sao_judas_tadeu, sao_bento, ao_santo_do_dia, antes_da_confissao, oracao_de_confianca, na_aflicao, pelos_falecidos, pela_familia, pelos_filhos_e_netos, pelos_doentes, pelos_idosos, pelo_papa_e_pela_igreja, pela_paz | C | Original app texts (not fixed traditional prayers): natural English, not word for word |

Terço mysteries (titles) follow the Compendium names (V, VN: "The Annunciation", ... "The Coronation of Mary Queen of Heaven and Earth"), expanded descriptively like the Portuguese. Bible references use English style ("Lk 1:26-38").

## Divergences between sources

1. **Apostles' Creed.** V and VN: "He descended into hell; the third day he rose again... sits at the right hand... from thence he shall come... resurrection of the body". E: modern ICEL-style ("on the third day he rose again", "is seated", "from there he will come", "resurrection of the dead"). We follow V/VN (Vatican) and avoid the ICEL 2011 text for copyright reasons.
2. **Hail, Holy Queen.** V (UK): "Hail our life... To thee... thine eyes of mercy". V (US) and VN: "our life... To you do we cry... your eyes... thy womb". E: "To thee... vale of tears... Behold, O clement...". Chosen: "our life" (no extra "Hail"), "To thee", "valley of tears" (V/L/VN), "thine eyes" (V UK/L). Needs a decision from the owner if he prefers the US modern wording.
3. **Regina Caeli.** V gives a UK version (4 lines) and a US version (6 lines, equal to the Latin and the Portuguese). We use the US version.
4. **Glory Be.** E uses "Holy Ghost" (older); V/L/VN "Holy Spirit". We use "Holy Spirit".
5. **Fatima Prayer.** E: "...lead all souls to heaven, especially those most in need of thy mercy." catholic.org: "O my Jesus, have mercy on us. Forgive us our sins. Save us from the fires of hell. Take all souls into heaven..." Chosen: E.
6. **Magnificat / Te Deum.** V gives UK and US versions; we use US (VN).

## Not used

- ICEL 2011 Missal texts (copyright). The Nicene Creed is not in the app.
- USCCB beyond Hail Mary and Our Father (blocked, HTTP 403).
