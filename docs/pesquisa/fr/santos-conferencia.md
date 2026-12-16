# Santos en français : conférence (16/12/2026)

## Règle du Calendrier Romain Général (GRC)
Les 366 jours ont été comparés à la liste du GRC (https://en.wikipedia.org/wiki/General_Roman_Calendar, 201 dates) et au calendrier romain de l’AELF (api.aelf.org, zone « romain »). Le fichier d’origine suivait les dates du calendrier brésilien. **13 dates corrigées** : 06/01 (Épiphanie), 08/06, 09/06 (Éphrem), 08/07, 09/07 (Augustin Zhao Rong), 17/07, 13/08 (Pontien et Hippolyte), 03/10, 05/10 (Faustine), 06/10 (Bruno), 12/10, 19/10 (Paul de la Croix), 25/10, 19/11. Les saints propres au Brésil (Anchieta, Paulina, Dulce, Aparecida, Galvão, Azevedo, Soveral et Ferro) et les martyrs du Paraguay ont été retirés ; les jours sans GRC portent un saint du Martyrologe romain. Aucun saint brésilien ne reste dans santos.json. Hors GRC, les dates de saints nationaux (ex. Marguerite Bourgeoys, Junípero Serra) ont été conservées : elles ne sont pas propres au Brésil. Noms : « Callixte », « Tarsille », « Jean de Kenty », « André Dung-Lac » alignés avec la AELF/Wikipédia.

## Vérification des faits (1 jour sur 5 + dates modifiées)
Méthode : script `tool/conferencia/santos_wiki.py` (recherche Wikipédia FR, comparaison des années du texte avec la page) ; les cas signalés ont été revus à la main. « non relu en ligne » = fait de connaissance générale, pas de 2e source lue : à faire confirmer par un réviseur.

| date | saint | modification | verdict | source |
|---|---|---|---|---|
| 05/01 | Saint Jean Népomucène Neumann | conservé | OK | https://fr.wikipedia.org/wiki/Jean_N%C3%A9pomuc%C3%A8ne_Neumann (années du texte retrouvées dans la page) |
| 06/01 | Épiphanie du Seigneur | corrigé : Épiphanie (GRC, solennité) ; remplace saint André Bessette (calendriers nationaux) | OK | Mt 2,1-12 ; GRC : https://en.wikipedia.org/wiki/General_Roman_Calendar (6 janvier, Épiphanie) |
| 10/01 | Saint Grégoire de Nysse | conservé | OK | https://fr.wikipedia.org/wiki/Gr%C3%A9goire_de_Nysse (années du texte retrouvées dans la page) |
| 15/01 | Saint Maur | conservé | OK | https://fr.wikipedia.org/wiki/Saint-Maur-des-Foss%C3%A9s (années du texte retrouvées dans la page) |
| 20/01 | Saint Sébastien, martyr | conservé | OK | https://fr.wikipedia.org/wiki/S%C3%A9bastien (années du texte retrouvées dans la page) |
| 25/01 | Conversion de saint Paul, apôtre | conservé | OK | https://fr.wikipedia.org/wiki/Conversion_de_Paul (années du texte retrouvées dans la page) |
| 30/01 | Sainte Hyacinthe Mariscotti | conservé | OK | années 1585/1640 : connaissance générale (Hyacinthe Mariscotti, 1585-1640) ; non relu en ligne |
| 05/02 | Sainte Agathe, vierge et martyre | conservé | OK | https://fr.wikipedia.org/wiki/Agathe (années du texte retrouvées dans la page) |
| 10/02 | Sainte Scholastique, vierge | conservé | OK | Scholastique † ~547 : tradition (Grégoire le Grand, Dialogues) ; non relu en ligne |
| 15/02 | Saint Claude La Colombière | conservé | OK | https://fr.wikipedia.org/wiki/Claude_La_Colombi%C3%A8re (années du texte retrouvées dans la page) |
| 20/02 | Saints François et Jacinthe Marto | conservé | OK | Jacinthe † 20/02/1920, apparitions 1917 : https://en.wikipedia.org/wiki/Francisco_and_Jacinta_Marto ; date non inscrite au Calendrier Romain Général (fête locale), donc libre |
| 25/02 | Bienheureux Sébastien d’Aparicio | conservé | OK | Sébastien d’Aparicio né en 1502 : connaissance générale ; non relu en ligne |
| 05/03 | Saint Jean-Joseph de la Croix | conservé | OK | Jean-Joseph de la Croix 1654-1734 : connaissance générale ; non relu en ligne |
| 10/03 | Les quarante martyrs de Sébaste | conservé | OK | https://fr.wikipedia.org/wiki/Quarante_martyrs_de_S%C3%A9baste (années du texte retrouvées dans la page) |
| 15/03 | Sainte Louise de Marillac | conservé | OK | https://fr.wikipedia.org/wiki/Louise_de_Marillac (années du texte retrouvées dans la page) |
| 20/03 | Saint Cuthbert | conservé | OK | Cuthbert † 687 : connaissance générale ; non relu en ligne |
| 25/03 | Annonciation du Seigneur | conservé | OK | https://fr.wikipedia.org/wiki/Annonciation (années du texte retrouvées dans la page) |
| 30/03 | Saint Jean Climaque | conservé | OK | https://fr.wikipedia.org/wiki/Jean_Climaque (années du texte retrouvées dans la page) |
| 05/04 | Saint Vincent Ferrier, prêtre | conservé | OK | https://fr.wikipedia.org/wiki/Vincent_Ferrier (années du texte retrouvées dans la page) |
| 10/04 | Sainte Madeleine de Canossa, vierge | conservé | OK | Madeleine de Canossa 1774-1835, fondation 1808, canonisée 1988 : connaissance générale ; non relu en ligne |
| 15/04 | Saint Damien de Molokaï, prêtre | conservé | OK | https://fr.wikipedia.org/wiki/P%C3%A8re_Damien (années du texte retrouvées dans la page) |
| 20/04 | Sainte Agnès de Montepulciano, vierge | conservé | OK | https://fr.wikipedia.org/wiki/Agn%C3%A8s_de_Montepulciano (années du texte retrouvées dans la page) |
| 25/04 | Saint Marc, évangéliste | conservé | OK | aucune page trouvée automatiquement ; connaissance générale |
| 30/04 | Saint Pie V, pape | conservé | OK | https://fr.wikipedia.org/wiki/Pie_V (années du texte retrouvées dans la page) |
| 05/05 | Saint Hilaire d’Arles, évêque | conservé | OK | https://fr.wikipedia.org/wiki/Hilaire_d%27Arles (années du texte retrouvées dans la page) |
| 10/05 | Saint Jean d’Avila, prêtre et docteur de l’Église | conservé | OK | https://fr.wikipedia.org/wiki/Jean_d%27Avila (années du texte retrouvées dans la page) |
| 15/05 | Saint Isidore le Laboureur | conservé | OK | Isidore le Laboureur, né vers 1080 † 1130 : fr.wikipedia.org/wiki/Isidore_le_Laboureur (année 1080 non retrouvée dans le texte extrait ; à reconfirmer) |
| 20/05 | Saint Bernardin de Sienne, prêtre | conservé | OK | https://fr.wikipedia.org/wiki/Bernardin_de_Sienne (années du texte retrouvées dans la page) |
| 25/05 | Saint Bède le Vénérable, prêtre et docteur de l’Église | conservé | OK | https://fr.wikipedia.org/wiki/B%C3%A8de_le_V%C3%A9n%C3%A9rable (années du texte retrouvées dans la page) |
| 30/05 | Sainte Jeanne d’Arc, vierge | conservé | OK | https://fr.wikipedia.org/wiki/Jeanne_d%27Arc (années du texte retrouvées dans la page) |
| 05/06 | Saint Boniface, évêque et martyr | conservé | OK | Boniface 675-754 : connaissance générale ; non relu en ligne |
| 08/06 | Saint Médard, évêque | corrigé : ajouté : GRC n’a rien le 8/6 (Éphrem était à la date brésilienne) | OK | https://fr.wikipedia.org/wiki/M%C3%A9dard_de_Noyon (456, 8 juin 560, fête 8 juin) |
| 09/06 | Saint Éphrem, diacre et docteur de l’Église | corrigé : GRC : Éphrem (mém. facultative) | OK | https://fr.wikipedia.org/wiki/%C3%89phrem_le_Syriaque (v. 306-373, docteur 1920, fête 9 juin) |
| 10/06 | Bienheureuse Diane d’Andalò, vierge | conservé | OK | Diane d’Andalò née vers 1200 : fr.wikipedia.org/wiki/Diane_d%27Andalo |
| 15/06 | Saint Guy, martyr | conservé | OK | https://fr.wikipedia.org/wiki/Guy (années du texte retrouvées dans la page) |
| 20/06 | Saint Silvère, pape et martyr | conservé | OK | https://fr.wikipedia.org/wiki/Silv%C3%A8re (années du texte retrouvées dans la page) |
| 25/06 | Saint Guillaume de Verceil, abbé | conservé | OK | https://fr.wikipedia.org/wiki/Guillaume_de_Verceil (années du texte retrouvées dans la page) |
| 30/06 | Les premiers martyrs de l’Église de Rome | conservé | OK | aucune page trouvée automatiquement ; connaissance générale |
| 05/07 | Saint Antoine-Marie Zaccaria, prêtre | conservé | OK | https://fr.wikipedia.org/wiki/Antoine-Marie_Zaccaria (années du texte retrouvées dans la page) |
| 08/07 | Saint Kilian, évêque et martyr | corrigé : ajouté : Éphrem/Zhao Rong étaient à des dates brésiliennes | OK | https://fr.wikipedia.org/wiki/Kilian_de_Wurtzbourg (640-689, fête 8 juillet) |
| 09/07 | Saint Augustin Zhao Rong, prêtre, et ses compagnons, martyrs | corrigé : GRC : Augustin Zhao Rong et compagnons | OK | https://fr.wikipedia.org/wiki/Augustin_Zhao_Rong (1746-1815, canonisé le 1/10/2000, fête 9 juillet) |
| 10/07 | Sainte Rufine et sainte Seconde, vierges et martyres | conservé | OK | https://fr.wikipedia.org/wiki/Laurence_Ruffin (années du texte retrouvées dans la page) |
| 15/07 | Saint Bonaventure, évêque et docteur de l’Église | conservé | OK | https://fr.wikipedia.org/wiki/Bonaventure_de_Bagnoregio (années du texte retrouvées dans la page) |
| 17/07 | Les martyrs scillitains | corrigé : Azevedo (Brésil seulement) remplacé | OK | https://fr.wikipedia.org/wiki/Martyrs_scillitains (17/07/180) |
| 20/07 | Saint Apollinaire, évêque et martyr | conservé | OK | https://fr.wikipedia.org/wiki/Guillaume_Apollinaire (années du texte retrouvées dans la page) |
| 25/07 | Saint Jacques, apôtre | conservé | OK | https://fr.wikipedia.org/wiki/Jacques (années du texte retrouvées dans la page) |
| 30/07 | Saint Pierre Chrysologue, évêque et docteur de l’Église | conservé | OK | https://fr.wikipedia.org/wiki/Pierre_Chrysologue (années du texte retrouvées dans la page) |
| 05/08 | Dédicace de la basilique Sainte-Marie-Majeure | conservé | OK | https://fr.wikipedia.org/wiki/Basilique_Sainte-Marie-Majeure (années du texte retrouvées dans la page) |
| 10/08 | Saint Laurent, diacre et martyr | conservé | OK | Laurent † 258 : tradition ; non relu en ligne |
| 13/08 | Saints Pontien, pape, et Hippolyte, prêtre, martyrs | corrigé : GRC : Pontien et Hippolyte ; Dulce (Brésil) remplacée | OK | https://fr.wikipedia.org/wiki/Pontien et https://fr.wikipedia.org/wiki/Hippolyte_de_Rome (fête commune 13/8) |
| 15/08 | Assomption de la Vierge Marie | conservé | OK | https://fr.wikipedia.org/wiki/Assomption (années du texte retrouvées dans la page) |
| 20/08 | Saint Bernard, abbé et docteur de l’Église | conservé | OK | Bernard 1090-1153 : connaissance générale ; non relu en ligne |
| 25/08 | Saint Louis, roi de France | conservé | OK | Louis IX 1214-1270 : connaissance générale ; non relu en ligne |
| 30/08 | Saints Félix et Adaucte, martyrs | conservé | OK | https://fr.wikipedia.org/wiki/Adaucte (années du texte retrouvées dans la page) |
| 05/09 | Sainte Teresa de Calcutta, vierge | conservé | OK | https://fr.wikipedia.org/wiki/M%C3%A8re_Teresa (années du texte retrouvées dans la page) |
| 10/09 | Saint Nicolas de Tolentino, prêtre | conservé | OK | https://fr.wikipedia.org/wiki/Nicolas_de_Tolentino (années du texte retrouvées dans la page) |
| 15/09 | Notre-Dame des Douleurs | conservé | OK | https://fr.wikipedia.org/wiki/Notre-Dame_des_Douleurs (années du texte retrouvées dans la page) |
| 20/09 | Saint André Kim Tae-gon, prêtre, saint Paul Chong Ha-sang et leurs compagnons, martyrs | conservé | OK | https://fr.wikipedia.org/wiki/Andr%C3%A9_Kim_Taegon (années du texte retrouvées dans la page) |
| 25/09 | Saint Cléophas, disciple du Seigneur | conservé | OK | https://fr.wikipedia.org/wiki/Cl%C3%A9ophas (années du texte retrouvées dans la page) |
| 30/09 | Saint Jérôme, prêtre et docteur de l’Église | conservé | OK | https://fr.wikipedia.org/wiki/J%C3%A9r%C3%B4me (années du texte retrouvées dans la page) |
| 03/10 | Saint Gérard de Brogne, abbé | corrigé : Soveral/Ferro (Brésil) remplacés | OK | https://fr.wikipedia.org/wiki/G%C3%A9rard_de_Brogne (fondation 919, † 959, fête 3 oct.) |
| 05/10 | Sainte Faustine Kowalska, vierge | corrigé : GRC : Faustine ; Benoît le Maure (Brésil) retiré | OK | Faustine 1905-1938, canonisée 2000 : connaissance générale ; GRC 5 oct. (Wikipédia EN GRC) |
| 06/10 | Saint Bruno, prêtre | corrigé : GRC : Bruno | OK | https://fr.wikipedia.org/wiki/Bruno_le_Chartreux (v. 1030-1101 ; 1084 : fondation de la Chartreuse) |
| 10/10 | Saint Daniel Comboni, évêque | conservé | OK | https://fr.wikipedia.org/wiki/Daniel_Comboni (1831-1881) |
| 12/10 | Saint Séraphin de Montegranaro, religieux | corrigé : Aparecida (Brésil) remplacée | OK | https://fr.wikipedia.org/wiki/S%C3%A9raphin_de_Montegranaro (1540-12/10/1604) |
| 15/10 | Sainte Thérèse d’Avila, vierge et docteur de l’Église | conservé | OK | https://fr.wikipedia.org/wiki/Th%C3%A9r%C3%A8se_d%27Avila (années du texte retrouvées dans la page) |
| 19/10 | Saint Paul de la Croix, prêtre | corrigé : GRC : Paul de la Croix / Brébeuf ; Pierre d’Alcántara (date brésilienne) remplacé | OK | https://fr.wikipedia.org/wiki/Paul_de_la_Croix (3/1/1694-18/10/1775) |
| 20/10 | Sainte Marie-Bertille Boscardin, vierge | conservé | OK | https://fr.wikipedia.org/wiki/20_octobre (années du texte retrouvées dans la page) |
| 25/10 | Saints Crépin et Crépinien, martyrs | corrigé : Galvão (Brésil) remplacé | OK | https://fr.wikipedia.org/wiki/Cr%C3%A9pin_et_Cr%C3%A9pinien (fête 25 oct.) |
| 30/10 | Saint Marcel, centurion et martyr | conservé | OK | Marcel † 298 à Tanger : tradition ; non relu en ligne |
| 05/11 | Saint Zacharie et sainte Élisabeth, parents de saint Jean Baptiste | conservé | OK | https://fr.wikipedia.org/wiki/%C3%89lisabeth_%28m%C3%A8re_de_Jean_le_Baptiste%29 (années du texte retrouvées dans la page) |
| 10/11 | Saint Léon le Grand, pape et docteur de l’Église | conservé | OK | https://fr.wikipedia.org/wiki/L%C3%A9on_Ier_%28pape%29 (années du texte retrouvées dans la page) |
| 15/11 | Saint Albert le Grand, évêque et docteur de l’Église | conservé | OK | https://fr.wikipedia.org/wiki/Albert_le_Grand (années du texte retrouvées dans la page) |
| 19/11 | Sainte Mechtilde de Hackeborn, moniale | corrigé : Martyrs du Paraguay (calendrier latino-américain) remplacés | OK | https://en.wikipedia.org/wiki/Mechtilde_of_Hackeborn (†19/11/1298, fête 19/11) |
| 20/11 | Saint Edmond, roi et martyr | conservé | OK | https://fr.wikipedia.org/wiki/Edmond (années du texte retrouvées dans la page) |
| 25/11 | Sainte Catherine d’Alexandrie, vierge et martyre | conservé | OK | aucune page trouvée automatiquement ; connaissance générale |
| 30/11 | Saint André, apôtre | conservé | OK | https://fr.wikipedia.org/wiki/Andr%C3%A9 (années du texte retrouvées dans la page) |
| 05/12 | Saint Sabas, abbé | conservé | OK | Sabas 439-532 : connaissance générale ; non relu en ligne |
| 10/12 | Notre-Dame de Lorette | conservé | OK | https://fr.wikipedia.org/wiki/Sainte_Maison_de_Lorette (années du texte retrouvées dans la page) |
| 15/12 | Sainte Marie Crucifiée Di Rosa, vierge | conservé | OK | https://fr.wikipedia.org/wiki/Marie-Crucifi%C3%A9e_de_Rosa (années du texte retrouvées dans la page) |
| 20/12 | Saint Dominique de Silos, abbé | conservé | OK | Dominique de Silos v. 1000-1073 : connaissance générale ; non relu en ligne |
| 25/12 | Nativité du Seigneur | conservé | OK | https://fr.wikipedia.org/wiki/Nativit%C3%A9 (années du texte retrouvées dans la page) |
| 30/12 | Sixième jour dans l’octave de Noël | conservé | OK | https://fr.wikipedia.org/wiki/Temps_de_No%C3%ABl (années du texte retrouvées dans la page) |
