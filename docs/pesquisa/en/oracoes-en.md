# English prayers: sources and status

Texts live in `app/assets/conteudo/en/oracoes.json` and `terco.json` (same ids as the Portuguese files). Style: traditional "thee/thy" for the classic Marian prayers (Hail Mary, Our Father, Hail Holy Queen, Memorare); plain "you" where the official sources use it (Acts of Faith/Hope/Love, Magnificat, Regina Caeli, Te Deum).

## Sources used (all fetched on 16/12/2026)

- **V** = Vatican, Compendium of the Catechism of the Catholic Church, Appendix "Common Prayers": https://www.vatican.va/archive/compendium_ccc/documents/archive_2005_compendium-ccc_en.html
- **L** = Catholic Bishops' Conference of England and Wales, Liturgy Office, Traditional Prayers (reproduces the Compendium): https://liturgyoffice.org/Prayer/Traditional/Prayers.shtml , `/Mary.shtml`, `/Acts.shtml`, `/Holy-Spirit.shtml`, `/Other.shtml`
- **VN** = Vatican News, Prayers (Vatican-hosted, Biblioteca Apostolica Vaticana): https://www.vaticannews.va/en/prayers.html (one page per prayer, e.g. `/en/prayers/the-hail-mary.html`)
- **E** = EWTN (published devotional): https://www.ewtn.com/pray/prayers-of-the-rosary and https://www.ewtn.com/catholicism/devotions/divine-mercy-chaplet-378
- **U** = USCCB: Hail Mary and Our Father pages read directly (https://www.usccb.org/prayers/hail-mary , `/our-father`). The rest of the USCCB site returned HTTP 403 to every later request, so USCCB could not be used as a second source for the other prayers.

Caveat: L reproduces V, so V+L are not independent. Wherever possible a third source (VN, E or U) was checked.

## Status per prayer (verification pass of 16/12/2026)

Statuses: **CONFIRMADA** = identical text (ignoring case and punctuation) in 2 independent official or reputable Catholic publications, checked by machine comparison of the fetched pages. **UMA FONTE** = one source matches, others differ in wording (reason given). **TRADUÇÃO NOSSA** = no established English text. Extra sources used in this pass: Fatima Sanctuary (fatima.pt), thedivinemercy.org (Marian Fathers), Loyola Press, Siena College, Aleteia, Catholic Culture, Archdiocese of Saint Paul and Minneapolis (archspm.org), Diocese of Brooklyn, catholic.org, Association of the Miraculous Medal (amm.org), National Catholic Register.

| id | Status | Sources / note |
|---|---|---|
| sinal | CONFIRMADA | Compendium (V), L, EWTN rosary page |
| pai_nosso | CONFIRMADA | V, L (VN/USCCB checked earlier) |
| ave_maria | CONFIRMADA | V, L (VN differs only "among/amongst") |
| gloria | CONFIRMADA | V, L, VN |
| creio | CONFIRMADA | V, VN (Apostles' Creed, traditional text) |
| o_meu_jesus | CONFIRMADA | EWTN, Catholic Sun (diocesan paper): "especially those in most need of thy mercy". Text corrected (was "those most in need") |
| ato_de_fe, ato_de_esperanca | CONFIRMADA | V, L |
| ato_de_caridade | CONFIRMADA | V, VN, L (L only differs "neighbour") |
| salve_rainha | CONFIRMADA | V (UK version), L (Mary page). VN has a modern "you" form, not used |
| sob_a_vossa_protecao | CONFIRMADA | V, L (VN omits a word of the V/R wording) |
| lembrai_vos | CONFIRMADA | V, VN, L |
| magnificat | CONFIRMADA | V (USA version), VN |
| angelus | CONFIRMADA | V, L (VN has no V/R layout) |
| regina_caeli | CONFIRMADA | V (USA version) + VN for the lines; closing prayer from V |
| santo_anjo | CONFIRMADA | V, VN, L |
| alma_de_cristo | CONFIRMADA | V, VN, L ("ne'er" spelling, V/VN print "n'er") |
| ato_de_contricao | CONFIRMADA | V, VN, L |
| eterno_descanso | CONFIRMADA | V, VN, L (V/R layout is ours) |
| te_deum | CONFIRMADA | V (USA version), VN |
| louvores_divinos | CONFIRMADA | Catholic Culture, Diocese of Brooklyn |
| oracao_de_sao_francisco | CONFIRMADA | Loyola Press, Siena College, Aleteia. Text replaced (was the Liturgy Office variant with the "sadness/darkness" lines in another order) |
| ladainha_nossa_senhora | CONFIRMADA | Vatican (vatican.va/special/rosary), EWTN. Corrected: "Solace of migrants" (was "Comfort of migrants"), "Lord, have mercy." opening, "who takes away", closing prayer ("we, your servants ... obtain eternal joy"). The two sources differ on "Mother most admirable" (Vatican) vs "Mother admirable" (EWTN): Vatican form kept |
| o_maria_concebida | CONFIRMADA | EWTN novena (x2), Association of the Miraculous Medal: "recourse to you" (was "thee"; hozana.org has "thee", the medal inscription) |
| jesus_manso_e_humilde | CONFIRMADA | EWTN and Catholic Culture, Litany of the Sacred Heart versicle/response. The current USCCB litany uses "gentle ... touch our hearts", not used here |
| antes_da_refeicao | CONFIRMADA | catholic.org, archspm.org |
| eterno_pai, pela_sua_dolorosa, deus_santo | CONFIRMADA | VN, thedivinemercy.org (Marian Fathers). Check licence before commercial use |
| sao_miguel | UMA FONTE | Vatican News (identical). No two English publishers agree word for word: EWTN/hozana/simplycatholic use "thrust into hell" and "prowl about/throughout the world", Catholic Culture "be our defense ... by the divine power". Vatican text kept |
| comunhao_espiritual | UMA FONTE | Vatican News (identical). Diocese of Saint John (rcsj.org) is identical except it omits "I" in "and unite myself" |
| vinde_espirito_santo | UMA FONTE | EWTN (text replaced: "enkindle ... grant us in the same Spirit to be truly wise"). Opus Dei, Creighton, archspm print "you" forms and a different collect wording; no second identical copy found |
| sao_jose | UMA FONTE | National Catholic Register (text replaced; the previous text matched no source). Wikipedia carries the identical translation (not counted: not official). EWTN, Aleteia use other translations |
| depois_da_refeicao | UMA FONTE | catholic.org (text replaced). Catholic Book Publishing (archspm) has a modern "who live and reign forever" form |
| oracao_do_anjo_de_fatima | UMA FONTE | Sanctuary of Fatima (fatima.pt). EWTN differs only by omitting "of You". Text replaced: the previous "trust ... beg pardon" matched the Portuguese "espero" wrongly; the sanctuary says "hope" |
| oferecimento, agradecimento, consagracao_a_nossa_senhora, nossa_senhora_aparecida, oferecimento_do_dia, gracas_e_louvores, bendito | TRADUÇÃO NOSSA | Brazilian devotion or Brazilian wording; translated faithfully |
| oracao_ao_acordar, oracao_antes_do_trabalho, oracao_ao_sair_de_casa, oracao_da_noite, pedido_dos_dons, antes_da_missa, depois_da_comunhao, diante_do_santissimo, santo_antonio, sao_judas_tadeu, sao_bento, ao_santo_do_dia, antes_da_confissao, oracao_de_confianca, na_aflicao, pelos_falecidos, pela_familia, pelos_filhos_e_netos, pelos_doentes, pelos_idosos, pelo_papa_e_pela_igreja, pela_paz | TRADUÇÃO NOSSA | Original app texts (not fixed traditional prayers) |

Counts (traditional fixed prayers): CONFIRMADA 29 ids, UMA FONTE 6 ids, TRADUÇÃO NOSSA 7 Brazilian prayers plus 22 original app prayers.

Terço mysteries (titles) follow the Compendium names (V, VN: "The Annunciation", ... "The Coronation of Mary Queen of Heaven and Earth"), expanded descriptively like the Portuguese. Bible references use English style ("Lk 1:26-38").

## Divergences between sources

1. **Apostles' Creed.** V and VN: "He descended into hell; the third day he rose again... sits at the right hand... from thence he shall come... resurrection of the body". E: modern ICEL-style ("on the third day he rose again", "is seated", "from there he will come", "resurrection of the dead"). We follow V/VN (Vatican) and avoid the ICEL 2011 text for copyright reasons.
2. **Hail, Holy Queen.** V (UK): "Hail our life... To thee... thine eyes of mercy". V (US) and VN: "our life... To you do we cry... your eyes... thy womb". E: "To thee... vale of tears... Behold, O clement...". Chosen: "our life" (no extra "Hail"), "To thee", "valley of tears" (V/L/VN), "thine eyes" (V UK/L). Needs a decision from the owner if he prefers the US modern wording.
3. **Regina Caeli.** V gives a UK version (4 lines) and a US version (6 lines, equal to the Latin and the Portuguese). We use the US version.
4. **Glory Be.** E uses "Holy Ghost" (older); V/L/VN "Holy Spirit". We use "Holy Spirit".
5. **Fatima Prayer.** EWTN and Catholic Sun: "...lead all souls to heaven, especially those in most need of thy mercy." Catholic Culture uses "Your"; catholic.org differs more. Chosen: EWTN/Catholic Sun.
6. **Magnificat / Te Deum.** V gives UK and US versions; we use US (VN).

## Not used

- ICEL 2011 Missal texts (copyright). The Nicene Creed is not in the app.
- USCCB beyond Hail Mary and Our Father (blocked, HTTP 403).
