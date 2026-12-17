# Leituras e nomes da liturgia em polonês (Tarefa 2)

Só fatos: referências bíblicas e nomes de celebrações. Nenhum texto do lecionário polonês foi copiado.

## Link das leituras

Padrão: página «Liturgia» da Conferência Episcopal Polonesa (KEP), https://episkopat.pl/liturgia/ (200 em 17/12/2026). Mostra a liturgia do dia (leituras, salmo, Ewangelia) e tem `/liturgia/tomorrow`, `/liturgia/yesterday` e `/liturgia/sunday` (todos 200). Serve a todos os usuários do polonês (PL e poloneses no exterior); não há página por calendário.
Alternativas que também respondem 200 (não usadas): https://liturgia.wiara.pl/ , https://www.mateusz.pl/czytania/ , https://www.katolik.pl/czytania/ , https://brewiarz.pl/ . Vatican News em polonês: `/pl/ewangelia-dnia.html`, `/pl/slowo-dnia.html` e `/pl/ewangelia-na-dzis.html` dão 404; só existe a página inicial `https://www.vaticannews.va/pl/` (200), sem endereço fixo do dia. Por isso o padrão ficou com a KEP.

## Numeração dos salmos

Decisão: numeração hebraica, a do lecionário polonês (Biblia Tysiąclecia). A CNBB escreve o número litúrgico (grego/Vulgata) e o hebraico entre parênteses; em polonês fica só o hebraico: `Sl 71(72),1-2` vira `Ps 72,1-2`; `Sl 113A(114)` vira `Ps 114`; sem parênteses, o número é o mesmo (`Ps 149`).
Fontes conferidas (as duas concordam em 72 para o salmo de 17/12/2026, que na numeração grega é 71):

1. KEP, episkopat.pl/liturgia, 17/12/2026: «Ps 72» (Ewangelia: «Mt 1, 1-17»); 18/12: «Ps 72»; domingo 20/12: «Ps 89» (grego 88).
2. wiara.pl, 17/12/2026: «Ps 72», «Mt 1,1-17».

Limite: a numeração dos versículos dentro do salmo segue a da CNBB (a Biblia Tysiąclecia conta o título do salmo de modo próprio); não foi conferido salmo a salmo.

## Abreviações dos livros

Português (CNBB) para as siglas da Biblia Tysiąclecia: tabela em `app/lib/features/liturgy/refs_pl.dart` (`_books`).
Polonês: Rdz, Wj, Kpł, Lb, Pwt, Joz, Sdz, Rt, 1 Sm, 2 Sm, 1 Krl, 2 Krl, 1 Krn, 2 Krn, Ezd, Ne, Tb, Jdt, Est, 1 Mch, 2 Mch, Hi, Ps, Prz, Koh, Pnp, Mdr, Syr, Iz, Jr, Lm, Ba, Ez, Dn, Oz, Jl, Am, Ab, Jon, Mi, Na, Ha, So, Ag, Za, Ml, Mt, Mk, Łk, J, Dz, Rz, 1 Kor, 2 Kor, Ga, Ef, Flp, Kol, 1 Tes, 2 Tes, 1 Tm, 2 Tm, Tt, Flm, Hbr, Jk, 1 P, 2 P, 1 J, 2 J, 3 J, Jud, Ap.
Conferido nas páginas da KEP e da wiara.pl: «Mt 1, 1-17», «Łk 1, 26-38» (KEP, 20/12/2026), «Ps 72», «Ps 89». Os livros numerados levam **espaço** («1 Kor»).
Pontos de atenção (trocas feitas numa só passada, como no italiano): `Jo` (João) vira `J`; `Jn` (Jonas) vira `Jon`; `Gn` (Gênesis) vira `Rdz`; `Gl` (Gálatas) vira `Ga`; `Mc` (Marcos) vira `Mk`; `Jt` (Judite) vira `Jdt`; `Hb` vira `Hbr`; `Tg` vira `Jk`; `Jd` vira `Jud`; `Fl` vira `Flp`; `Sb` vira `Mdr`; `Eclo` vira `Syr`; `Ecl` vira `Koh`.
Formato: capítulo e versículo com «,» **sem espaço** (`J 3,16-18`), como na wiara.pl; a KEP escreve com espaço («Mt 1, 1-17»). A escolha foi a da tarefa (sem espaço), igual à CNBB. Grupos de versículos com «.»; «ou» vira «albo»; «e» entre versículos vira «i»; «cf.» vira «por.». «R.» (resposta do salmo) fica como está.

## Nomes das celebrações

Do Tempo (`labels_pl.dart`): «Narodzenie Pańskie», «Objawienie Pańskie», «Środa Popielcowa», «Niedziela Palmowa Męki Pańskiej», «Wielki Czwartek», «Wniebowstąpienie Pańskie», «Zesłanie Ducha Świętego», «I Niedziela Adwentu», «Poniedziałek 1 tygodnia zwykłego», «XXXIII Niedziela zwykła», «Piątek 18 grudnia» (17 a 24/12), «Poniedziałek Wielkanocny» etc. Domingos em algarismos romanos; semanas em arábicos. Formas do Mszał Rzymski e do uso nos sites; não foram conferidas uma a uma em fonte oficial.
Do santoral: `app/assets/conteudo/pl/santoral_names.json` (238 ids). Os nomes do santoral valem antes do `nombre` do próprio, como nos outros idiomas.
Próprio da Polônia: o `nombre` do `PL.json` já está em polonês (37 entradas). Os nomes em português estão em `nomes_pt.json` (`PL.<id>`), para o app em português com o calendário PL.

## Leituras próprias

`app/assets/conteudo/leituras_propias.pl.json` (só referências, 27 chaves) entra depois das demais, sem substituir chave existente. Correção desta tarefa: o salmo 123(124) estava escrito `Sl 124(123)` (números trocados) em 5 celebrações (Bobola, Florian, Melchior, Primeiros Mártires e Karolina Kózkówna) e foi corrigido; sem isso o polonês mostraria «Ps 123» no lugar de «Ps 124». Há um teste que exige hebraico = grego + 1 em todo salmo desse arquivo.
Pendências de fonte: as leituras das memórias seguem o Comum (ver `docs/pesquisa/calendarios-pl/pl.md`); trocar pelas do Lekcjonarz quando houver fonte.

## Regras do calendário PL conferidas por teste

Wojciech 23/4 e Stanisław 8/5 solenidades; Częstochowska 26/8 solenidade; Kostka 18/9 festa; Kazimierz 4/3 e Bobola 16/5 festas; Epifania 6/1; Ascensão no domingo; Corpus Christi na quinta; Rainha da Polônia passa de 3/5 (domingo da Páscoa) para 4/5 em 2026; Filip i Jakub festa em 6/5; sem Aparecida em 12/10. Nenhum dia de 2026 a 2030 fica sem leituras (inclui Wojciech na oitava da Páscoa em 2030).
