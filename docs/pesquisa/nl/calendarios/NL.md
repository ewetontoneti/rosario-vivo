# Calendário litúrgico dos Países Baixos (NL)

Fontes:
- Calendário nacional dos Países Baixos em holandês no gcatholic.org, anos 2026, 2027 e 2028
  (`https://gcatholic.org/calendar/2026/NL-nl`, `.../2027/NL-nl`, `.../2028/NL-nl`), que reproduz o
  calendário próprio aprovado para a Conferência dos Bispos dos Países Baixos (Nederlandse
  Bisschoppenconferentie, rkkerk.nl). Comparado dia a dia com o Calendário Romano Geral do app
  (`santoral.json`) por script (cópias e diferenças guardadas fora do repositório, no rascunho).
- Wikipedia, "National calendars of the General Roman Calendar" (seção Netherlands), para conferir
  os graus.

## Regras
| Regra | Valor | Observação |
|---|---|---|
| Epifania | domingo entre 2 e 8/1 (`"epifania": "domingo"`) | gcatholic 2026: Openbaring des Heren em 4/1 (domingo) |
| Ascensão | quinta-feira (`ascension_domingo: false`) | Hemelvaartsdag é feriado nacional |
| Corpus Christi | domingo (`corpus_domingo: true`) | gcatholic 2026: Sacramentsdag em 7/6 (domingo) |
| `quitar` | `louis_grignion_de_montfort_priest`, `peter_of_alcantara_priest` | 28/4 é Petrus Chanel (memória) nos Países Baixos; São Pedro de Alcântara é só do Brasil |

## Próprio (`NL.json`)
| Data | id | Nome (nl) | Grau | Cor | Leituras |
|---|---|---|---|---|---|
| 14/2 | cyril_..._methodius | Heilige Cyrillus, monnik, en Methodius, bisschop, patroons van Europa | festa | branco | próprias (Europa) |
| 28/4 | peter_chanel_priest | Heilige Petrus Chanel, priester en martelaar | memória | vermelho | do dia |
| 29/4 | catherine_of_siena_virgin | Heilige Catharina van Siena, ..., patrones van Europa | festa | branco | próprias |
| Páscoa+53 (quinta depois de Pentecostes) | our_lord_jesus_christ_the_eternal_high_priest | Onze Heer Jezus Christus, eeuwige Hogepriester | festa | branco | próprias |
| 14/6 | lidwina_of_schiedam_virgin | Heilige Lidwina van Schiedam, maagd | festa | branco | comum das virgens |
| 9/7 | martyrs_of_gorkum | Heilige Martelaren van Gorcum | festa | vermelho | comum dos mártires |
| 11/7 | benedict_of_nursia_abbot | Heilige Benedictus, abt, patroon van Europa | festa | branco | próprias |
| 23/7 | bridget_of_sweden_religious | Heilige Birgitta van Zweden, ..., patrones van Europa | festa | branco | próprias |
| 27/7 | titus_brandsma_priest_martyr | Heilige Titus Brandsma, priester en martelaar | memória | vermelho | do dia |
| 9/8 | teresa_benedicta_of_the_cross_stein_virgin | Heilige Teresia Benedicta van het Kruis (Edith Stein), ... | festa | vermelho | próprias |
| 6/11 | holy_preachers_of_the_faith_in_our_regions | Heilige Verkondigers van het geloof in onze streken | festa | branco | comum dos pastores (missionários) |
| 7/11 | willibrord_of_utrecht_bishop | Heilige Willibrord, bisschop, patroon van Nederland | solenidade | branco | comum dos pastores (missionários), com 2ª leitura |

As leituras próprias (só referências, no padrão da CNBB) estão em
`app/assets/conteudo/leituras_propias.nl.json`. Para os padroeiros da Europa foram usadas as mesmas
referências das festas no alemão (`leituras_propias.de.json`), que vêm do lecionário próprio dessas
festas. Lidwina, Gorkum, Verkondigers e Willibrord usam os comuns (não achamos lecionário próprio
holandês público; o título diz "gemeenschappelijke teksten").

## Sem fonte / decisões
- Santos diocesanos (Servatius em Roermond, Bonifatius em Utrecht/Haarlem, Ludger, Plechelmus...)
  ficam de fora: o app tem só o calendário nacional.
- Willibrord é solenidade no calendário de gcatholic (padroeiro principal dos Países Baixos); em 2027
  cai num domingo do Tempo Comum e prevalece sobre ele (teste em `labels_nl_test.dart`).
