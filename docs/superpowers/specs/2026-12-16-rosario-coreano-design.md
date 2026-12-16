# Rosário Vivo em coreano: projeto de conteúdo (onda 4)

Data: 16/12/2026. Ramo: `plano-10-coreano`. Só conteúdo e pesquisa; nenhum código foi alterado.

## País e conferência

- País: Coreia do Sul (código KR). Idioma: coreano (`ko`).
- Conferência de bispos: Conferência Episcopal da Coreia (CBCK, 한국천주교주교회의, cbck.or.kr). Portal oficial de apoio: Goodnews (catholic.or.kr), com a 가톨릭 기도서 completa e a liturgia diária (missa.cbck.or.kr).

## Decisões sobre o texto das orações

- Orações fixas (Sinal da Cruz, Pai-Nosso, Ave-Maria, Glória, Credo, atos de fé/esperança/caridade, ato de contrição, Ângelus, Regina Caeli, oração ao Espírito Santo, refeições, Sub tuum praesidium): texto atual da CBCK, tirado do site cbck.or.kr e da 가톨릭 기도서 do Goodnews. Registro por oração em `docs/pesquisa/ko/oracoes-ko.md`.
- Orações devocionais brasileiras sem equivalente coreano fixo (oferecimento, agradecimento, santos locais etc.): tradução natural nossa, marcada TRADUÇÃO NOSSA. Quando a Igreja coreana tem uma oração oficial equivalente (oferecimento do dia, ao acordar, à noite, ato de contrição, consagração a Nossa Senhora, Oração de Fátima = 구원을 비는 기도), usamos a oficial no mesmo id.
- Estilo: honorífico arcaico do Missal (~나이다, ~소서). Interface em 해요체 gentil.
- Terço coreano termina com a 성모 찬송 (Salve Rainha) e a Misericórdia usa os textos oficiais de 하느님 자비를 구하는 기도.
- Contagem: 20 CONFIRMADA, 9 UMA FONTE, 32 TRADUÇÃO NOSSA (as 61 orações); mais 5 do terço.
- Nenhum versículo bíblico foi copiado (a tradução católica coreana é protegida): só referências com as abreviações católicas.

## Padroeira nacional (id `nossa_senhora_aparecida`)

Escolhida: **원죄 없이 잉태되신 복되신 동정 마리아, 한국 교회의 수호자** (Imaculada Conceição, 8/12; título oficial da solenidade na Coreia). Oração composta com a antífona do Goodnews (Legio) e a oração coleta da solenidade (missa.cbck.or.kr, 2020 e 2025, texto idêntico). A novena do mesmo id é original (fatos: 1784 primeiro batizado coreano, 1839 perseguição, 1984 canonização dos 103 mártires, 1854 dogma; nada que não esteja em fontes oficiais) com `festa` 8/12. O santo José, outro padroeiro, tem sua novena própria (`sao_jose`).

## Entregas

1. `app/lib/l10n/app_ko.arb` (199 chaves, mesma estrutura do pt; ciclo dominical A/B/C vira 가/나/다해).
2. `app/assets/conteudo/ko/terco.json`, `oracoes.json` (61, mesmos ids/categorias).
3. `app/assets/conteudo/ko/novenas.json` (15, mesmos ids; textos mais curtos que o pt).
4. `app/assets/conteudo/ko/santoral_names.json` (231 ids iguais ao espanhol).
5. `docs/pesquisa/ko/oracoes-ko.md`.

## Pontos em aberto

- Revisão humana (padre ou falante nativo) das 32 orações TRADUÇÃO NOSSA, das novenas e dos nomes do santoral (grafia de nomes de santos segue o uso católico coreano, mas não foi conferida contra o calendário oficial).
- Nome do app: mantivemos "Rosário Vivo" em letras latinas; avaliar um nome coreano (예: 살아 있는 묵주기도) e as palavras-chave da loja.
- "Terço" virou 묵주기도 (5단). "Rosário completo" (`rosaryFull`) virou 묵주기도 전체; conferir se faz sentido no fluxo.
- Vozes em coreano (ElevenLabs) e áudios: dependem do gerador; os nomes Leo/Elena foram mantidos.
- Ainda não feitos: `santos.json` (366 dias) e calendário nacional da Coreia (por exemplo, 20/9 mártires coreanos como solenidade, 8/12 como solenidade do padroeiro, domingo da Páscoa etc.).
- Datas do convite de oferta: `offeringInviteMothersDay` fala de 어버이날 (8/5); `offeringInviteAparecida` virou o convite do padroeiro (8/12), que coincide com a Imaculada; definir qual usar.
- Símbolos ○ ● nos textos de diálogo: conferir renderização na fonte coreana do app.
- Leitura do dia: o botão "ler no site da CNBB" aponta para o site da CBCK (missa.cbck.or.kr); confirmar o link e a licença.
