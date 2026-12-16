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
`nossa_senhora_aparecida` (id mantido) agora é **Madonna di Loreto** em `it/oracoes.json` e `it/novenas.json` (festa 10/12). Oração: *Preghiera per gli aviatori italiani* de São João Paulo II, 8/9/1979, texto de https://www.vatican.va/content/john-paul-ii/it/prayers/documents/hf_jp-ii_19790908_prayer-lauretana.html (Santa Sé, lido em 16/12/2026). Não achei oração em italiano no site do santuário nem na CEI; por isso usei o texto da Santa Sé. Novena: texto original em 9 dias, fatos: tradição da Santa Casa (1294, tradução hesitante), litanias lauretanas (Sisto V, 1587), Bento XV padroeira dos aviadores (1920), memória facultativa no Romano Geral (2019). Os fatos de datas devem ser conferidos no santuário (santuarioloreto.it).
