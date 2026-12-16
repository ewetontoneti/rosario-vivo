# Leituras e nomes da liturgia em espanhol (Tarefa 3)

Só fatos: referências bíblicas e nomes de celebrações. Nenhum texto de lecionário foi copiado.

## Numeração dos salmos

Decisão: usar a numeração da Vulgata/Septuaginta, sem o número hebraico entre parênteses.
Exemplo: `Sl 90(91),1-2` (CNBB) vira `Sal 90, 1-2`. O `(91)`, `(19A)` e `[42]` são removidos.

Fontes conferidas (as duas concordam):

1. Leccionario da Conferencia Episcopal Española (CEE), I Domingo de Cuaresma, ciclo C: "Sal 90, 1-2. 10-11. 12-13. 14-15"
   (https://www.conferenciaepiscopal.es/liturgia/cc1.pdf; o PDF veio binário, a citação foi confirmada pelo resultado da busca).
2. Leccionario mexicano (CEM), via https://bible.usccb.org/es/bible/lecturas/021826.cfm (Quarta-feira de Cinzas):
   "Salmo 50, 3-4. 5-6a. 12-13. 14 y 17" (numeração da Vulgata; é o 51 na hebraica). A mesma página usa
   "Mateo 6, 1-6. 16-18": vírgula com espaço depois do capítulo.

## Abreviações dos livros

Português (CNBB) para espanhol: tabela em `app/lib/features/liturgy/refs_es.dart` (`_books`).
Pontos de atenção: `Jo` (João) vira `Jn`, e `Jn` (Jonas) vira `Jon`; `At` vira `Hch`; `Tg` vira `Sant`.
O separador de capítulo e versículos ganha um espaço (`Mt 18,1-5` vira `Mt 18, 1-5`); nos salmos só o primeiro,
porque as demais vírgulas separam grupos de versículos. "ou" vira "o" e "e" entre versículos vira "y".

## Nomes das celebrações

Nomes do Calendario Romano General em espanhol (Misal Romano), na forma usada nos lecionários da CEE e da CEM.
Os 229 ids do `santoral.json` e as 2 memórias móveis estão em `app/assets/conteudo/es/santoral_nombres.json`.
Os santos próprios do Brasil que estão em `santoral.json` também têm nome, mas as regras da Tarefa 2 os deixam fora dos calendários espanhóis.
Nomes do Tempo (`labels_es.dart`): "Natividad del Señor", "Miércoles de Ceniza", "Domingo de Ramos en la Pasión del Señor" etc.

## Link das leituras

Espanhol: https://www.vaticannews.va/es/evangelio-de-hoy.html ("Leer el Evangelio del día"). Português: CNBB, sem mudança.

## 7º Domingo da Páscoa (lacuna corrigida)

`leituras.json` não tinha `easter.week7.1.<a|b|c>`, porque no Brasil esse domingo é a Ascensão. Foram acrescentadas só as referências do lecionário romano:
A: At 1,12-14; Sl 26(27); 1Pd 4,13-16; Jo 17,1-11a. B: At 1,15-17.20a.20c-26; Sl 102(103); 1Jo 4,11-16; Jo 17,11b-19. C: At 7,55-60; Sl 96(97); Ap 22,12-14.16-17.20; Jo 17,20-26.
Ano A confirmado online: USCCB (https://bible.usccb.org/es/bible/lecturas/051726-Sunday, At 1,12-14), América Magazine (Hch 1,12-14 | Sal 26 | 1 Pe 4,13-16 | Jn 17,1-11), Vienna International Religious Centre e leccionario de Valencia (Jn 17,1-11a). Os versículos exatos do salmo do ano A e os anos B e C: não confirmado online (vêm do controlador).
Os dias 2 a 5 de janeiro (0102 a 0105) existem.
