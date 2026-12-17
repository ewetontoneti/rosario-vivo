# Leituras e nomes da liturgia em italiano (Tarefa 2)

Só fatos: referências bíblicas e nomes de celebrações. Nenhum texto do lecionário da CEI foi copiado.

## Link das leituras

Padrão: «Liturgia del giorno» da CEI, https://www.chiesacattolica.it/liturgia-del-giorno/ (200 em 17/12/2026; sem a barra final dá 302 para o endereço com barra). A página mostra a missa do dia; aceita data em `?data-liturgia=AAAAMMDD` (por exemplo `?data-liturgia=20270117`, 200). Serve a todos os calendários em italiano (IT, SM, VA, CH): não há página diária própria de San Marino, do Vaticano nem de Lugano.
Alternativa que também dá 200: Vatican News, https://www.vaticannews.va/it/vangelo-del-giorno-e-parola-del-giorno.html (não usada). `https://www.vaticannews.va/it/vangelo-del-giorno.html` dá 404.

## Numeração dos salmos

Decisão: numeração litúrgica (grega/Vulgata) com a hebraica entre parênteses, como a CEI escreve. `Sl 71(72),1-2` vira `Sal 71 (72),1-2`; `Sl 113A(114)` vira `Sal 113A (114)`; sem parênteses, o número é o mesmo (`Sal 149`).
Fontes conferidas (as três concordam no número 71 para o salmo de 17/12/2026, que na hebraica é 72):

1. CEI, chiesacattolica.it, 17/12/2026: «Dal Sal 71 (72)»; 17/1/2027: «Sal 39 (40)».
2. Vatican News em italiano, 17/12/2026: «Sal 71».
3. liturgia.silvestrini.org, 17/12/2026: «Gn 49, 2.8-10; Sal 71; Mt 1, 1-17».

## Abreviações dos livros

Português (CNBB) para a Bíblia CEI 2008: tabela em `app/lib/features/liturgy/refs_it.dart` (`_books`).
CEI: Gen, Es, Lv, Nm, Dt, Gs, Gdc, Rt, 1Sam, 2Sam, 1Re, 2Re, 1Cr, 2Cr, Esd, Ne, Tb, Gdt, Est, 1Mac, 2Mac, Gb, Sal, Pr, Qo, Ct, Sap, Sir, Is, Ger, Lam, Bar, Ez, Dn, Os, Gl, Am, Abd, Gn, Mi, Na, Ab, Sof, Ag, Zc, Ml, Mt, Mc, Lc, Gv, At, Rm, 1Cor, 2Cor, Gal, Ef, Fil, Col, 1Ts, 2Ts, 1Tm, 2Tm, Tt, Fm, Eb, Gc, 1Pt, 2Pt, 1Gv, 2Gv, 3Gv, Gd, Ap.
Conferido na página da CEI: «Gen 49,2», «Mt 1,1-17» (17/12/2026); «1Sam 3,3-10b.19», «1Cor 6,13c-15a», «Gv 1,35-42», «1Gv 4,16» (17/1/2027). Os livros numerados vêm **sem espaço** («1Cor», não «1 Cor»), como na CEI e nos links do BibbiaEdu.
Pontos de atenção (trocas feitas numa só passada): `Jo` (João) vira `Gv`; `Jn` (Jonas) vira `Gn` (Giona); `Gn` (Gênesis) vira `Gen`; `Jl` (Joel) vira `Gl` (Gioele); `Gl` (Gálatas) vira `Gal`; `Hab` vira `Ab`; `Ab` (Abdias) vira `Abd`; `Hb` vira `Eb`; `Tg` vira `Gc`; `Ecl` vira `Qo`; `Eclo` vira `Sir`.
Formato: capítulo e versículo com «,» sem espaço (`Gv 3,16-18`); grupos de versículos com «.» (`Gen 49,2.8-10`), também nos salmos; passagem entre capítulos como na CNBB (`2Cor 4,13-5,1`); «e» continua «e»; «ou» vira «oppure».
Limite: a CEI mostra o salmo sem versículos («Dal Sal 71 (72)»); o app mostra os versículos da CNBB com «.», no estilo dos índices do lecionário.

## Nomes das celebrações

Do Tempo (`labels_it.dart`), na forma da CEI: «Natale del Signore», «Mercoledì delle Ceneri», «Domenica delle Palme e della Passione del Signore», «Lunedì della I settimana del Tempo Ordinario», «XXXIII Domenica del Tempo Ordinario», «I Domenica di Avvento», «Venerdì 18 dicembre» (17 a 24/12), «Lunedì santo» etc. Semanas e domingos em algarismos romanos, como nos títulos da CEI (15/11/2026: «XXXIII DOMENICA DEL TEMPO ORDINARIO»; 11/1/2027: «LUNEDÌ DELLA I SETTIMANA DEL TEMPO ORDINARIO»).
Do santoral: `app/assets/conteudo/it/santoral_names.json` (231 ids). Os nomes do santoral valem antes do `nombre` do próprio, como nos outros idiomas (por isso «patrona d'Italia» do `IT.json` só aparece se o santoral não tiver o id).
Próprio de IT, SM e VA: o `nombre` dos JSON já está em italiano.

## Suíça em italiano

O `CH.json` (em francês) é o calendário da Suíça nos dois idiomas. Com o app em italiano:
- os nomes vêm de `CH.it.names.json` (chave `nomes`; mesmo papel do `CA.fr.names.json`), que inclui «Santi Maurizio e compagni, martiri» (22/9), acrescentado nesta tarefa porque o santoral não tem esse id;
- o `propio` de `CH.it.names.json` (próprio da diocese de Lugano: Sant'Abbondio 31/8, B. V. Maria del Sasso 1/9, dedicação da catedral 14/10, San Carlo Borromeo festa 4/11, e San Nicolao della Flüe 25/9) soma ao `CH.json` como o `US.en.missing_propio.json` dos EUA. As regras saem com `variant: 'it'`, para o cache do ano não misturar as duas Suíças.
- O francês da Suíça não muda.

## Leituras próprias

`app/assets/conteudo/leituras_propias.it.json` (só referências) entra depois do francês, sem substituir chave que já existe. Única chave repetida: `CH.nicholas_of_flue_hermit`; vale a do francês (1Jo 4,7-16; Sl 33(34); Mt 25,31-40). Fontes e pendências das referências: `docs/pesquisa/calendarios-it/README.md`.
