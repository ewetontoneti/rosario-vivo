# Dias especiais em indonésio (plano 13)

Regras em `app/lib/core/idiomas/idioma_id.dart`.

## Dia das Mães: Hari Ibu, 22 de dezembro
Na Indonésia o Dia das Mães é fixo: 22 de dezembro, data do 1º Congresso de
Mulheres Indonésias (1928), instituída pelo Decreto Presidencial nº 316 de
1959 (Keputusan Presiden RI No. 316 Tahun 1959). Não é o 2º domingo de maio.
Regra: `MothersDayRule.fixed(12, 22)`. O convite do dia é
`offeringInviteMothersDay` ("Selamat Hari Ibu, bersama Bunda Allah!").

## Padroeira: Assunção, 15 de agosto
A Indonésia não tem uma padroeira mariana nacional oficial (como Aparecida no
Brasil). Escolhemos a Assunção (15/8), grande solenidade mariana e perto da
festa da Independência (17/8), para o convite `offeringInviteAparecida`
("Santa Maria yang diangkat ke surga, doakanlah kami!") e para a novena e a
oração que ficam no lugar das de Aparecida (`bunda_maria_diangkat_ke_surga`;
a novena vai de 6 a 14 de agosto). É uma decisão nossa, não uma regra da KWI:
o dono pode trocar.

## Outros dias
Os demais convites (Natal, Ano-Novo, Rosário em 7/10, mês do Rosário em
outubro, mês de Maria em maio, Fátima em 13/5, Imaculada, Pentecostes) valem
como nos outros idiomas. Outubro é também o "Bulan Rosario" na Indonésia.
