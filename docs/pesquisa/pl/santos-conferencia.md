# Santos (pl): conferência 16/12

Regra: cada MMDD tem o santo do Calendário Romano Geral onde o Brasil difere. Santos só do Brasil removidos; os ids antigos continuam em santoral_names.json (o calendário do pt os usa), mas não aparecem mais em santos.json.

## Datas alteradas pela regra

| Data | Antes (Brasil) | Agora | Veredito | Fonte |
|---|---|---|---|---|
| 0608 | Efrem | Medard, bispo (Vermand/Noyon, † c. 545) | OK (RM 8/6; ano 545 conforme New Advent/Catholic Encyclopedia) | Martyrologium Rzymskie; newadvent.org/cathen/10115b.htm |
| 0609 | Anchieta | Efrem, diácono e doutor (CR 9/6) | OK | Calendário Romano Geral |
| 0708 | Zhao Rong | Akwila i Pryskilla (Dz 18; Rz 16,3-4; 1 Kor 16,19) | OK (RM 8/7) | Bíblia; Martyrologium Rzymskie |
| 0709 | Paulina | Augustyn Zhao Rong e companheiros (CR 9/7) | OK | Calendário Romano Geral |
| 0717 | Azevedo | Męczennicy ze Scyllium (180, Cartago; Speratus) | OK; sem número de mártires (fontes divergem 6/12) | en.wikipedia Scillitan Martyrs; Acta Scillitanorum |
| 0812 | Chantal (+menção de Poncjan) | Chantal; menção removida | OK | CR |
| 0813 | Dulce | Poncjan e Hipolit (CR 13/8) | OK | Calendário Romano Geral |
| 1003 | Soveral/Ferro | Ewaldowie (c. 695, Colônia, Beda) | OK (fontes web não localizadas na busca; tradição de Beda, HE V,10) | Beda |
| 1012 | Aparecida | Wilfryd z Yorku († 709; Whitby 664; Fryzowie; Sussex) | OK; data da morte varia entre fontes (709/710) | catholic.org; encyclopedia.com; Butler |
| 1025 | Galvão | Kryspin i Kryspinian (Soissons, c. 286, tradição) | OK, marcado como tradição | RM 25/10 |
| 1119 | Roque González e companheiros | Mechtylda z Helfty († 19/11/1298) | OK | catholicculture.org (RM), Catholic Encyclopedia |

Cuidados: Poncjan e Hipolit com 0813 e Zhao Rong 0709 seguem o CR. 1009 (Newman) e 1020/1019 etc. não são do Brasil e foram mantidos.

## Verificação por amostra (a cada 5 dias, 0105 a 1230: 73 datas lidas)
Lidos todos os textos de 0105, 0110, ... 1230 contra conhecimento histórico e calendários (datas, lugares, anos). Correções feitas: 0628 "Pothinus" -> "Potyn"; 0926 "Síria" -> "no Oriente" (local do martírio de Cosme e Damião varia nas fontes); 0608 ano 560 -> 545. Nenhum outro erro de fato encontrado; fontes web só consultadas para as datas alteradas (limitação: sem acesso a brewiarz.pl, que bloqueia o robô).

## Nomes
Estilo harmonizado entre santos.json e santoral_names.json em 29 datas (apóstolos com minúscula, "Św. Jan Kanty" etc.). Nomes oficiais conferidos de memória do calendário da KEP, NÃO contra uma fonte baixada.

## Segunda rodada (16/12): nomes conferidos com fonte

Fonte: brewiarz.pl, "Czytelnia, Święci i błogosławieni" de cada dia (https://brewiarz.pl/czytelnia/swieci/MM-DD.php3; Martyrologium Rzymskie e calendário, © KEP/Pallottinum). Os 366 nomes de santos.json foram comparados por script com os títulos do dia; 269 batiam no nome; os que diferiam foram revistos à mão.

Corrigidos (santos.json e, onde o id existe, santoral_names.json): 0111 Teodozy; 0216 Juliana; 0224 Etelbert; 0302 Agnieszka z Pragi; 0306 Koleta Boylet (estava "Kolety", genitivo); 0414 Ludwina; 0417 Katarzyna Tekakwitha; 0418 Galdin; 0426 Klet; 0831 Rajmund Nonnat; 0907 Klodoald; 1127 Wirgiliusz; 1128 Jakub z Marchii; 1205 Saba Jerozolimski, prezbiter; 0516 Szymon Stock, zakonnik; títulos completados com a categoria oficial (biskup, dziewica, opat etc.) em 0105, 0110, 0112, 0114, 0118, 0119, 0201, 0209, 0219, 0305, 0312, 0315, 0704, 0816, 0818, 1013; título mariano oficial "Najświętsza Maryja Panna ..." em 0211, 0513, 0716, 0915, 1007, 1210, 1212.

**Não tratado (calendário próprio da Polônia):** a KEP tem dias próprios que diferem do Calendário Romano Geral usado no santos.json: 3/5 NMP Królowa Polski (uroczystość), 8/5 św. Stanisław, 23/4 św. Wojciech, 26/8 NMP Częstochowska, 27/1 bł. Jerzy Matulewicz, 18/9 św. Stanisław Kostka, 13/11 pierwsi męczennicy Polski, 18/11 bł. Karolina Kózkówna, 24/7 św. Kinga, 14/10? etc. Decisão do dono: trocar o santo desses dias pelo calendário polonês ou não.
