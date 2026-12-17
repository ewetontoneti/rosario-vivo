# Calendário litúrgico: Luxemburgo (LU)

Fonte oficial lida: Ordo das conferências francófonas (ver «Conferência» abaixo).

Data de acesso: 16/12/2026. Só fatos (data, grau, cor, nome); nenhum texto de lecionário. Nomes no JSON em francês (campo `nombre`).

## Fontes

- https://gcatholic.org/calendar/2027/LU-fr (e 2026, 2028)

## Regras adotadas

Epifania em 6/1; Ascensão na quinta; Corpus Christi no domingo.

## Leituras próprias

Só solenidades e festas nacionais têm leitura em `leituras_propias.fr.json`; onde não achei lecionário nacional foi usado o Comum do Missal (marcado «commune»). Memórias usam a leitura do dia.

- LU.willibrord_of_utrecht_bishop: commune (missionnaires)

## Próprio nacional no JSON (6 entradas, só o que o Ordo oficial traz)

Regra do controlador (17/12/2026): o Luxemburgo segue **somente** o Ordo oficial das conferências francófonas.

- 03/01 irmina_of_trier_abbess: Sainte Irmine de Trèves, religieuse (facultativa, white)
- móvel (Páscoa+27) mary_consoler_of_the_afflicted: La Bienheureuse Vierge Marie, Consolatrice des Affligés (solenidade, white), sábado depois do 4º domingo da Páscoa. Leituras: referências em `leituras_propias.fr.json`, `LU.mary_consoler_of_the_afflicted` (Is 66,10-14c; Lc 1,46-55; Jn 19,25-27: Comum de Nossa Senhora, a confirmar com o Direktorium da arquidiocese).
- 13/07 henry_ii_emperor: Saint Henri et Sainte Cunégonde (memória, white)
- 18/09 lambert_of_maastricht_bishop: Saint Lambert de Maastricht, évêque et martyr (facultativa, red)
- 03/11 hubert_of_liege_bishop: Saint Hubert de Liège, évêque (facultativa, white)
- 07/11 willibrord_of_utrecht_bishop: Saint Willibrord, évêque (festa, white; patrono secundário) clave LU.willibrord_of_utrecht_bishop (commune des missionnaires)

## Removido em 17/12/2026 e por quê

Removidas **46 entradas** que o Ordo não traz e que só vinham do gcatholic (calendário regional de língua alemã):
- 5 que sobrescreviam o Calendário Romano Geral com datas/graus que a Igreja francófona não usa: São Matias (24/2, geral 14/5), Visitação (2/7, geral 31/5), Santa Isabel da Hungria (19/11, geral 17/11), Santa Gertrudes (17/11, geral 16/11), São Pedro Canísio (27/4, geral 21/12; volta ao 21/12). Só recolocar se o Direktorium de Luxemburgo confirmar.
- 40 santos de língua alemã facultativos não confirmados (Valentim da Récia, Severino, Meinrad, Henrique Suso, Rabano Mauro, Valburga, Leão IX, Conrado de Parzham, Floriano, Godeardo, João Nepomuceno, Hermano José, Vito, Beno, Ema, Oto, Ulrico, Willibaldo, Kilian, Canuto/Érico/Olavo, Margarida, Cristóvão, Schetzel, Paulino, Rupert e Virgílio, Maurício, Nicolau de Flüe, Lioba, Galo, Wendelin, Úrsula, Wolfgang, Pirmínio, Leonardo, Leopoldo, Conrado e Gebardo, Lúcio, Bárbara, Anno, Odília).
- 1 redundante: Nossa Senhora de Guadalupe 12/12 (já está no Geral, mesma data e grau).
Os nomes pt/es/en dessas entradas foram retirados dos arquivos de nomes (e o ajuste de «Colónia» para pt-PT deixou de existir).

## Omissões, divergências e dúvidas

- Não codificados: Nossa Senhora Consoladora aparece acima; faltam Jesus Cristo Sumo e Eterno Sacerdote (quinta depois de Pentecostes; grau não informado no Ordo), Dedicação da catedral (29/8, fixa; solenidade na catedral), Santa Clara (11/8) e Martírio de São João Batista (movido ao domingo seguinte quando coincide).
- Omitida a mudança de grau de Santa Inês, Santa Clara e Santa Luzia (não confirmada).
- Colisão rara: a Consolatrice cai em 25/4 quando a Páscoa é 29/3 (ex.: 2037) e vence São Marcos (festa); liturgicamente correto.

## Conferência (16/12/2026)

**Fonte oficial lida**: «Ordo 2025/2026» e «Ordo 2026/2027», «Calendrier romain général et calendriers nationaux des pays francophones» (liturgie.catholique.fr, Commission liturgique francophone): https://liturgie.catholique.fr/wp-content/uploads/sites/11/2026/02/33-ORDO-2025-2026-ANNEE-A.pdf e https://liturgie.catholique.fr/wp-content/uploads/sites/11/2026/02/34-ORDO-2026-2027-ANNEE-B.pdf (acesso 16/12/2026). Nota do ordo: Epifania no domingo e Santíssimo Sacramento no 2º domingo depois de Pentecostes «na França e na maioria dos países francófonos»; santos sem leituras próprias usam o Comum (o ordo não lista leituras próprias de santos).
- Ordo: São Henrique e Santa Cunegunda 13/7 sem «ou bien»: memória obrigatória (corrigido). Willibrord 7/11 (patrono secundário), Hubert 3/11 e Lambert 18/9 (facultativas), Irmine 3/1 conferidos. Dedicação da catedral: último sábado de agosto (28/8/2027, 29/8/2026); martírio de São João Batista passa ao domingo seguinte quando coincide: móvel, não codificado. Sábado depois do 4º domingo da Páscoa (Consoladora) e quinta depois de Pentecostes (Sumo Sacerdote): conferidos, não codificados.
- Santos alemães de textos curtos (LU): facts conferidos nas fontes gerais; nenhum listado pelo ordo além dos acima.

## Revisão de 17/12/2026 (Consolatrice, M8)

**Achado**: a padroeira principal do Grão-Ducado, Nossa Senhora Consoladora dos Aflitos (Notre-Dame de Luxembourg), é **solenidade** (branco) no **sábado depois do 4º domingo da Páscoa**, não no 5º domingo (o 5º domingo é o fim da Octave). Datas: 2/5/2026, 24/4/2027, 13/5/2028. Codificada em `LU.json` como festa móvel (`"pascua": 27`, dias depois da Páscoa; campo novo do carregador `rules_loader.dart`).

Fontes (2 oficiais concordam):
1. Ordo 2025/2026 (sábado 2/5/2026): «Au Luxembourg, Blanc : LA BIENHEUREUSE VIERGE MARIE CONSOLATRICE DES AFFLIGÉS», Mémoire/Fête/Solennité; e Ordo 2026/2027, abril de 2027 (sábado 24/4/2027): «Au Luxembourg, Blanc : Samedi après le 4e dimanche de Pâques : LA BIENHEUREUSE VIERGE MARIE CONSOLATRICE DES AFFLIGÉS … Solennité». https://liturgie.catholique.fr/wp-content/uploads/sites/11/2026/02/33-ORDO-2025-2026-ANNEE-A.pdf e .../34-ORDO-2026-2027-ANNEE-B.pdf (e https://liturgie.catholique.fr/wp-content/uploads/sites/11/2025/11/AVRIL-2027.pdf)
2. Programa da Octave 2026 da arquidiocese: «Samedi le 2 mai 2026 (Solennité de la Consolatrice des Affligés)»; Octave de 25/4 a 10/5/2026 (do 3º ao 5º domingo da Páscoa). https://www.cathol.lu/fileadmin/user_upload/DOCUMENTS/Oktav-Programm/Programme_OCTAVE_FR._2026_pdf.pdf (alemão: .../Programm_OKTAV_DE._2026_pdf.pdf)
- Contexto: a Octave existe desde 1624; a Virgem é padroeira da cidade (1666) e da província (1678). https://archives.cathol.lu/grouss-evenementer-evenements-phares/muttergottesoktav-octave-notre-dame/the-origins-of-the-octave-of-the-mother-of-god-in-luxembourg.html
- O gcatholic (LU-fr) mostra a solenidade em 12/6/2027: está errado (contradiz o Ordo e a arquidiocese). Não usar.

**O resto do LU.json**: o Ordo (fonte oficial francófona) lista, para o Luxemburgo, apenas: Irmine 3/1 (facultativa), Consolatrice (acima), Jesus Cristo Sumo e Eterno Sacerdote (quinta depois de Pentecostes; grau não informado), Henrique e Cunegundes 13/7 (memória), Santa Clara 11/8 (referida «Au Luxembourg»), Dedicação da Catedral 29/8 (festa; solenidade na catedral), Martírio de S. João Batista (movido para o domingo quando coincide), Lamberto 18/9 e Huberto 3/11 (facultativas), Willibrord 7/11 (festa, patrono secundário). Irmine, Henrique e Cunegundes, Lamberto, Huberto e Willibrord já estavam no JSON. Os santos de língua alemã: Valentim da Récia, Floriano, Conrado de Parzham, etc.) vêm só do gcatholic; **não** aparecem no Ordo e **não puderam ser confirmadas** em fonte oficial (o Direktorium da arquidiocese não está online). Mantidas por serem memórias facultativas sem risco, mas continuam como «não confirmadas»; se o Direktorium for obtido, conferir ou remover. Pendentes (não codificados): Sumo Sacerdote (grau a confirmar), Dedicação da catedral (29/8, fixa; solenidade na catedral), Santa Clara e S. João Batista (regras locais).
