# Leituras e nomes da liturgia em inglês (Tarefa 2)

Só fatos: referências bíblicas e nomes de celebrações. Nenhum texto de lecionário foi copiado.

## Numeração dos salmos

Decisão: usar a numeração hebraica (a das Bíblias e dos lecionários em inglês), que é o número entre parênteses na CNBB.
Exemplo: `Sl 90(91),1-2` (CNBB) vira `Ps 91:1-2`. `(19A)` vira 19 e `[42]` vira 42. Sem parênteses, o número é o mesmo nas duas numerações (`Sl 149`).
Os grupos de versículos separam-se por vírgula ("Ps 145:10-11, 12-13ab"), como no USCCB.

Fontes conferidas (as duas concordam):

1. USCCB, leituras de 7/3/2022 (segunda-feira da 1.ª semana da Quaresma): https://bible.usccb.org/bible/readings/030722.cfm dá "Psalm 19:8, 9, 10, 15".
   Na CNBB o mesmo salmo é `Sl 18(19)`: o número em inglês é o do parêntese.
2. Wikipedia, "Psalm 91": "Psalm 91 in Hebrew (Masoretic) numbering", que é o 90 na Septuaginta/Vulgata. As Bíblias em inglês (e os lecionários dos EUA, de Inglaterra e Gales, da Irlanda e da Austrália) seguem a hebraica.
   Limite: não consegui abrir uma segunda página de lecionário (o site da Liturgy Office devolveu 404 e o Universalis, 410), então a segunda fonte é de numeração, não de lecionário.

## Abreviações dos livros

Português (CNBB) para inglês: tabela em `app/lib/features/liturgy/refs_en.dart` (`_books`), no estilo do USCCB (NABRE): Gn, Ex, Jgs, Ru, 1 Sm, 1 Kgs, 1 Chr, Ezr, Jb, Ps, Prv, Eccl, Song, Wis, Sir, Hos, Ob, Jon, Mi, Zep, Hg, Zec, Mk, Lk, Jn, Acts, Rom, 1 Cor, Gal, Eph, Phil, 1 Thes, 1 Tm, Ti, Phlm, Heb, Jas, 1 Pt, 1 Jn, Jude, Rv.
Pontos de atenção: `Jo` (João) vira `Jn` e `Jn` (Jonas) vira `Jon`; `At` vira `Acts`; `Tg` vira `Jas`; `Ap` vira `Rv`.
Capítulo e versículo com ":" (`Mt 18,1-5` vira `Mt 18:1-5`; `Hab 1,12-2,4` vira `Hab 1:12-2:4`). "ou" vira "or" e "e" entre versículos vira "and".

## Nomes das celebrações

Nomes do Roman Missal em inglês, como no Calendário Romano Geral em inglês. Os 229 ids do `santoral.json` e as 2 memórias móveis estão em `app/assets/conteudo/en/santoral_names.json`.
Nomes do Tempo (`labels_en.dart`): "The Nativity of the Lord", "Ash Wednesday", "Palm Sunday of the Passion of the Lord", "Monday of the First Week of Lent", "Twenty-Fifth Sunday in Ordinary Time" etc.
Festas próprias: o nome vem do JSON do país (já em inglês). Nos EUA, `US.en.names.json` (nomes em inglês) e `US.en.missing_propio.json` (Saint Damien de Veuster 10/5 e Saint Elizabeth of Portugal 5/7, facultativas) entram só com o app em inglês; em espanhol o `US.json` fica como era.
Em português, `calendarios/nomes_pt.json` ganhou o nome em português das festas próprias dos 15 países de língua inglesa (226 chaves `PAIS.id`), para quem escolhe esse calendário manualmente.

## Link das leituras

Inglês: Estados Unidos, https://bible.usccb.org/daily-bible-reading; demais países, https://www.vaticannews.va/en/word-of-the-day.html. Português e espanhol, sem mudança.

## Datas dos testes (fonte: `calendarios-en/<PAIS>.md`)

Ver `national_calendars_test.dart`, teste `english_countries_known_days`. Rigorosos (6 ou mais em 2026-2027): PH, US, GB, IE, AU, CA, NG. Os demais têm 3 ou mais.
Itens que as fontes marcam como não confirmados (regras de transferência em CA, NG, UG, TZ, KE, GH, ZM, MW, ZA; Brígida na Irlanda; Calungsod nas Filipinas; Ascensão na quinta em 6 províncias dos EUA) seguem em `calendarios-en/README.md` e não foram mudados.
