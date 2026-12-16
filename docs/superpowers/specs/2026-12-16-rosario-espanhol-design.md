# Rosário Vivo em espanhol: projeto (versão 1.1.0)

Data: 16/12/2026. Ramo: `plano-7-espanhol` (sai do `plano-6`, que tem a 1.0.0 em revisão nas duas lojas).

## Por que

O dono quer o Rosário Vivo nos países com população católica relevante, cada um no seu idioma e com o seu calendário. Ficou combinado fazer em ondas, um idioma por vez, e começar pelo **espanhol, em todos os países que falam espanhol**: cerca de 330 milhões de católicos, mais de 2 vezes o Brasil. Depois vêm os outros idiomas: inglês, português de Portugal, italiano, polonês, francês e alemão.

Num app de oração, um erro numa oração ou um santo no dia errado gera avaliação de uma estrela e derruba o app naquele país. Por isso **a qualidade de cada país vale mais do que a velocidade**.

## Objetivos

- Quem tem o celular em espanhol vê **o app inteiro em espanhol**:
  - telas, botões, avisos, widget e lembretes;
  - orações, mistérios, novenas e santo do dia;
  - os títulos da liturgia;
  - o terço com voz.
- **Calendário litúrgico próprio de cada país**, com padroeiras, santos próprios e as festas que cada conferência de bispos passa para o domingo. É o mesmo nível de cuidado que o Brasil tem hoje.
- **Página da loja em espanhol** nas duas lojas: nome, descrição, palavras de busca e 8 fotos com as telas em espanhol.
- **Liberar a Play nesses países.** Hoje a Play está só no Brasil; o iPhone já está em 174 países.
- **Site:** política de privacidade e termos em espanhol.
- **Deixar o app pronto para receber os próximos idiomas** sem refazer nada. Um idioma novo vira: arquivos de texto, conteúdo, vozes e regras do calendário de cada país.

## Fora deste projeto

- Outros idiomas: ficam para as próximas ondas.
- Voz com sotaque da Espanha: pode vir depois.
- Texto completo das leituras: o app continua mostrando só as referências, como hoje.
- **Cuba:** as lojas não funcionam lá.

## O que não pode acontecer

- **Quem usa em português não pode notar diferença nenhuma**, nem no calendário do Brasil. Todos os testes atuais continuam passando.
- Nenhuma oração em espanhol pode ser inventada ou "traduzida ao pé da letra". Só vale o texto tradicional usado na Igreja de língua espanhola.
- Nenhum texto protegido por direito autoral pode ser copiado, como o texto de lecionários ou de sites. Do calendário entram só fatos: datas, nomes de celebrações e referências bíblicas.
- O app não pode passar a depender de internet nem ganhar custo de servidor.
- Nada de assinatura, anúncio ou bloqueio: o app continua todo grátis, com as ofertas avulsas.

## Caminhos considerados

1. **Um app só, com o espanhol dentro (ESCOLHIDO).** O app segue o idioma do celular e escolhe o calendário pelo país do celular; a pessoa pode trocar idioma e país nos ajustes. Tudo continua sem internet. Fica uma página na loja com versões por idioma, e as avaliações se somam. É como fazem os grandes apps católicos.
2. **App separado em espanhol.** Teria avaliações divididas e trabalho em dobro a cada atualização. Descartado.
3. **Conteúdo baixado da internet.** Exigiria internet e servidor, contra o "custo zero". Descartado.

O dono confirmou o caminho 1 e o escopo: espanhol em todos os países da lista abaixo.

## Países

A lista abaixo dá, para cada país, o código usado para escolher o calendário (o país do celular) e o que o calendário tem de próprio.

| País | Código | Observação |
|---|---|---|
| México | MX | conferência CEM; Guadalupe 12/12 |
| Colômbia | CO | Chiquinquirá 9/7 |
| Argentina | AR | Luján 8/5 |
| Espanha | ES | Santiago 25/7; Pilar 12/10 |
| Peru | PE | Santa Rosa de Lima 30/8 |
| Venezuela | VE | Coromoto |
| Equador | EC | |
| Chile | CL | |
| Guatemala | GT | |
| Bolívia | BO | |
| Paraguai | PY | |
| República Dominicana | DO | Altagracia |
| Honduras | HN | |
| Costa Rica | CR | Virgen de los Ángeles |
| El Salvador | SV | |
| Nicarágua | NI | |
| Panamá | PA | |
| Uruguai | UY | |
| Porto Rico | PR | |
| Guiné Equatorial | GQ | |
| EUA (hispânicos) | US | calendário dos EUA (USCCB), em espanhol |

As observações são exemplos. A lista completa de cada país sai da pesquisa da etapa 2.

**Conferência mais rigorosa** (pelo menos duas fontes independentes e conferência de 3 anos completos): México, Colômbia, Argentina, Espanha, Peru e EUA. Os demais também têm calendário próprio, conferido por amostragem.

**Quando o país não está na lista** (celular em espanhol, mas de outra região): usa o Calendário Romano Geral sem transferências nacionais. A pessoa pode escolher o país nos ajustes.

## Como fica

### Idioma

- **Escolha automática do idioma e do calendário.** Decisão do construtor, tomada depois da revisão do projeto:
  - **Celular em português**, em qualquer país: português com o **calendário do Brasil**, exatamente como hoje. O país do celular não muda nada para quem usa em português. Assim o brasileiro no exterior não perde o calendário do Brasil.
  - **Celular em espanhol:** espanhol, com o calendário do país do celular. Se o país não estiver na lista, usa o Calendário Romano Geral.
  - **Celular em outro idioma** (inglês, catalão, basco, galego…):
    - se o país estiver na lista de países de língua espanhola, vale espanhol com o calendário daquele país (por exemplo, um celular em inglês nos EUA ou um celular em catalão na Espanha);
    - nos demais países, vale português com o calendário do Brasil, como hoje.
  - A troca manual nos ajustes sempre vence a escolha automática.
- **Nos ajustes:** "Idioma" (Português / Español) e "País do calendário", para trocar à mão. Decisão do construtor: isso ajuda o brasileiro morando no exterior e o hispânico no Brasil.
- **Todas as datas** escritas na tela seguem o idioma escolhido. Hoje estão fixas em `pt_BR` em `today_screen`, `day_screen`, `month_screen` e `life_plan_screen`.

### Conteúdo em espanhol

- **Arquivos separados por idioma**, como `oracoes_es.json`, `novenas_es.json` e `santos_es.json`, com a mesma estrutura dos atuais.
- **Nomes do santoral e dos títulos da liturgia:** saem do código (`calendar.dart` tem os nomes em português escritos dentro do código) e vão para tabelas de nomes por idioma, ligadas pela mesma identificação que já existe (`santoral.json` usa ids em inglês).
- **Orações:** o texto tradicional da Igreja de língua espanhola (Padre Nuestro, Dios te salve María, Gloria, Credo, Salve, a oração de Fátima "Oh Jesús mío" etc.).
  - **Um só texto para todos os países.** Decisão do construtor: as orações do terço usam o texto comum adotado pelas conferências de língua espanhola, e não usam "vosotros".
  - Se a pesquisa achar alguma diferença real entre a Espanha e a América Latina numa oração, essa oração ganha uma versão por região. O formato do conteúdo já permite isso, e só aquele trecho é gravado em duas versões. Os mistérios e as meditações são escritos em espanhol natural, não traduzidos palavra por palavra.
- **Santo do dia:** os 366 textos são reescritos em espanhol natural e conferidos.
  - Nos dias de santo próprio de um país, o texto é daquele santo.
  - Quando o santo do dia é o mesmo, vale o texto geral.
- **Novenas:**
  - as atuais, traduzidas;
  - acréscimo, decisão do construtor: a **Novena a Nossa Senhora de Guadalupe**, a mais popular do mundo hispânico. As outras padroeiras nacionais ficam para depois.
- **Referências das leituras:**
  - as mesmas leituras do Brasil, com as abreviações dos livros em espanhol (Sl→Sal, Jo→Jn, At→Hch, Tg→Sant, 1Pd→1Pe…);
  - os salmos na numeração usada nos lecionários de língua espanhola;
  - as festas próprias de cada país, com as leituras próprias delas.
- **Link "ler as leituras do dia":** hoje vai para a CNBB. Em espanhol vai para o Evangelho do dia do Vatican News em espanhol (oficial, gratuito, serve para todos os países). Decisão do construtor: o construtor pode trocar por um site oficial do país, se achar um melhor.

### Calendário por país

- A lógica de hoje (`calendar.dart`, `dates.dart`) passa a receber o país como regra.
- As regras do Brasil viram a primeira regra nacional, sem mudar nenhum resultado. Os testes atuais garantem isso.
- **Cada país tem:**
  - a data da Epifania (no dia 6 ou no domingo);
  - Ascensão e Corpus Christi (na quinta ou no domingo);
  - as solenidades que vão para o domingo (Pedro e Paulo, Assunção, Todos os Santos, Imaculada Conceição etc.);
  - o próprio nacional: padroeiros, festas e memórias com grau e cor.
- **Fontes:** o calendário oficial publicado pela conferência de bispos de cada país, e gcatholic.org para cruzar. Entram só os fatos: datas, grau e nome.
- **Cada país ganha testes** com datas conhecidas de pelo menos 2 anos, como já foi feito para o Brasil.

### Vozes

- **Duas vozes em espanhol** (feminina e masculina) com sotaque latino-americano neutro, geradas na ElevenLabs como as atuais.
- São os mesmos 32 trechos por voz, em `assets/audio/es_<voz>/`.
- O dono ainda **não cancela** a ElevenLabs.
- O gasto de vozes é pequeno (as atuais custaram ~US$ 6). Se for preciso gastar mais que isso, o dono confirma antes.
- **No português,** a troca de voz continua com Leo e Elena. No espanhol aparecem as duas vozes novas.

### Loja e site

- **Play:**
  - página em `es-419` (América Latina), `es-ES` e `es-US`;
  - abrir os países da lista na distribuição;
  - nos países, a classificação etária segue o questionário que já foi respondido.
- **App Store:** página em `es-MX` e `es-ES`, com nome, subtítulo, descrição, palavras de busca e 8 fotos. O app já está em 174 países.
- **Nome na loja:** "Rosario Vivo: Santo Rosario" ou equivalente. O nome final sai de uma pesquisa de palavras de busca, e o dono aprova.
- **Fotos da loja:** geradas com o app em espanhol, pelo mesmo processo de `docs/loja/montar_imagens*.py`.
- **Ofertas:**
  - os valores em outras moedas são automáticos nas lojas;
  - os nomes e descrições das 4 ofertas ganham versão em espanhol nas duas lojas;
  - "oferta" em espanhol: "ofrenda" ou "donativo", a decidir na tradução.
- **Site:** `privacidad.html` e `terminos.html` em espanhol. O link da política na loja em espanhol aponta para eles.

### Envio

- Tudo vai junto numa **versão 1.1.0**, depois que a 1.0.0 for aprovada e o dono testar.
- Se a revisão da 1.0.0 pedir correção, a correção é feita no `plano-6` e trazida para este ramo.
- **Antes do envio, o dono recebe um APK de teste** com o celular em espanhol. Regra do dono: o APK sai só no final.

## Conferência de qualidade

- **Orações:** conferidas com pelo menos duas fontes católicas de língua espanhola (devocionários, sites de conferências de bispos). As diferenças entre fontes vão para uma lista que o dono vê.
- **Santos e calendário:** testes automáticos por país, mais a conferência cruzada descrita acima.
- **Textos em espanhol:** uma segunda leitura, feita por outro revisor, só para naturalidade e erros. Tom: o mesmo do app em português, simples e caloroso.
- **Sem revisor humano.** O dono não tem um católico de língua espanhola para conferir (decisão do dono, 16/12). Por isso a conferência pelas fontes é a regra:
  - **Oração fixa** (Padre Nuestro, Ave María, Credo etc.): só entra se o texto for igual, palavra por palavra, em pelo menos duas fontes católicas oficiais (sites de conferências de bispos, o Vaticano, devocionários publicados).
  - **Divergência entre fontes:** fica o texto da fonte da conferência de bispos, e a diferença é anotada.
  - **Textos escritos por nós** (santos, meditações, novenas): passam por um revisor separado, que confere os fatos de cada santo (datas, lugares) com fonte e a naturalidade do espanhol.
  - **Na dúvida sobre um fato,** o texto fica mais curto e só com o que é certo.
- **Telas:** conferidas em espanhol. O espanhol é ~15% mais longo que o português, então nada pode estourar nem cortar.

## O que fica para o construtor

- A forma exata de organizar os arquivos de conteúdo e as tabelas de nomes.
- Como guardar as regras de cada país (código ou arquivo de dados), desde que um país novo seja fácil de acrescentar.
- A escolha das duas vozes na ElevenLabs, ouvindo amostras.
- A ordem das etapas. A sugerida é:
  1. preparar o app para vários idiomas, sem mudar o português;
  2. pesquisar os calendários;
  3. escrever o conteúdo em espanhol;
  4. gravar as vozes;
  5. fazer as telas e os ajustes;
  6. montar a loja e o site;
  7. gerar o APK de teste.
