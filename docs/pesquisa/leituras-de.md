# Leituras e nomes da liturgia em alemão (Tarefa 2)

Só fatos: referências bíblicas e nomes de celebrações. Nenhum texto do Messlektionar nem da Einheitsübersetzung foi copiado.

## Link das leituras

Padrão: Schott-Messbuch online da Abadia de Beuron, https://schott.erzabtei-beuron.de/ (200 em 17/12/2026; a página inicial já traz o dia: «Erste Lesung», «Antwortpsalm», «Evangelium», com o «Tagesimpuls»; feita com o Deutsches Liturgisches Institut). Serve a DE, AT, LI, CH e LU (não há página por país).
Alternativa que também responde 200 (não usada): Vatican News em alemão, https://www.vaticannews.va/de/tagesevangelium-und-tagesliturgie.html (a página monta o conteúdo por script, sem o texto fixo no HTML). Os endereços `/de/tagesevangelium.html` e `/de/tagesevangelium/2026/12/17.html` dão 404; `https://www.erzabtei-beuron.de/schott/schott_anz/index.html` redireciona (200) para o endereço padrão acima.

## Numeração dos salmos

Decisão: numeração hebraica, a que o lecionário alemão escreve primeiro. A CNBB escreve o número litúrgico (grego/Vulgata) e o hebraico entre parênteses; em alemão fica só o hebraico: `Sl 71(72),1-2` vira `Ps 72,1-2`; `Sl 113A(114)` vira `Ps 114`; sem parênteses, o número é o mesmo (`Ps 149`). O lecionário alemão acrescenta o número grego entre parênteses («Ps 72 (71)»); o app não repete, por ser curto.
Fontes conferidas (as duas concordam):

1. Schott (Beuron), 17/12/2026: «Antwortpsalm Ps 72 (71), 1–2.3–4b.7–8.17 (Kv: vgl. 7)»; primeira leitura «Gen 49, 1–2.8–10»; Evangelho «Mt 1, 1–17».
2. Direktorium 2026 do Erzbistum Köln (citado em `docs/pesquisa/de/calendarios/DE.md`): «Ps 117 (116)» para o que a CNBB escreve «Sl 116(117)»; Direktorium Vaduz 2025/26: «Ps 16,1-2a u. 5.7-8.11» (o número é o mesmo nos dois).

Limite: a numeração dos versículos dentro do salmo segue a da CNBB; não foi conferida salmo a salmo.

## Abreviações dos livros

Português (CNBB) para as siglas da Einheitsübersetzung (estilo do Schott e dos Direktorien): tabela em `app/lib/features/liturgy/refs_de.dart` (`_books`).
Alemão: Gen, Ex, Lev, Num, Dtn, Jos, Ri, Rut, 1 Sam, 2 Sam, 1 Kön, 2 Kön, 1 Chr, 2 Chr, Esra, Neh, Tob, Jdt, Est, 1 Makk, 2 Makk, Ijob, Ps, Spr, Koh, Hld, Weish, Sir, Jes, Jer, Klgl, Bar, Ez, Dan, Hos, Joël, Am, Obd, Jona, Mi, Nah, Hab, Zef, Hag, Sach, Mal, Mt, Mk, Lk, Joh, Apg, Röm, 1 Kor, 2 Kor, Gal, Eph, Phil, Kol, 1 Thess, 2 Thess, 1 Tim, 2 Tim, Tit, Phlm, Hebr, Jak, 1 Petr, 2 Petr, 1 Joh, 2 Joh, 3 Joh, Jud, Offb.
Conferido nas páginas do Schott e nos Direktorien de Köln, Wien e Vaduz: «Gen 49», «Mt 1», «Apg», «Jes 61,1-3a», «Joh 10,11-16», «Mt 8,5-11», «Lk 10,1-9», «Ps 16». Os livros numerados levam **espaço** («1 Kor»).
Trocas feitas numa só passada: `Jo` (João) vira `Joh`; `Jn` (Jonas) vira `Jona`; `Gn` (Gênesis) vira `Gen`; `Gl` (Gálatas) vira `Gal`; `Mc` (Marcos) vira `Mk`; `Jz` (Juízes) vira `Ri`; `Pr` vira `Spr`; `Sb` vira `Weish`; `Eclo` vira `Sir`; `Ecl` vira `Koh`; `Ap` vira `Offb`; `At` vira `Apg`.
Formato: capítulo e versículo com «,» sem espaço (`Joh 3,16-18`), como nos Direktorien; o Schott usa espaço e travessão («Mt 1, 1–17»), a escolha da tarefa foi a mesma da CNBB. Grupos de versículos com «.»; «ou» vira «oder»; «e» entre versículos vira «und» (os Direktorien escrevem «u.»); «cf.» vira «vgl.»; o refrão «(R. 7)» vira «(Kv 7)» (Kehrvers, como no Schott).

## Nomes das celebrações

Do Tempo (`labels_de.dart`): «Weihnachten (Geburt des Herrn)», «Erscheinung des Herrn», «Aschermittwoch», «Palmsonntag», «Gründonnerstag», «Karfreitag», «Christi Himmelfahrt», «Pfingstsonntag», «1. Adventssonntag», «Montag der 1. Woche im Jahreskreis», «33. Sonntag im Jahreskreis», «Freitag, 18. Dezember» (17 a 24/12), «Ostermontag», «Dienstag der Osteroktav», «2. Sonntag nach Weihnachten» etc. Formas do Messbuch e do uso nos sites; não foram conferidas uma a uma em fonte oficial.
Do santoral: `app/assets/conteudo/de/santoral_names.json`. Os nomes do santoral valem antes do `nombre` do próprio.
Próprio de DE, AT e LI: o `nombre` de cada JSON já está em alemão. Suíça e Luxemburgo: os nomes de `CH.de.names.json` e `LU.de.names.json` entram por cima do santoral quando o idioma é o alemão (como o `CH.it.names.json` no italiano); o francês e o italiano não mudam. Os nomes em português de DE, AT e LI estão em `nomes_pt.json` (`DE.<id>`, `AT.<id>`, `LI.<id>`, 155 entradas), para o app em português com esses calendários.

## Leituras próprias

`app/assets/conteudo/leituras_propias.de.json` (só referências, 17 chaves) entra depois das demais, sem substituir chave existente. Matias e Visitação usam as chaves `0514` e `0531` do Calendário Romano. Os salmos estão na forma da CNBB e um teste exige hebraico = grego + 1 em todo salmo desse arquivo. Memórias de DE, AT e LI sem leituras próprias (Elisabeth, etc.) caem nas leituras do dia de semana; o cartão nunca fica vazio de 2026 a 2030 (testado).
Pendências de fonte: Edith Stein (9/8) continua fora do calendário (sem leituras conferidas); Florin (17/11, Vaduz) e Rupert Mayer não entraram (ver `docs/pesquisa/de/calendarios/`).

## Regras do calendário conferidas por teste

DE: Matias 24/2, Bonifácio 5/6 e Visitação 2/7 festas; Cirilo e Metódio 14/2 festa; Elisabete 19/11 memória; Epifania 6/1; Ascensão e Corpus Christi na quinta. AT: Bonifácio segue memória; Matias 24/2 e Catarina 29/4 festas; mesmas regras de Epifania, Ascensão e Corpus Christi. LI: Luzius 2/12 e Niklaus 25/9 solenidades; Dedicação da catedral 5/10 festa; Gertrudes removida em 17/11. CH: Niklaus 25/9 solenidade. LU: Willibrord 7/11 festa; Corpus Christi no domingo (30/5/2027). Sem Aparecida em 12/10 em nenhum deles.
