# Rosário Vivo em alemão: projeto

Data: 17/12/2026. Ramo: `plano-12-alemao`, numa cópia separada em `C:\appcatolico-alemao-app`. Ele foi criado a partir do `plano-11-polones` (2e1d6bc), que já tem espanhol, inglês, português de Portugal, francês, italiano e polonês.

## Por que

O dono pediu para seguir com o próximo idioma ("vamos seguir para o próximo"). O alemão abre a onda 4 e é o maior público católico dela: são cerca de 20 milhões de católicos na Alemanha, mais de 4,5 milhões na Áustria e cerca de 3 milhões na Suíça. O padrão é o mesmo dos idiomas anteriores, com as mesmas regras e proibições.

## O que já está pronto

Veio do ramo `plano-10-alemao`, com a pesquisa de 16/12, e foi completado em 17/12. Os detalhes estão em `docs/pesquisa/de/` e em `2026-12-16-rosario-de-design.md`.

- **Conteúdo:** fica em `app/assets/conteudo/de/`, com o terço, as orações, as novenas, os santos dos 366 dias e o `santoral_names.json`.
- **Orações:** a situação de cada uma está em `docs/pesquisa/de/oracoes-de.md`. São 11 confirmadas em 2 fontes, 16 com uma só fonte e 37 traduzidas por nós.
- **Textos das telas:** `app/lib/l10n/app_de.arb`, com as chaves da época da pesquisa. As que faltam são criadas na Tarefa 1.
- **Calendários:**
  - `DE.json`, `AT.json` e `LI.json` são calendários completos;
  - `CH.de.names.json` e `LU.de.names.json` dão os nomes em alemão para os calendários da Suíça e de Luxemburgo, que já existem em francês;
  - `leituras_propias.de.json` traz só as referências.
  - As fontes estão em `docs/pesquisa/de/calendarios/`.
- **Padroeira:** Nossa Senhora de Altötting (Gnadenmutter von Altötting) fica no lugar de Aparecida. Os ids `nossa_senhora_aparecida` continuam, com o título e o texto de Altötting. A data da festa está registrada na pesquisa dos calendários.

## Decisões (minhas; o dono delegou o "como")

### Países e escolha do idioma

- **Países:** `kGermanCountries = {DE, AT, LI}`.
- **Celular em alemão (`de`):**
  - na Alemanha, Áustria ou Liechtenstein, usa o calendário do próprio país;
  - na Suíça, usa o CH com os nomes em alemão;
  - em Luxemburgo, usa o LU com os nomes em alemão;
  - em qualquer outro país, usa o `ROMANO`.
- **Celular em outro idioma na Alemanha, na Áustria ou no Liechtenstein:** o app abre em alemão. A exceção é o inglês, que continua em inglês, pela mesma regra de en_FR, en_IT e en_PL.
- **Suíça e Luxemburgo:** o idioma do celular decide (de, fr ou it), e as regras de hoje para quem não usa nenhum deles não mudam.

### Textos

- **Tratamento:** "du", como no Gotteslob e no Compêndio. A ortografia é a da Alemanha, com "ß". O plural alemão tem só `one` e `other`.
- **Datas:** "Donnerstag, 17. Dezember" e "Dezember 2026".
- **Orações sem texto alemão estabelecido:** vale a mesma regra do francês, do italiano e do polonês. Oração tradicional sem fonte alemã fica escondida em alemão. Isso inclui o `bendito`, que é uma devoção brasileira, e as fórmulas tradicionais marcadas "tradução nossa" no `oracoes-de.md`. As orações de intenção escritas por nós continuam, como em todos os idiomas.

### Leituras, vozes e datas

- **Leituras do dia:** só a referência, porque a Einheitsübersetzung tem direito autoral. O botão abre uma página oficial em alemão com as leituras do dia. Qual página é escolhida na Tarefa 2, conferindo que ela responde 200.
- **Vozes:** uma masculina e uma feminina, em alemão claro, na ElevenLabs. Os trechos são os mesmos dos outros idiomas. Se o custo passar de US$ 6, paro e pergunto ao dono.
- **Dia das Mães:** é o 2º domingo de maio na Alemanha, na Áustria, na Suíça e no Liechtenstein. Em Luxemburgo é diferente, e a data entra com fonte.

### Loja e site

- **Loja Play:**
  - a ficha é `de-DE`, com o nome "Rosario Vivo: Rosenkranz";
  - os preços são em euro e em franco suíço;
  - os países novos são os que ainda não estão na lista (pelo menos DE, AT e LI).
- **Site:** páginas de privacidade e de termos em alemão (`datenschutz.html` e `nutzungsbedingungen.html`), com o parágrafo da DSGVO.
- **Versão:** 1.7.0+11. Enviar só com o ok do dono.

## Fora deste trabalho

- Os outros idiomas da onda 4: holandês, croata, eslovaco, húngaro, lituano, coreano, vietnamita e indonésio.
- A Apple.
- A revisão dos textos "tradução nossa" por um falante nativo. Fica recomendada ao dono.
