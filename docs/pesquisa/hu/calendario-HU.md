# Calendário litúrgico da Hungria (HU) — plano 13

Arquivo: `app/assets/conteudo/calendarios/HU.json` (nomes em húngaro), nomes em
português em `nomes_pt.HU.json`, leituras próprias (só referências) em
`leituras_propias.hu.json`.

## Fontes
- **Igenaptár** da Conferência dos Bispos da Hungria (MKPK), calendário de
  dez/2026 a nov/2027 (https://igenaptar.katolikus.hu/) e as páginas de cada
  dia (`nap/index.php?holnap=AAAA-MM-DD`), de onde vêm os graus, os nomes e as
  referências das leituras próprias (só a referência; nenhum texto bíblico foi
  copiado).
- **GCatholic**, calendário litúrgico da Hungria de 2026, 2027 e 2028
  (https://gcatholic.org/calendar/2027/HU-hu.htm e `HU-en.htm`), comparado com o
  Calendário Romano Geral do mesmo site para achar o que é próprio.
- Quando as duas fontes divergem no grau, vale o Igenaptár (é da conferência).

## Regras
- **Epifania (Vízkereszt)**: 6 de janeiro, sempre (Igenaptár 2027: "Urunk
  megjelenése, Vízkereszt (parancsolt főünnep)", quarta-feira 6/1/2027).
- **Ascensão (Urunk mennybemenetele)**: transferida para o domingo (Igenaptár:
  domingo 9/5/2027).
- **Corpus Christi (Úrnapja)**: no domingo (Igenaptár: domingo 30/5/2027).
- **Visitação (Sarlós Boldogasszony)**: na Hungria fica em **2 de julho**
  (festa), não em 31/5; usa as leituras do Calendário Geral (`clave` 0531).
- **São Matias**: na Hungria em **24 de fevereiro** (festa), não em 14/5
  (`clave` 0514).
- **Santo Estêvão, rei**: solenidade em **20 de agosto** (padroeiro principal
  da Hungria), no lugar da memória facultativa de 16/8 do Calendário Geral.
- **Magyarok Nagyasszonya** (Nossa Senhora dos Húngaros, padroeira principal):
  solenidade em **8 de outubro**.
- Padroeiros da Europa (Cirilo e Metódio, Bento, Catarina de Sena, Brígida,
  Teresa Benedita da Cruz) são **festas**, como em toda a Europa.
- `al_domingo` e `quitar`: vazios (nenhuma solenidade de preceito é transferida
  para o domingo além da Ascensão e do Corpus Christi; nada do Calendário Geral
  sai, além do que o próprio troca de data pelo mesmo id).

## Próprio (56 celebrações)

| Data | Nome (hu) | Nome (pt) | Grau | Cor | Leituras |
|---|---|---|---|---|---|
| 15/01 | Remete Szent Pál | São Paulo, o primeiro eremita | memória facultativa | white | — |
| 18/01 | Árpád-házi Szent Margit szűz | Santa Margarida da Hungria, virgem | festa | white | próprias |
| 20/01 | Boldog Özséb áldozópap | Beato Eusébio de Esztergom, presbítero | memória facultativa | white | — |
| 22/01 | Boldog Batthyány-Strattmann László családapa | Beato Ladislau Batthyány-Strattmann, pai de família | memória facultativa | white | — |
| 14/02 | Szent Cirill szerzetes és Szent Metód püspök, Európa társvédőszentjei | São Cirilo, monge, e São Metódio, bispo, padroeiros da Europa | festa | white | próprias |
| 20/02 | Szent Marto Ferenc és Szent Marto Jácinta | São Francisco e Santa Jacinta Marto | memória facultativa | white | — |
| 24/02 | Szent Mátyás apostol | São Matias, apóstolo | festa | red | as do Calendário Geral (`clave` 0514) |
| 04/03 | Boldog Meszlényi Zoltán püspök és vértanú | Beato Zoltán Meszlényi, bispo e mártir | memória facultativa | red | — |
| 16/04 | Soubirous Szent Bernadett szűz | Santa Bernadete Soubirous, virgem | memória facultativa | white | — |
| 23/04 | Szent Adalbert püspök és vértanú | Santo Adalberto, bispo e mártir | memória | red | — |
| 24/04 | Szent György vértanú | São Jorge, mártir | memória facultativa | red | — |
| 29/04 | Sienai Szent Katalin szűz, egyháztanító, Európa társvédőszentje | Santa Catarina de Sena, virgem e doutora da Igreja, padroeira da Europa | festa | white | próprias |
| 04/05 | Boldog Giménez Malla Ceferino vértanú | Beato Ceferino Giménez Malla, mártir | memória facultativa | red | — |
| 04/05 | Szent Flórián vértanú | São Floriano, mártir | memória facultativa | red | — |
| 07/05 | Boldog Gizella királyné | Beata Gisela, rainha da Hungria | memória facultativa | white | — |
| 11/05 | Boldog Salkaházi Sára szűz és vértanú | Beata Sára Salkaházi, virgem e mártir | memória facultativa | red | — |
| 16/05 | Nepomuki Szent János áldozópap és vértanú | São João Nepomuceno, presbítero e mártir | memória facultativa | red | — |
| 17/05 | Boldog Scheffler János püspök és vértanú | Beato João Scheffler, bispo e mártir | memória facultativa | red | — |
| Páscoa+53 | A mi Urunk, Jézus Krisztus, az örök Főpap | Nosso Senhor Jesus Cristo, Sumo e Eterno Sacerdote | festa | white | próprias |
| 23/05 | Boldog Apor Vilmos püspök és vértanú | Beato Guilherme Apor, bispo e mártir | memória facultativa | red | — |
| 24/05 | Szűz Mária, a keresztények segítsége | Nossa Senhora Auxiliadora | memória | white | — |
| 30/05 | Szent István király ereklyéinek átvitele | Trasladação das relíquias de Santo Estêvão da Hungria | memória facultativa | white | — |
| 08/06 | Boldog Sándor István vértanú | Beato Estêvão Sándor, mártir | memória facultativa | red | — |
| 08/06 | Prágai Szent Ágnes szűz | Santa Inês de Praga, virgem | memória facultativa | white | — |
| 15/06 | Árpád-házi Boldog Jolán szerzetesnő | Beata Iolanda da Hungria, religiosa | memória | white | — |
| 26/06 | Alexandriai Szent Cirill püspök és egyháztanító | São Cirilo de Alexandria, bispo e doutor da Igreja | memória facultativa | white | — |
| 26/06 | Szent Josemaría Escrivá de Balaguer áldozópap | São Josemaria Escrivá, presbítero | memória facultativa | white | — |
| 27/06 | Szent László király | São Ladislau, rei da Hungria | festa | white | sem fonte (leituras do dia) |
| 02/07 | Sarlós Boldogasszony (Szűz Mária látogatása Erzsébetnél) | Visitação de Nossa Senhora | festa | white | as do Calendário Geral (`clave` 0531) |
| 11/07 | Nursiai Szent Benedek apát, Európa fővédőszentje | São Bento, abade, padroeiro da Europa | festa | white | próprias |
| 17/07 | Boldog Gojdics Pál püspök és vértanú | Beato Paulo Gojdič, bispo e mártir | memória facultativa | red | — |
| 17/07 | Szent Zoerard-András és Szent Benedek remeték | Santos André Zoerardo e Bento, eremitas | memória facultativa | white | — |
| 18/07 | Szent Hedvig királynő | Santa Edviges, rainha da Polônia | memória | white | — |
| 23/07 | Svéd Szent Brigitta szerzetesnő, Európa társvédőszentje | Santa Brígida da Suécia, religiosa, padroeira da Europa | festa | white | próprias |
| 24/07 | Árpád-házi Szent Kinga szűz | Santa Cunegundes (Kinga), virgem | memória | white | — |
| 27/07 | Szent Charbel Makhlouf áldozópap | São Charbel Makhlouf, presbítero | memória facultativa | white | — |
| 09/08 | Keresztről nevezett Szent Teréz Benedikta szűz és vértanú, Európa társvédőszentje | Santa Teresa Benedita da Cruz, virgem e mártir, padroeira da Europa | festa | red | próprias |
| 13/08 | Boldog XI. Ince pápa | Beato Inocêncio XI, papa | memória | white | — |
| 16/08 | Szent Ponciánusz pápa és Szent Hippolitusz áldozópap, vértanúk | São Ponciano, papa, e Santo Hipólito, presbítero, mártires | memória facultativa | red | — |
| 18/08 | Eudes Szent János áldozópap | São João Eudes, presbítero | memória facultativa | white | — |
| 19/08 | Szent Bernát apát és egyháztanító | São Bernardo, abade e doutor da Igreja | memória | white | — |
| 20/08 | Szent István király, Magyarország fővédőszentje | Santo Estêvão, rei, padroeiro principal da Hungria | solenidade | white | próprias |
| 07/09 | Szent Márk, Szent István és Szent Menyhért áldozópapok, kassai vértanúk | Santos Marcos Križin, Estêvão Pongrácz e Melquior Grodziecki, presbíteros, mártires de Košice | festa | red | próprias |
| 12/09 | Szűz Mária szent neve | Santíssimo Nome de Maria | memória | white | — |
| 24/09 | Szent Gellért püspök és vértanú | São Geraldo Sagredo, bispo e mártir | festa | red | próprias |
| 03/10 | Boldog Bogdánffy Szilárd püspök és vértanú | Beato Szilárd Bogdánffy, bispo e mártir | memória facultativa | red | — |
| 08/10 | Szűz Mária, Magyarok Nagyasszonya, Magyarország főpátrónája | Nossa Senhora, Grande Senhora dos Húngaros, padroeira principal da Hungria | solenidade | white | próprias |
| 21/10 | Boldog IV. Károly király | Beato Carlos da Áustria (Carlos IV da Hungria), rei | memória facultativa | white | — |
| 23/10 | Kapisztrán Szent János áldozópap | São João de Capistrano, presbítero | memória | white | — |
| 25/10 | Szent Mór püspök | São Mauro de Pécs, bispo | memória | white | — |
| 31/10 | Boldog Romzsa Tódor püspök és vértanú | Beato Teodoro Romža, bispo e mártir | memória facultativa | red | — |
| 05/11 | Szent Imre herceg | Santo Américo (Emerico), príncipe da Hungria | festa | white | próprias |
| 13/11 | Magyar szentek és boldogok | Todos os santos e beatos da Hungria | memória facultativa | white | — |
| 17/11 | Nagy Szent Gertrúd szűz | Santa Gertrudes, virgem | memória facultativa | white | — |
| 19/11 | Árpád-házi Szent Erzsébet | Santa Isabel da Hungria | festa | white | próprias |
| 15/12 | Boldog Brenner János áldozópap és vértanú | Beato João Brenner, presbítero e mártir | memória facultativa | red | — |

## O que ficou sem fonte
- **Szent László király (27/6, festa)**: não achamos as leituras próprias
  (o Igenaptár só mostra dez/2026 a nov/2027, e em 2027 o dia cai num domingo;
  as páginas de 2023, 2024 e 2028 não abrem). O app mostra as leituras do dia.
- Os nomes dos beatos húngaros seguem o Igenaptár/GCatholic; a grafia de alguns
  (ex.: "Boldog Giménez Malla Ceferino") deve ser conferida por um húngaro.
- Igenaptár e GCatholic só cobrem poucos anos; as regras foram testadas de 2024
  a 2032 (nenhum dia sem nome nem sem leituras de 2026 a 2030).
