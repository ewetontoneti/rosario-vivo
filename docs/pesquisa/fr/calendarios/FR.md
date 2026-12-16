# Calendário litúrgico: França (FR)

Fonte oficial lida: Ordo das conferências francófonas (ver «Conferência» abaixo).

Data de acesso: 16/12/2026. Só fatos (data, grau, cor, nome); nenhum texto de lecionário. Nomes no JSON em francês (campo `nombre`).

## Fontes

- https://gcatholic.org/calendar/2027/FR-fr (e 2026, 2028)
- https://api.aelf.org/v1/informations/2027-05-30/france (AELF, zona romain)

## Regras adotadas

Epifania no domingo de 2 a 8/1; Ascensão na quinta-feira; Corpus Christi no domingo; Imaculada em 8/12 (se for domingo do Advento, vai para 9/12, regra geral).

## Leituras próprias

Só solenidades e festas nacionais têm leitura em `leituras_propias.fr.json`; onde não achei lecionário nacional foi usado o Comum do Missal (marcado «commune»). Memórias usam a leitura do dia.

- (nenhuma)

## Próprio nacional no JSON (10 entradas)

- 03/01 genevieve_virgin: Sainte Geneviève, vierge (facultativa, white)
- 15/01 remigius_of_reims_bishop: Saint Remi de Reims, évêque (facultativa, white)
- 18/02 bernadette_soubirous_virgin: Sainte Bernadette Soubirous, vierge (facultativa, white)
- 19/05 yves_of_kermartin_priest: Saint Yves de Kermartin, prêtre (facultativa, white)
- 30/05 joan_of_arc_virgin: Sainte Jeanne d’Arc, vierge (memória, white)
- 02/06 pothinus_blandina_and_companions_martyrs: Saint Pothin, évêque, Sainte Blandine, vierge, et leurs compagnons, martyrs (facultativa, red)
- 04/06 clotilde_queen: Sainte Clotilde (facultativa, white)
- 26/08 caesarius_of_arles_bishop: Saint Césaire d’Arles, évêque (facultativa, white)
- 30/08 jeanne_jugan_virgin: Sainte Jeanne Jugan, vierge (facultativa, white)
- 19/09 our_lady_of_la_salette: Notre-Dame de La Salette (facultativa, white)

## Omissões, divergências e dúvidas

- Rede: regras e propre tirados do gcatholic (2026, 2027, 2028). O AELF (api.aelf.org, zona romain) concorda com Epifania/Corpus no domingo e Ascensão na quinta em 2027, mas não expõe o propre nacional.
- Joana d'Arc (30/5): o gcatholic dá memória obrigatória; a ficha provisória anterior dizia facultativa. Manter obrigatória até conferir com o diretório da CEF.
- Bernadette (18/2): o gcatholic a mostra como comemoração facultativa; tratada como memória facultativa.
- Omitido: Santa Teresinha (1/10), São Martinho (11/11) e São Dionísio (9/10): já estão no Calendário Geral com o mesmo grau.

## Conferência (16/12/2026)

**Fonte oficial lida**: «Ordo 2025/2026» e «Ordo 2026/2027», «Calendrier romain général et calendriers nationaux des pays francophones» (liturgie.catholique.fr, Commission liturgique francophone): https://liturgie.catholique.fr/wp-content/uploads/sites/11/2026/02/33-ORDO-2025-2026-ANNEE-A.pdf e https://liturgie.catholique.fr/wp-content/uploads/sites/11/2026/02/34-ORDO-2026-2027-ANNEE-B.pdf (acesso 16/12/2026). Nota do ordo: Epifania no domingo e Santíssimo Sacramento no 2º domingo depois de Pentecostes «na França e na maioria dos países francófonos»; santos sem leituras próprias usam o Comum (o ordo não lista leituras próprias de santos).
- API AELF (zona france, informations/messes), 16/12/2026: Jeanne d'Arc 30/5 = Mémoire (obrigatória); São Luís 25/8 = Mémoire (obrigatória); Genoveva, Remi, Yves, Pothin, Clotilde, Césaire, La Salette, Louise de Marillac 9/5 = facultativas. AELF não lista Jeanne Jugan (30/8): removida.
- Corrigido: São Luís virou memória obrigatória; incluída Santa Louise de Marillac (9/5, facultativa); removida Jeanne Jugan; Nossa Senhora de Guadalupe passa a facultativa (no Geral é facultativa; o santoral-base a traz como festa).
- Jeanne d'Arc: dúvida resolvida, memória obrigatória (ordo + AELF). AELF só devolve a leitura do dia (férial); sem leituras próprias, mantém-se o Comum.
