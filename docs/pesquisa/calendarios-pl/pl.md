# Calendário litúrgico da Polônia (PL) — dados prontos para ligar

**Fonte oficial pendente**: o texto da KEP/brewiarz.pl/liturgia.pl não foi lido para este calendário; a base é o gcatholic.org "Kalendarz liturgiczny – Polska" (2026, lido em 16/12/2026; a página de 2027 não respondeu) e a pesquisa já feita em `docs/pesquisa/pl/calendarios/PL.md` (que cita material da KEP, Anamnesis).

Arquivos: `app/assets/conteudo/calendarios/PL.json` (nomes em polonês, campo `nombre`), `app/assets/conteudo/leituras_propias.pl.json` (só referências), textos `PL.<id>` em `app/assets/conteudo/pl/santos.json`.

## Regras
Epifania 6/1 (`6ene`, dia santo); Ascensão no domingo (`ascension_domingo` true, desde 2003/2004); Corpus Christi na quinta-feira (`corpus_domingo` false, dia santo civil). Rainha da Polônia (3/5) cai em domingo do Tempo Pascal em alguns anos (2026: passou a 4/5): a regra geral de transferência de solenidade é a que o motor aplica.

## Próprio (36 entradas)
Solenidades: Wojciech 23/4, NMP Królowa Polski 3/5, Stanisław 8/5, NMP Częstochowska 26/8. Festas: Cyryl i Metody 14/2, Kazimierz 4/3, Filip i Jakub (movidos para 6/5), Andrzej Bobola 16/5, Stanisław Kostka 18/9. O restante são memórias (obrigatórias e facultativas), conforme tabela em `docs/pesquisa/pl/calendarios/PL.md` mais as da gcatholic: Albert Chmielowski 17/6, Gorazdowski 26/6, Mardosewicz 4/9.

## Leituras
26 chaves `PL.<id>` (solenidades, festas e memórias obrigatórias). **Nenhuma é do lecionário polonês próprio**: são o Comum (mártir, pastor, virgem, santo, santa rainha, Maria) marcado "comum" e referências de Maria (Gn 3,9-15.20; Jt 13,18; Jo 19,25-27) para as duas solenidades marianas. Trocar pelas do Lekcjonarz quando houver fonte. Filip i Jakub reaproveitam a chave `0503`.

## Regras de transferência não confirmadas
- Filip i Jakub em 6/5 (porque 3/5 é Rainha da Polônia): de memória; confirmar.
- Cyryl i Metody festa e Kazimierz festa: vêm da gcatholic.
- Św. Florian (4/5) e outras memórias locais não foram incluídas.
- Santos do gcatholic sem confirmação nacional (Sarkander, Szymon z Lipnicy, Czesław, Beyzym, Bilczewski, Feliński, Mardosewicz, Gorazdowski): grau tirado da gcatholic.
- Urszula Ledóchowska 29/5 (W) vem do doc anterior, não aparece na leitura da gcatholic desta rodada.
- Dias que não foram trocados em MMDD: o texto do dia segue o do calendário geral; o texto polonês fica em `PL.<id>`.
