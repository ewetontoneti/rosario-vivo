# Calendários em italiano: pendências e como foram feitos

Acesso: 16/12/2026. Fontes detalhadas já levantadas em `docs/pesquisa/it/calendarios/{IT,SM,VA,CH}.md` (gcatholic.org 2025/2026, sussidi CEI, diocese de Como). Os nomes nos JSONs estão em **italiano** (campo `nombre`, como nos arquivos em espanhol).

## Arquivos
- `app/assets/conteudo/calendarios/IT.json`, `SM.json`, `VA.json`.
- `CH.it.names.json` (não existe `CH.json` aqui: o do francês é o oficial). Traz nomes em italiano, as regras da Suíça (Epifania 6/1, Ascensão e Corpus Domini na quinta) e as entradas `propio` de Lugano para fundir no `CH.json`.
- `app/assets/conteudo/leituras_propias.it.json` (só referências; chaves `IT.`, `SM.`, `CH.`).
- `app/assets/conteudo/it/santos.json`: 18 chaves novas `SM.`, `VA.`, `CH.` depois das 366 de MMDD.

## Regras de transferência não confirmadas
- **Ascensão no domingo**: confirmada para a Itália pela CEI (sussidio do Ufficio liturgico nazionale 2025 e 2026). Para **SM** e **VA** vale a regra da Itália por falta de fonte própria (a Santa Sé segue o Romano; sem fonte oficial do Vicariato). Em **CH** a Ascensão é na quinta (única fonte gcatholic).
- **Corpus Domini no domingo**: gcatholic IT 2025 e 2026 (não achada norma CEI em texto).
- **Cores**: nenhuma fonte traz cor; padrão litúrgico (vermelho para mártires).
- **Imaculada em domingo do Advento**: não verificado para a Itália (usa a regra geral, transferência para 9/12).

## Leituras (referências)
Todas marcadas **commune** (Comum do Missal), exceto onde a lecionário próprio é conhecido por tradição e **a conferir**: S. Francisco 4/10 (Gl 6,14-18; Mt 11,25-30), Cirilo e Metodio (At 13,46-49; Lc 10,1-9). Nenhuma leitura própria foi lida de fonte oficial CEI nesta sessão. As memórias não têm chave (usam o dia de semana). Para SM a Brigida (20/7) reaproveita `IT.bridget_of_sweden_religious` via `clave`.

## Omissões
- Memórias próprias menores da Itália não levantadas (a conferir em chiesacattolica.it); gcatholic não mostra nenhuma além das listadas.
- Santo Patrício 17/3 e N. S. de Loreto 10/12 são facultativas no Romano Geral (já em santoral.json): sem entrada em IT.json.
- Em VA a Dedicação das basílicas de Pedro e Paulo (18/11) e Santa Maria Maior (5/8) já constam no geral.
- VA: Vincenzo Pallotti 22/1 coincide com São Vicente (facultativa geral): ambos aparecem; conferir se o Vicariato suprime São Vicente.

## Padroeira mariana (ponto 6)
`nossa_senhora_aparecida` agora é **Madonna di Loreto** (na Tarefa 3 o id passou a `nossa_senhora_de_loreto`, como o francês fez com Lourdes; assim a novena não cai no filtro das novenas só do Brasil) em `it/oracoes.json` e `it/novenas.json` (festa 10/12). Oração: *Preghiera per gli aviatori italiani* de São João Paulo II, 8/9/1979, texto de https://www.vatican.va/content/john-paul-ii/it/prayers/documents/hf_jp-ii_19790908_prayer-lauretana.html (Santa Sé, lido em 16/12/2026). Não achei oração em italiano no site do santuário nem na CEI; por isso usei o texto da Santa Sé. Novena: texto original em 9 dias, fatos: tradição da Santa Casa (1294, tradução hesitante), litanias lauretanas (Sisto V, 1587), Bento XV padroeira dos aviadores (1920), memória facultativa no Romano Geral (2019). Os fatos de datas devem ser conferidos no santuário (santuarioloreto.it).

## Conferência 16/12/2026 (segunda passada)
- **Leituras**: S. Francisco 4/10 (Gl 6,14-18; Sl 15; Mt 11,25-30) confirmado no Messale quotidiano Dehoniane (MQ online 2016-2021) e liturgia.silvestrini.org. Cirilo e Metodio (At 13,46-49; Lc 10,1-9) e Catarina (1Jo 1,5-2,2; Mt 11,25-30) mantidos como estavam: coerentes com o lecionário italiano, mas **não confirmados letra por letra** em fonte aberta. Não há conjunto próprio de GRC reaproveitável sem fonte.
- **Ascensão no domingo**: prática pastoral italiana (7o domingo da Páscoa), sussidi diocesi di Como 2026; **Corpus Domini no domingo**: norma geral para onde não é de preceito; sem texto CEI achado (gcatholic IT segue como fonte).
- **Imaculada em domingo do Advento**: pela norma geral passa a segunda 9/12; em 2024 a CEI pediu e obteve do Dicastério para o Culto a faculdade de celebrar em 8/12 (precedente de um ano, chiesacattolica.it). Nenhum caso em 2026-2027 (8/12/2026 é terça). Manter regra geral e rever quando cair em domingo (2030).
- **S. Marino 3/9**: grau não confirmado; mantido como festa.
- **VA Pallotti 22/1 e S. Vincenzo**: duas facultativas; aceitável, sem fonte de supressão.
- **Oração de Loreto**: trocada pela *Preghiera alla Madonna di Loreto* de São João Paulo II, 10/12/1994 (dirigida a Maria, na Santa Casa), texto de vatican.va (Santa Sé). Fonte única (o santuário não publica texto citável). A oração dos aviadores (1979) foi retirada de oracoes.json. Alternativa lida: Bento XVI 1/9/2007 (voltada aos jovens da Agorà).

## Entrada no app (Tarefa 2, 17/12/2026)
- `IT.json`, `SM.json`, `VA.json`: `epifania` passou de `"6gen"` para `"6ene"`, o valor que os outros calendários usam (o carregador tratava os dois do mesmo jeito: só `"domingo"` muda a regra). Conteúdo igual.
- `CH.it.names.json`: não é fundido no `CH.json` (o francês da Suíça ganharia o próprio de Lugano). Fica só para o app em italiano: `nomes` traduz os nomes, `propio` soma ao `CH.json`. A chave `regras` saiu: era igual às regras do `CH.json`. Acrescentado o nome «Santi Maurizio e compagni, martiri» (22/9, memória do `CH.json`, sem nome em italiano no santoral; forma do gcatholic CH-it).
- `nomes_pt.json`: nomes em português das festas próprias de IT, SM e VA (33 chaves), para o seletor do calendário com o app em português.
- `leituras_propias.it.json`: `CH.nicholas_of_flue_hermit` já existia no francês; vale a do francês (entra antes). Ver `docs/pesquisa/leituras-it.md`.
