# Calendário litúrgico da Polônia (PL) — dados prontos para ligar

**Fonte oficial lida (parcial)**: Kalendarz liturgiczny Archidiecezji Poznańskiej 2023/2024 (Ordo diocesano, PDF oficial da arquidiocese, https://archpoznan.pl/upload/pdf/rubrycela24.pdf) conferido em 16/12/2026; brewiarz.pl e liturgia.pl não abriram por fetch (redirecionamentos). Antes disso: o texto da KEP/brewiarz.pl/liturgia.pl não foi lido para este calendário; a base é o gcatholic.org "Kalendarz liturgiczny – Polska" (2026, lido em 16/12/2026; a página de 2027 não respondeu) e a pesquisa já feita em `docs/pesquisa/pl/calendarios/PL.md` (que cita material da KEP, Anamnesis).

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


## Conferência com o Ordo de Poznań 2023/24 (16/12/2026)
Confirmados (data e grau): Pelczar 19/1 (memória obrig.), Kazimierz 4/3 (festa), Wojciech 23/4, Rainha da Polônia 3/5, Stanisław 8/5 (solenidades), Filip e Jakub 6/5/2024 (festa, movida por 3/5 ser solenidade), Bobola 16/5 (festa, patrono da Polônia), Chmielowski 17/6, Gorazdowski 26/6 (dow.), Jan z Dukli 8/7, Świerad e Benedykt 13/7, Szymon z Lipnicy 18/7 (dow.), Kinga 24/7, Jacek 17/8, Częstochowska 26/8 (solenidade), Kostka 18/9 (festa), Feliński 17/9 (dow.), Faustyna 5/10, Jadwiga Śląska 16/10, Jan Paweł II 22/10, Bilczewski 23/10 (dow.), Primeiros mártires 13/11, Kalinowski 20/11 (obrig.). Regras: Epifania 6/1 (dia santo), Ascensão no domingo (12/5/2024), Corpus Christi na quinta (30/5/2024).
Corrigido: Melchior Grodziecki 7/9 passou de memória a facultativa (Ordo: "wspomn. dow."). Adicionado: św. Florian 4/5, memória obrigatória vermelha (Ordo), texto reaproveitado de 0504.
Leituras próprias (Ordo, só referências; salmos mantidos do Comum porque o Ordo não os traz): Kazimierz (Fl 3,8-14; Jo 15,9-17, corrigido), Wojciech (At 1,3-8; Fl 1,20c-30; Jo 12,24-26), Rainha da Polônia (Ap 11,19a;12,1-6a.10ab; Cl 1,12-16; Jo 19,25-27), Stanisław (At 20,17-18a.28-32.36; Rm 8,31b-39; Jo 10,11-16), Bobola (Ap 12,10-12a ou 1Cor 1,10-13.17-18; Jo 17,20-26; usada a primeira), Częstochowska (Pr 8,22-35 ou Is 2,2-5; Gl 4,4-7; Jo 2,1-11; usada a primeira), Kostka (Sb 4,7-15 ou 1Jo 2,12-17; Lc 2,41-52; usada a primeira).
Ainda não confirmados: Cyryl e Metody 14/2 (caiu na Quarta de Cinzas 2024), Jadwiga Królowa 8/6, Maria Teresa Ledóchowska 6/7, Czesław 20/7, Mardosewicz 4/9, Beyzym 12/10, Kozkówna 18/11, Honorat 13/10, Jan Kanty 20/10, Sarkander 30/5, Kazimierczyk 5/5 (dias não visíveis no texto extraído do PDF); Urszula Ledóchowska 29/5 aparece como memória obrigatória só por ser padroeira da arquidiocese de Poznań (grau nacional pendente). Leituras próprias de Cyryl e Metody e das memórias seguem o Comum. Ordo diocesano, não o Calendário nacional da KEP.
