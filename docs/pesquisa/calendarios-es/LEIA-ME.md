# Calendários em espanhol: como foram feitos

- Base: santoral.json (Calendário Romano Geral + próprio do Brasil). O código tira os `brazilOnlyIds` de todo calendário que não é o do Brasil e devolve ao lugar do Geral o que o Brasil mudou (`grcRestore`: Efrém 9/6, Zhao Rong 9/7, Ponciano e Hipólito 13/8, Faustina 5/10, Carmo, Rosa de Lima e Guadalupe como facultativas).
- Cada país tem `app/assets/conteudo/calendarios/<pais>.json` (regras + próprio + quitar).
- Fonte principal: gcatholic.org (2026, 2027, 2028). Sites oficiais de conferências de bispos não puderam ser lidos pela ferramenta (bloqueio ou sem texto), então as 2ª fontes são calendários diocesanos e arquidiocesanos; ver cada arquivo.
- Limites conhecidos (não implementados): festa de Jesus Cristo Sumo e Eterno Sacerdote (quinta após Pentecostes) em MX, CO, ES e PE; Nossa Senhora do Vale (AR, móvel); Santa María en sábado.
