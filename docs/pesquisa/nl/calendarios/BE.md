# Bélgica em holandês (Flandres): `BE.nl.names.json`

O calendário da Bélgica (`BE.json`, regras e próprio) já existia para o francês e **não foi mudado**.
Com o app em holandês e o calendário BE, o app usa as mesmas regras e só troca os nomes do próprio
belga pelos de `BE.nl.names.json` (como `CH.de.names.json`). O teste
`labels_nl_test.dart` confere que com o app em francês os nomes continuam em francês.

Fonte dos nomes: calendário belga em holandês do gcatholic.org (`https://gcatholic.org/calendar/2026/BE-nl`
e `.../2027/BE-nl`), conferido com o nome usado em kerknet.be.

| id | Nome em holandês |
|---|---|
| amand_of_maastricht_bishop | Heilige Amandus van Maastricht, bisschop |
| paul_miki_and_companions_martyrs | Heilige Paulus Miki en gezellen, martelaren |
| damien_de_veuster_priest | Heilige Damiaan de Veuster, priester |
| edward_poppe_priest | Zalige Edward Poppe, priester |
| juliana_of_mont_cornillon_virgin | Heilige Juliana van Cornillon, maagd |
| mary_mediatrix_of_all_graces | Maria, Moeder en Middelares van genade |
| hubert_of_liege_bishop | Heilige Hubertus van Luik, bisschop |
| john_berchmans_religious | Heilige Johannes Berchmans, kloosterling |
| lambert_of_maastricht_bishop | Heilige Lambertus van Maastricht, bisschop en martelaar |
| our_lady_of_guadalupe | Onze Lieve Vrouw van Guadalupe |

Os santos do dia (`assets/conteudo/nl/santos.json`) têm cartões `BE.<id>` para os próprios belgas.

Uso flamengo diferente do holandês dos Países Baixos: os textos do app servem para os dois (o
lecionário e o Onze Vader são comuns desde 2016). A Ave-Maria flamenga tradicional ("Gezegend zijt gij
boven alle vrouwen") difere da dos Países Baixos; o app usa a forma neerlandesa (ver `oracoes-nl.md`).
