# Rosário Vivo em polonês: projeto

Data: 17/12/2026. Ramo: `plano-11-polones`, numa cópia separada em `C:\appcatolico-polones-app`, criado a partir do `plano-10-italiano` (f2b7c0d). O ramo já tem espanhol, inglês, português de Portugal, francês e italiano.

## Por que

O dono pediu para seguir com o polonês ("ok, pode seguir com o polonês"). A Polônia tem mais de 30 milhões de católicos e forte devoção ao terço, à Matka Boża Częstochowska, a São João Paulo II e à Divina Misericórdia.

Segue o padrão aprovado dos idiomas anteriores, com as mesmas regras e proibições.

## O que já está pronto (conferido, não refazer)

Trazido do ramo `plano-9-polones` (pesquisa de 16/12). Os detalhes estão em `docs/pesquisa/pl/` e `docs/pesquisa/calendarios-pl/pl.md`.
- **Conteúdo:** `app/assets/conteudo/pl/`, com terço, orações, novenas, santos e `santoral_names.json`.
- **Orações:** conferidas em 2 rodadas. A situação de cada uma está em `docs/pesquisa/pl/oracoes-pl.md`.
- **Textos das telas:** `app/lib/l10n/app_pl.arb`, com 199 chaves. Faltam 14, criadas depois: calendário, idioma e widget.
- **Calendário:** `PL.json` (36 próprios, conferidos com o Ordo de Poznań 2023/24) e `leituras_propias.pl.json`, só com referências.
- **Padroeira:** Matka Boża Częstochowska, Królowa Polski, no lugar de Aparecida. Os ids `nossa_senhora_aparecida` ficam, com título e texto de Częstochowa (Apel Jasnogórski, vatican.va). Festa em 26/8, então a novena vai de 17 a 25/8.

## Decisões (minhas; o dono delegou o "como")

- **Países:** `kPolishCountries = {PL}`.
- **Idioma do celular:**
  - `pl` → polonês, com o calendário PL na Polônia; em outro país, o `ROMANO`.
  - Outra língua na Polônia → polonês, menos o inglês, que continua inglês (mesma regra de en_FR, en_IT).
- **Plural polonês:** o polonês tem 3 formas (1, 2–4, 5+). As mensagens com número no `app_pl.arb` usam `{n, plural, one{} few{} many{} other{}}`.
- **Orações sem texto polonês estabelecido.** Mesma regra do francês e do italiano: oração tradicional sem fonte polonesa fica **escondida** em polonês.
  - Isso vale para `consagracao_a_nossa_senhora` e para `bendito`, que é devoção brasileira.
  - As orações de intenção escritas por nós ficam, como em todos os idiomas.
- **Leituras do dia:** só a referência, porque o lecionário polonês (Pallottinum) tem direito autoral. O botão abre uma página oficial em polonês: a da Conferência Episcopal, se existir e responder 200; senão, o Vatican News em polonês (Ewangelia dnia).
- **Vozes:** uma masculina e uma feminina com polonês claro, na ElevenLabs. Os mesmos trechos. Acima de US$ 6, parar e perguntar ao dono.
- **Dia das Mães:** 26 de maio (Dzień Matki), com fonte.
- **Loja Play:**
  - ficha `pl-PL`;
  - nome "Rosario Vivo: Święty Różaniec" (29 caracteres);
  - preços em złoty, convertidos pela Play.
  - País novo: Polônia.
- **Site:** páginas de privacidade e termos em polonês (`polityka-prywatnosci.html` e `regulamin.html`), com o parágrafo do RODO (o RGPD em polonês).
- **Versão:** 1.6.0+10. Enviar só com o ok do dono, depois da aprovação da 1.5.0.

## Fora deste trabalho

- Onda 4 (alemão, holandês, croata, eslovaco, húngaro, lituano, coreano, vietnamita, indonésio).
- Apple.
