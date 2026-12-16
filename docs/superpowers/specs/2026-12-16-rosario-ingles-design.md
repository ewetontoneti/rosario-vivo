# Rosário Vivo em inglês: projeto (conteúdo em paralelo ao espanhol)

Data: 16/12/2026. Ramo: `plano-8-ingles` (sai do `plano-7-espanhol`), numa cópia separada em `C:\appcatolico-ingles`.

## Por que

O dono pediu para adiantar o inglês em paralelo ao espanhol. O inglês segue **o mesmo padrão aprovado para o espanhol**, que está em `2026-12-16-rosario-espanhol-design.md`. Valem as mesmas regras, objetivos e proibições, só trocando o idioma.

O público é de ~250 milhões de católicos de língua inglesa.

## O que este ramo faz agora (sem mexer no código do app)

O código que deixa o app aceitar idiomas e calendários por país está sendo feito no ramo do espanhol. Para não haver conflito, este ramo produz **só conteúdo e pesquisa**, em arquivos novos:

- **Textos das telas:** `app/lib/l10n/app_en.arb`, com as mesmas chaves de `app_pt.arb`.
- **Conteúdo do app:** `app/assets/conteudo/en/terco.json`, `oracoes.json`, `santos.json` e `novenas.json`, com a mesma estrutura e os mesmos ids dos arquivos em português.
- **Nomes da liturgia:** `app/assets/conteudo/en/santoral_names.json`, que liga cada id ao nome oficial em inglês, do General Roman Calendar.
- **Pesquisa das orações:** `docs/pesquisa/en/oracoes-en.md`, com as fontes de cada oração fixa (2 fontes oficiais, como no espanhol).
- **Pesquisa dos calendários:** `docs/pesquisa/en/calendarios/<país>.md`. Cada arquivo traz:
  - as regras (Epifania, Ascensão, Corpus Christi, solenidades levadas ao domingo);
  - o próprio nacional (data, grau, cor, nome);
  - as fontes com link.

  O JSON de cada país é montado depois que o espanhol definir o formato (Tarefa 4 do plano do espanhol).

A ligação no código vem quando o espanhol terminar, e nessa hora fica bem pequena: idioma `en`, países e vozes. Depois disso, as vozes em inglês e a loja em inglês.

## Países

| País | Código | Observação |
|---|---|---|
| Filipinas | PH | maior público |
| Estados Unidos | US | o calendário é o mesmo da pesquisa do espanhol (USCCB) |
| Nigéria | NG | |
| Índia | IN | calendário da CBCI |
| Uganda | UG | |
| Tanzânia | TZ | |
| Quênia | KE | |
| Canadá | CA | CCCB, calendário em inglês |
| Inglaterra e País de Gales | GB | a Escócia tem calendário próprio; usar Inglaterra e Gales como padrão do GB |
| Irlanda | IE | |
| Austrália | AU | |
| Nova Zelândia | NZ | |
| Gana | GH | |
| Zâmbia | ZM | |
| Malawi | MW | |
| África do Sul | ZA | |

**Conferência rigorosa** (2 fontes e 3 anos completos): Filipinas, EUA, Reino Unido, Irlanda, Austrália, Canadá e Nigéria. Os demais países são conferidos por amostragem.

**Regra de idioma depois do inglês:** celular em inglês usa inglês com o calendário do país do celular; se o país não estiver na lista, usa o Calendário Romano Geral. A regra do espanhol que hoje manda "outro idioma num país hispânico → espanhol" passa a valer só para quem não está em inglês.

## Orações em inglês

- Valem os textos tradicionais de uso comum no terço, como "Hail Mary, full of grace, the Lord is with thee…".
- Cada oração fixa só entra se o texto for idêntico em 2 fontes oficiais (conferências de bispos, Vaticano, devocionários publicados).
- Credo:
  - no terço vai o Credo dos Apóstolos;
  - na missa a tradução é a de 2011 (ICEL). Nada que seja texto com direito autoral da ICEL entra além das orações tradicionais de domínio público.
