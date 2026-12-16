# Rosário Vivo em português de Portugal: projeto

Data: 17/12/2026. Ramo: `plano-9-ptpt`, numa cópia separada em `C:\appcatolico-ptpt`. O ramo já tem o espanhol e o inglês (merge 2e2c835).

## Por que

O dono escolheu o português de Portugal como próximo idioma ("ok, pode seguir com o português de Portugal").
- **Públicos:** Portugal, Angola, Moçambique, Cabo Verde, Guiné-Bissau, São Tomé e Príncipe e Timor-Leste, uns 35 milhões de católicos.
- **Por que é o mais rápido:** o app já é em português.
- **Modelo:** segue o padrão aprovado do espanhol (`2026-12-16-rosario-espanhol-design.md`) e do inglês. Valem as mesmas regras e proibições.

## Objetivo

O app inteiro em português de Portugal ("Avé-Maria", "tu", "telemóvel", "ecrã"):
- com o calendário de cada um dos 7 países;
- Nossa Senhora de Fátima como padroeira, no lugar de Aparecida;
- vozes com sotaque de Portugal;
- página da loja em pt-PT.

Brasil, espanhol e inglês ficam exatamente como estão.

## O que já está pronto neste ramo (conferido, não refazer)

- `app/assets/conteudo/pt_PT/`: `terco.json`, `oracoes.json`, `santos.json`, `novenas.json` e `santoral_names.json`.
- `app/lib/l10n/app_pt_PT.arb`: só as 52 chaves que mudam em relação ao Brasil; o resto vem do `app_pt.arb`.
  - Foi feito quando o app tinha 199 chaves. As chaves criadas depois, no espanhol e no inglês, precisam de conferência.
- `app/assets/conteudo/calendarios/`: PT, AO, MZ, CV, GW, ST e TL, no formato do espanhol.
- Pesquisa e fontes em `docs/pesquisa/pt_PT/`.

## Decisões (minhas; o dono delegou o "como")

- **Países:** `kPortugueseCountries = {PT, AO, MZ, CV, GW, ST, TL}`.
- **Idioma do celular:**
  - `pt` com país nessa lista → português de Portugal;
  - `pt` com qualquer outro país, ou sem país → português do Brasil, como hoje. Um brasileiro morando em Portugal costuma ter o celular em pt-BR e continua no Brasil.
- **Calendário:**
  - português de Portugal com país da lista → o calendário desse país;
  - fora da lista (por exemplo, emigrante na Suíça) → `PT`.
- **Quem já usa o app não muda.** O app nunca esteve disponível nos 7 países, então não há ninguém lá para migrar.
- **Leituras do dia:** link para a liturgia diária do Secretariado Nacional de Liturgia de Portugal, se houver uma página estável. Senão, o Vatican News em português.
- **Vozes:** uma masculina e uma feminina com sotaque de Portugal, na ElevenLabs.
  - Os mesmos 32 trechos do inglês.
  - Acima de US$ 6 de gasto, parar e perguntar ao dono.
- **Dias especiais:** Dia da Mãe de cada país, como no inglês. Se não achar a data de um país, esse país fica sem o dia.
- **Loja Play:**
  - ficha pt-PT com o mesmo nome "Rosário Vivo: Terço e Liturgia" e fotos em pt-PT;
  - ofertas com nome em pt-PT;
  - abrir os 7 países que a Play tiver.
- **Site:** não muda; as páginas em português servem.
- **Versão:** 1.3.0+7.
- **Envio:** só depois de a 1.2.0 ser aprovada na Play, e com o ok do dono.

## Fora deste trabalho

Os outros idiomas (francês, italiano, polonês e a onda 4) e a Apple. A Apple recebe tudo de uma vez depois da aprovação da 1.0.0.
