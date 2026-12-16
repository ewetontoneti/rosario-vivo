# Calendário litúrgico de Portugal (PT)

Pesquisa de 16/12/2026. Só fatos de calendário (data, grau, cor, nome). Nenhum texto de leitura ou de site foi copiado.

## Regras

- **Epifania:** domingo (não é feriado desde 2012). 2026: 4/jan; 2027: 3/jan; 2028: 2/jan. [G26][G27][G28][Obs]
- **Ascensão:** domingo (7.º domingo da Páscoa). 2026: 17/mai; 2027: 9/mai; 2028: 28/mai. [G26][G27][G28][Obs]
- **Santíssimo Corpo e Sangue de Cristo:** fica na quinta-feira (2026: 4/jun; 2027: 27/mai; 2028: 15/jun), grau de solenidade. [G26][G27][G28]
- **Pentecostes e Sagrado Coração:** nas datas normais (Sagrado Coração: sexta-feira, 2026: 12/jun; 2028: 23/jun).
- **Batismo do Senhor:** domingo depois da Epifania, grau de festa ("Baptismo do Senhor" na grafia das fontes). [G26][G27]
- **Sagrada Família:** domingo na oitava do Natal (2026: 27/dez; 2028: 31/dez), festa. [G26][G28]
- **Cristo Rei:** último domingo antes do Advento (2026: 22/nov; 2028: 26/nov).
- **Assunção (15/ago), Imaculada Conceição (8/dez), Todos os Santos (1/nov), Natal, Santa Maria Mãe de Deus (1/jan):** solenidades nas datas fixas, também feriados civis.
- Solenidades que caem no Advento/Quaresma e outras regras gerais seguem o Calendário Romano Geral.

## Próprio nacional (além do Calendário Romano Geral)

Grau: S solenidade, F festa, M memória obrigatória, m memória facultativa, m* comemoração facultativa. Cor pela regra do Missal (mártir = vermelho; os demais = branco); a cor não vem das fontes.

| Data | Grau | Cor | Nome |
|---|---|---|---|
| 10/jan | m | branco | Beato Gonçalo de Amarante, presbítero |
| 4/fev | M | vermelho | São João de Brito, presbítero e mártir |
| 7/fev | F | vermelho | Cinco Chagas do Senhor |
| 18/fev | M (m* na Quaresma) | branco | São Teotónio, presbítero |
| 20/fev | m* | branco | Santos Francisco e Jacinta Marto |
| 12/mai | m | branco | Beata Joana de Portugal, virgem |
| 13/mai | F | branco | Nossa Senhora de Fátima |
| 10/jun | M | branco | Santo Anjo da Guarda de Portugal |
| 13/jun | F | branco | Santo António de Lisboa, presbítero e doutor da Igreja |
| 20/jun | m | branco | Beatas Sancha, Mafalda e Teresa |
| 4/jul | M | branco | Santa Isabel de Portugal |
| 17/jul | M | vermelho | Beatos Inácio de Azevedo e companheiros, mártires |
| 18/jul | M | branco | São Bartolomeu dos Mártires, bispo |
| 17/ago | M | branco | Santa Beatriz da Silva, virgem |
| 27/out | m | branco | Beato Gonçalo de Lagos, presbítero |
| 6/nov | M | branco | São Nuno de Santa Maria, religioso |
| 1/dez | m | branco | Beata Maria Clara do Menino Jesus, virgem |
| 5/dez | M | branco | Santos Frutuoso, Martinho de Dume e Geraldo, bispos |

Pontos de atenção:
- Santo António (13/jun): festa em 2026 e 2028 [G26][G28]; em 2027 cai em domingo (não aparece). Em Lisboa é solenidade local (calendário diocesano, não conferido).
- Rangos que mudam com o ano em G27/G28: Teotónio (M em 2028, m* em 2027, pela Quaresma).
- São Vicente (22/jan) fica m, igual ao Calendário Geral. Cirilo e Metódio (14/fev) é festa na Europa e, nesta lista, entra como no geral (m no Brasil).
- Wikipedia (W) tem Portugal ainda com São Bento 11/jul e Santa Brígida 23/jul como festa (padroeiros da Europa) e Santa Teresa Benedita 9/ago como festa; o Calendário Geral atual dá esses três como festa (F). O app deve seguir o Calendário Geral, conferido com o "Ordo" do ano.

## Fontes (2 por regra e por item)

- [G26] https://gcatholic.org/calendar/2026/PT-pt
- [G27] https://gcatholic.org/calendar/2027/PT-pt
- [G28] https://gcatholic.org/calendar/2028/PT-pt
- [W] https://en.wikipedia.org/wiki/National_calendars_of_the_Roman_Rite (seção Portugal; tabela antiga, precisa de citações)
- [Obs] https://observador.pt/opiniao/reposicao-dos-feriados-religiosos/ (Epifania e Ascensão passaram ao domingo depois de 2012)
- [Lit] Secretariado Nacional de Liturgia, textos do santoral: https://liturgia.pt/oracaouniversal/ferial/07UnivFerialSNLSantoral.pdf (só confirma o santoral de janeiro)
- [CEP] Missal Romano, 3.ª edição portuguesa (aprovada pela CEP em 14/11/2019, confirmada pelo Papa em 8/1/2021, em vigor desde 14/4/2021): https://rr.pt/noticia/religiao/2022/04/01/liturgia-conferencia-episcopal-apresentou-ao-papa-nova-traducao-do-missal-romano-em-portugues/278656/

## Pendente

- O site da Conferência Episcopal Portuguesa e o "Ordo" impresso não puderam ser abertos; as datas e graus acima vêm de 3 anos do mesmo agregador (gcatholic) mais a tabela da Wikipedia (2 origens parcialmente independentes). Conferir com o Ordo do ano antes de publicar.

## Passado para o JSON (calendarios/PT.json)

Próprio no JSON (18 entradas, nomes em português de Portugal): todas as da tabela acima. Fátima 13/5 e Santo António 13/6 como festa; Inácio de Azevedo 17/7 mantido como próprio de Portugal (mesmo id do Brasil, que o motor tira do Brasil e devolve aqui). Teotónio: memória (a comemoração facultativa da Quaresma não é modelada). Leituras: PT.our_lady_of_fatima e PT.anthony_of_padua_priest (común do Missal), PT.five_wounds_of_the_lord (referências prováveis, por confirmar).
