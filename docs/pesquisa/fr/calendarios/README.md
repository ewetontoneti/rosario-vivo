# Calendários nacionais em francês (primeira entrega: FR BE CH LU CA HT CD CM CI)

Fonte de todos os dados: gcatholic.org (2026 a 2028) e, onde existe, a API do AELF. Nenhuma conferência de bispos pôde ser lida, então todos os países estão como «Fonte oficial pendente».

## Regras de transferência não confirmadas

- Todos os países: vieram do gcatholic, sem o diretório da conferência episcopal.
- CH: a zona «suisse» do AELF mostra a Epifania no domingo; o gcatholic mostra em 6/1. Mantido 6/1.
- CD: transferências irregulares de Assunção, Todos os Santos e Sagrado Coração para o domingo, não aplicadas.
- CM e CI: sem nenhuma fonte; JSON igual ao Calendário Romano Geral.
- HT: Ascensão e Corpus Christi na quinta (gcatholic).
- Móveis nacionais: LU Consolatrice des Affligés está codificada (campo `pascua` no JSON: dias depois da Páscoa; ver LU.md). Não codificados: LU Jesus Cristo Sumo Sacerdote; demais dias da Octave.

## Convenções de arquivo

- `app/assets/conteudo/calendarios/<CODE>.json`, mesmo esquema do espanhol; `nombre` em francês.
- `CA.json` e `CH.json` podem ser reaproveitados por outros idiomas (ids iguais; só muda `nombre`).
- `app/assets/conteudo/leituras_propias.fr.json`: chaves `<CODE>.<id>` (ou `clave` para reusar o conjunto existente).
- Textos de santos: chaves `<CODE>.<id>` ao fim de `fr/santos.json` (103 novas).
- Ids novos seguem o estilo em inglês do `santoral.json`.

## Ressalvas gerais

- Duas entradas com o mesmo id no mesmo país não existem; entradas que movem um santo do Geral usam o mesmo id (o `propio` o substitui). Em CH isso move São Pedro Canísio de 21/12 para 27/4 (em LU deixou de mover: ver LU.md).
- Textos curtos, só fatos, sem trecho copiado; os de santos menos conhecidos (LU) merecem revisão.

## Parte 2 (MG BI RW BF SN TG BJ GA CG)

Fonte: só RW tem página no gcatholic; os outros 8 não têm página, e o AELF não tem zona africana (devolve o Geral). Nenhum ordo de conferência foi lido.

### Regras de transferência não confirmadas

- BI, BF, SN, TG, BJ, GA, CG: sem nenhuma fonte; JSON igual ao Calendário Romano Geral (Epifania 6/1, Ascensão e Corpus Christi na quinta).
- MG: Geral mais 3 santos (Rafiringa, Berthieu, Victoire); regras de transferência não confirmadas.
- RW: regras do gcatholic (Epifania, Ascensão, Corpus e Todos os Santos no domingo); ordo oficial não lido.
- Móveis não codificados: RW Lwanga (domingo após o Corpus Christi), RW Kibeho em 2027, SN Popenguine (Pentecostes).

## Sem fonte oficial (não bloqueiam a entrega)

Não há ordo de conferência episcopal legível nem página no gcatholic ou na AELF (que só tem as zonas romain, Afrique du Nord, Belgique, Canada, France, Luxembourg, Suisse e Monaco) para: HT (Haiti) e os 12 países da África: CD, CM, CI, MG, BI, RW, BF, SN, TG, BJ, GA, CG. Eles ficam com os JSON descritos acima (em vários, igual ao Calendário Romano Geral) e a leitura é a da AELF (zona romain). Quando uma conferência publicar o ordo, basta conferir o `<PAIS>.json`.
