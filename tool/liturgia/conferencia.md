# Conferência das referências das leituras

Gerado por `tool/liturgia/leituras.py`. Compara livro, capítulo e 1º
versículo de cada leitura com duas fontes: a liturgia diária
brasileira (referências da CNBB por data, mapeadas para a chave pelo
calendário do app) e a LiturgicalCalendarAPI (inglês). Só as
referências; o texto nunca é guardado.

- Dias na tabela: 769
- Conferem com a liturgia brasileira: 677
- Conferem com a LiturgicalCalendarAPI: 679
- Conferidos (ao menos uma fonte confere, nenhuma diverge sem decisão): 737
- Divergências decididas (motivo em `correcoes.json`): 21
- Divergências sem decisão: 0
- Sem 2ª fonte: 11
- Referências malformadas: 0

## Divergências sem decisão


## Divergências decididas

- `1102`: **Fica. Finados tem três formulários de missa e o Lecionário deixa escolher; a CNBB de 2025 lista as leituras da tabela entre as opções (a de 2024 mostrou outro formulário).** — Brasil 2024-11-02 (Comemoração de Todos os Fiéis Defuntos): salmo: `Sl 22(23),1-3.4.5.6 (R. 1 ou 4a)` × `Sl 26`; 2a: `1Cor 15,20-24a.25-28` × `Rm 5, 5-11`; evangelho: `Lc 12,35-40` × `Jo 6, 37-40`
- `1224.day`: **Fica. Na manhã de 24/12 é a missa do Advento (Lc 1,67-79), como no Vatican News de 24/12/2024 e no gcatholic ("Féria do Advento, 24 de dezembro"); a página da CNBB do dia 24 mostra a Missa da Noite do Natal.** — Brasil 2024-12-24 (Natal do Senhor (Missa da Noite)): 1a: `2Sm 7,1-5.8b-12.14a.16a` × `Is 9, 1-6`; salmo: `Sl 88(89),2-3.4-5.27.29 (R. 2a)` × `Sl 95(96)`; evangelho: `Lc 1,67-79` × `Lc 2, 1-14` / Brasil 2025-12-24 (Natal do Senhor (Missa da Noite)): 1a: `2Sm 7,1-5.8b-12.14a.16a` × `Is 9, 1-6`; salmo: `Sl 88(89),2-3.4-5.27.29 (R. 2a)` × `Sl 95(96)`; evangelho: `Lc 1,67-79` × `Lc 2, 1-14`
- `advent.week3.4`: **Fica. Mesma perícope: o Lecionário brasileiro começa em Lc 7,19; a edição inglesa conta a introdução (18b). Dia não caiu nos anos consultados (17/12 em diante passa à série própria).** — LiturgicalCalendarAPI: evangelho: `Lc 7,19-23` × `Luke 7:18b-23`
- `baptism.b`: **Fica. As leituras do ano A (Is 42; At 10) valem em todos os anos; Vatican News de 08/01/2024 traz Is 42,1-4.6-7, At 10,34-38 e Mc 1,7-11, como a tabela. A página da CNBB desse dia trouxe as leituras do dia de semana (erro da fonte).** — LiturgicalCalendarAPI: 1a: `Is 42,1-4.6-7` × `Isaiah 55:1-11`; salmo: `Sl 28(29),1a.2.3ac-4.3b.9b-10 (R. 11b)` × `Isaiah 12:2-3, 4bcd, 5-6`; 2a: `At 10,34-38` × `1 John 5:1-9` / Brasil 2024-01-08 (Batismo do Senhor, Festa): 1a: `Is 42,1-4.6-7` × `1Jo 4, 11-18`; salmo: `Sl 28(29),1a.2.3ac-4.3b.9b-10 (R. 11b)` × `Sl 71(72)`; evangelho: `Mc 1,7-11` × `Mc 6, 45-52`
- `easter.week0.7.b`: **Fica. Ano B: Evangelho Mc 16,1-7; a página da CNBB de 2024 trouxe Lc 24,1-12, que é do ano C (erro da fonte). A 2ª leitura da tabela é a Epístola (Rm 6,3-11); Gn 22 é a 2ª das leituras do Antigo Testamento.** — LiturgicalCalendarAPI: 2a: `Rm 6,3-11` × `Genesis 22:1-18 | Genesis 22:1-2, 9a, 10-13, 15-18` / Brasil 2024-03-30 (Sábado Santo - Vigília Pascal): evangelho: `Mc 16,1-7` × `Lc 24, 1-12`
- `easter.week7.3`: **Fica. Terça da 7ª semana da Páscoa: Sl 67(68). A CNBB de 2025 trouxe "Sl 83" (erro da fonte); 1ª leitura e Evangelho conferem com o Vatican News de 03/06/2025.** — Brasil 2025-06-03 (São Carlos Lwanga e companheiros mártires, Memória): salmo: `Sl 67(68),10-11.20-21 (R 33a)` × `Sl 83`
- `holyFamily.a`: **Fica. Ano A: Mt 2,13-15.19-23, como no Vatican News de 28/12/2025; a página da CNBB trouxe Lc 2,41-52 (do ano C). Eclo 3 com numeração da Vulgata (gr. 2-6.12-14), igual à inglesa.** — LiturgicalCalendarAPI: 1a: `Eclo 3,3-7.14-17a (gr.2-6.12-14)` × `Sirach 3:2-6, 12-14` / Brasil 2025-12-28 (Sagrada Família de Jesus, Maria e José, Festa): evangelho: `Mt 2,13-15.19-23` × `Lc 2, 41-52`
- `holyFamily.b`: **Fica. As leituras do ano A (Eclo 3; Cl 3) valem em todos os anos; Vatican News de 31/12/2023: Cl 3,12-21 e Lc 2,22-40, como a tabela.** — LiturgicalCalendarAPI: 1a: `Eclo 3,3-7.14-17a` × `Genesis 15:1-6; 21:1-3`; salmo: `Sl 127(128),1-2.3.4-5 (R. cf.1)` × `Psalm 105:1b-2, 3-4, 5-6, 8-9`; 2a: `Cl 3,12-21` × `Hebrews 11:8, 11-12, 17-19`
- `lent.week5.2`: **Fica. Jo 8,1-11 nos anos A e B; só no ano C Jo 8,12-20 (lent.week5.2.c). Vatican News: 18/03/2024 e 23/03/2026 Jo 8,1-11, 07/04/2025 Jo 8,12-20. A CNBB de 2026 trouxe Jo 8,12-20 (erro da fonte).** — Brasil 2026-03-23 (2ª feira da 5ª Semana da Quaresma): evangelho: `Jo 8,1-11` × `Jo 8, 12-20`
- `lent.week5.6`: **Fica. A página da CNBB de 22/03/2024 trouxe a Conversão de São Paulo (erro da fonte); Vatican News do mesmo dia: Jr 20,10-13 e Jo 10,31-42, como a tabela.** — Brasil 2024-03-22 (Conversão de São Paulo, Apóstolo, Festa): 1a: `Jr 20,10-13` × `At 9, 1-22`; salmo: `Sl 17(18),2-3a.3bc-4.5-6.7 (R. cf. 7)` × `Sl 116(117)`; evangelho: `Jo 10,31-42` × `Mc 16, 15-18`
- `lent.week6.1.c`: **Fica. A fonte só listou a procissão (Lc 19,28-40) e uma Paixão de Marcos; a Paixão do ano C é de Lucas (Lc 22,14-23,56, breve Lc 23,1-49). Vatican News de 13/04/2025 confere a 1ª e a 2ª leitura.** — Brasil 2025-04-13 (Domingo de Ramos da Paixão do Senhor): evangelho: `Lc 22,14-23,56` × `Lc 19, 28-40 (Entrada em Jerusalém) | Mc 15, 1-39 (Paixão do Senhor)`
- `ordinary.week19.4.even`: **Fica. Ano par: Ez 9,1-7;10,18-22 (Vatican News 14/08/2024); a CNBB trouxe Dt 34, do ano ímpar (erro da fonte).** — Brasil 2024-08-14 (São Maximiliano Maria Kolbe, Presbítero e Mártir, Memória): 1a: `Ez 9,1-7; 10,18-22` × `Dt 34, 1-12`; salmo: `Sl 112(113),1-2. 3-4. 5-6 (R. 4b)` × `Sl 65`
- `ordinary.week2.2.odd`: **Fica. 20/01/2025 São Sebastião é memória facultativa; Vatican News do dia: Hb 5,1-10 e Mc 2,18-22, como a tabela. A página da CNBB misturou leituras de outro dia.** — Brasil 2025-01-20 (São Sebastião, Mártir): 1a: `Hb 5,1-10` × `2Sm 1, 1-4. 11-12. 19. 23-27`; salmo: `Sl 109(110),1.2.3.4 (R. 4bc)` × `Sl 79`; evangelho: `Mc 2,18-22` × `Mc 3, 20-21`
- `ordinary.week20.6.even`: **Confere: a fonte escreveu "Sl 106(10)7" (erro de digitação de Sl 106(107)).** — Brasil 2026-08-21 (São Pio X, papa, Memória): salmo: `Sl 106(107),2-3.4-5.6-7.8-9 (R. 1)` × `Sl 106(10)7`
- `ordinary.week5.3.odd`: **Fica. Terça da 5ª semana, ano ímpar: Sl 8; a CNBB trouxe "Sl 36" (erro da fonte). Vatican News de 11/02/2025 confere a 1ª leitura e o Evangelho.** — Brasil 2025-02-11 (3ª feira da 5ª Semana do Tempo Comum): salmo: `Sl 8,4-5.6-7.8-9 (R. 2a)` × `Sl 36`
- `ordinary.week6.1.c`: **Confere: a fonte escreveu "Lv 17,5-8" no lugar de Jr 17,5-8 (Vatican News 16/02/2025: Jr 17,5-8).** — Brasil 2025-02-16 (6º Domingo do Tempo Comum): 1a: `Jr 17,5-8` × `Lv 17, 5-8`
- `ordinary.week7.1.c`: **Fica. 7º domingo C: Sl 102(103); a CNBB trouxe "Sl 11(12)" (erro da fonte). Vatican News de 23/02/2025 confere 1ª, 2ª e Evangelho.** — Brasil 2025-02-23 (7º Domingo do Tempo Comum): salmo: `Sl 102(103),1-2.3-4.8.10.12-13 (R. 8a)` × `Sl 11(12)`
- `ordinary.week8.3.even`: **Fica. Ano par: 1Pd 1,10-16 (Vatican News 28/05/2024); a CNBB trouxe Eclo 35, do ano ímpar (erro da fonte).** — Brasil 2024-05-28 (3ª feira da 8ª Semana do Tempo Comum): 1a: `1Pd 1,10-16` × `Eclo 35, 1-15`; salmo: `Sl 97(98),1.2-3ab.3cd-4 (R. 2a)` × `Sl 49`
- `ordinary.week8.7.odd`: **Fica. Mesma perícope: Eclo 51 com a numeração da Vulgata usada no Brasil (gr. 12-20), igual à inglesa. Dia não caiu nos anos consultados (Quaresma em 2025).** — LiturgicalCalendarAPI: 1a: `Eclo 51,17-27 (gr. 12-20)` × `Sirach 51:12cd-20`
- `ordinary.week9.4.odd`: **Fica. Mesmo salmo (Sl 24(25)); só muda a contagem do 1º versículo entre as edições. Dia não caiu nos anos consultados.** — LiturgicalCalendarAPI: salmo: `Sl 24(25),1-3.4bc-5ab.6-7bc.8-9 (R. 1b)` × `Psalm 25:2-3, 4-5ab, 6, 7bc, 8-9`
- `ordinary.week9.6.odd`: **Fica. Mesmo salmo (Sl 145(146)); só muda a contagem do 1º versículo entre as edições. Dia não caiu nos anos consultados.** — LiturgicalCalendarAPI: salmo: `Sl 145(146),2ab.6c-7.8-9a.9bc-10 (R. 1)` × `Psalm 146:1b-2, 6c-7, 8-9a, 9bc-10`

## Dias em que a fonte brasileira escolheu a outra missa do dia

Memória ou dia com duas missas: a fonte usou a outra opção, que
também está na tabela e confere. Não é erro.


## Malformadas


## Sem 2ª fonte

- `1224.1.day`: Missa que o calendário do app não escolhe para nenhum dia (o app mostra uma missa por dia: a do dia); fica na tabela só como reserva.
- `1224.night`: Missa que o calendário do app não escolhe para nenhum dia (o app mostra uma missa por dia: a do dia); fica na tabela só como reserva.
- `1224.vigil`: Missa que o calendário do app não escolhe para nenhum dia (o app mostra uma missa por dia: a do dia); fica na tabela só como reserva.
- `1225.dawn`: Missa que o calendário do app não escolhe para nenhum dia (o app mostra uma missa por dia: a do dia); fica na tabela só como reserva.
- `assumption.vigil`: Missa que o calendário do app não escolhe para nenhum dia (o app mostra uma missa por dia: a do dia); fica na tabela só como reserva.
- `easter.week0.5.dawn`: Missa que o calendário do app não escolhe para nenhum dia (o app mostra uma missa por dia: a do dia); fica na tabela só como reserva.
- `easter.week7.7.vigil`: Missa que o calendário do app não escolhe para nenhum dia (o app mostra uma missa por dia: a do dia); fica na tabela só como reserva.
- `easter.week8.1.c.day`: Missa que o calendário do app não escolhe para nenhum dia (o app mostra uma missa por dia: a do dia); fica na tabela só como reserva. Igual à de easter.week8.1.c corrigida.
- `ordinary.week18.2.odd.a`: Ano ímpar com ciclo A só em 2029, fora dos anos consultados. Mesma troca de Evangelho conferida na CNBB em 03/08/2026 (Mt 14,22-36).
- `ordinary.week18.3.even`: Não caiu nos anos B/C consultados (06/08/2024 foi a Transfiguração). Evangelho corrigido pela regra do Lecionário conferida em 2025 (Mt 14,22-36) e 2026 (ano A, Mt 15,1-2.10-14).
- `ordinary.week18.3.odd.a`: Ano ímpar com ciclo A só em 2029, fora dos anos consultados. Mesma troca de Evangelho conferida na CNBB em 04/08/2026 (Mt 15,1-2.10-14).
