# Rosário Vivo em italiano: projeto

Data: 17/12/2026. Ramo: `plano-10-italiano`, numa cópia separada em `C:\appcatolico-italiano-app`, criado a partir do `plano-9-frances` (33e699d). O ramo já tem espanhol, inglês, português de Portugal e francês.

## Por que

O dono pediu para seguir com os próximos idiomas ("vamos seguir para o proximos paises e indiomas"). O italiano é o primeiro da lista: uns 50 milhões de católicos.
- Itália, San Marino e Vaticano;
- a parte italiana da Suíça (Ticino), só para quem tem o celular em italiano.

Segue o padrão aprovado do espanhol, do inglês, de Portugal e do francês, com as mesmas regras e proibições.

## O que já está pronto (conferido, não refazer)

Trazido do ramo `plano-9-italiano` (pesquisa de 16/12, 26 commits). Os detalhes estão em `docs/pesquisa/it/` e `docs/pesquisa/calendarios-it/README.md`.
- **Conteúdo:** `app/assets/conteudo/it/`, com terço, orações, novenas, santos (366 dias mais 18 chaves próprias de SM, VA e CH) e `santoral_names.json`.
- **Orações:** conferidas em 2 rodadas. A situação de cada uma está em `docs/pesquisa/it/oracoes-it.md`.
- **Textos das telas:** `app/lib/l10n/app_it.arb`, com 199 chaves. Faltam 13, criadas depois: calendário, idioma e widget.
- **Calendários:**
  - `IT.json`, `SM.json` e `VA.json`;
  - `CH.it.names.json`, com os nomes em italiano e os próprios de Lugano para o `CH.json` que já existe (o do francês, oficial);
  - `leituras_propias.it.json`, só com referências.
- **Padroeira:** Madonna di Loreto (10/12) no lugar de Aparecida. A oração é a de São João Paulo II (10/12/1994, vatican.va), e a novena foi escrita por nós.

## Decisões (minhas; o dono delegou o "como")

- **Países:** `kItalianCountries = {IT, SM, VA}`. A Suíça entra no italiano só quando o celular está em italiano.
- **Idioma do celular:**
  - `it` → italiano, com o calendário do país (IT, SM, VA ou CH); em outro país, o `ROMANO`.
  - Outra língua em IT, SM ou VA → italiano. O inglês continua inglês, e o alemão do Tirol do Sul também vira italiano, porque não temos alemão.
  - Na Suíça: `it_CH` → italiano com o calendário CH e os nomes em italiano; `de_CH` e `rm_CH` continuam como hoje, em inglês.
- **Orações sem texto italiano estabelecido.** Mesma regra do francês: oração tradicional sem fonte italiana fica **escondida** em italiano.
  - Isso vale para a "Consacrazione alla Madonna" e para o "Benedetto e lodato sia", que é devoção brasileira.
  - As orações de intenção escritas por nós (manhã, trabalho, família etc.) ficam, porque são textos nossos, como em todos os idiomas.
- **Leituras do dia:** só a referência, porque o lecionário da CEI tem direito autoral. O botão abre a página oficial da CEI (chiesacattolica.it, liturgia del giorno), se responder 200; senão, o Vatican News em italiano.
- **Vozes:** uma masculina e uma feminina com italiano claro, na ElevenLabs.
  - Os mesmos 32 trechos.
  - Acima de US$ 6, parar e perguntar ao dono.
- **Dia das Mães:** o 2º domingo de maio na Itália, San Marino, Vaticano e Suíça, só com fonte.
- **Loja Play:**
  - ficha `it-IT`;
  - nome "Rosario Vivo: Santo Rosario", que em italiano é igual ao espanhol;
  - preços em euro e franco suíço, convertidos pela Play.
  - Países novos: Itália, e San Marino e Vaticano se a Play tiver. A Suíça já está.
- **Site:** páginas de privacidade e termos em italiano (`informativa-privacy.html` e `termini.html`), com o mesmo parágrafo do RGPD.
- **Versão:** 1.5.0+9. Enviar só com o ok do dono, depois da aprovação da 1.4.0.

## Fora deste trabalho

- Polonês e onda 4.
- Apple.
- O aviso direto da Play para o RevenueCat. Falta uma permissão no Google Cloud, e está anotado à parte.
