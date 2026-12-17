# Rosário Vivo em francês: projeto

Data: 17/12/2026. Ramo: `plano-9-frances`, numa cópia separada em `C:\appcatolico-frances`. O ramo já tem espanhol, inglês e português de Portugal (merge f1b7df4).

## Por que

O dono escolheu o francês como próximo idioma ("pode começar"). São uns 80 milhões de católicos:
- **França, Bélgica, Suíça, Luxemburgo, Canadá (Quebec) e Haiti;**
- **África francófona:** R.D. Congo, Camarões, Costa do Marfim, Madagascar, Burundi, Ruanda, Burkina Faso, Senegal, Togo, Benim, Gabão e Congo.

Segue o padrão aprovado do espanhol, do inglês e de Portugal, com as mesmas regras e proibições.

## O que já está pronto (conferido, não refazer)

- **Conteúdo:** `app/assets/conteudo/fr/`, com terço, orações, novenas, santos (366 dias) e `santoral_names.json`.
  - Nomes conferidos com a AELF.
  - 13 datas acertadas pelo Calendário Romano Geral.
- **Orações:** 3 rodadas de conferência. O resultado:
  - 20 orações com 2 fontes;
  - 15 com 1 fonte oficial;
  - 3 tradicionais sem fonte. Essas 3 ficam **escondidas** em francês, por regra já decidida: "Offrande du jour", o final de "Viens Esprit Saint" e "Jésus doux et humble".
- **Textos das telas:** `app/lib/l10n/app_fr.arb`, com 199 chaves. Faltam as 12 criadas depois.
- **Calendários dos 18 países:**
  - FR, BE, CH, LU e CA foram conferidos com o ordo oficial (liturgie.catholique.fr).
  - HT e os 12 países africanos não têm fonte oficial. Usam o Calendário Romano Geral mais o que a pesquisa achou, e isso fica anotado.
- **Canadá:** o `CA.json` é o do inglês. A versão em francês foi guardada como `CA.fr.json`. Vira um arquivo só de nomes em francês, como o `US.en.names.json`.

## Decisões (minhas; o dono delegou o "como")

- **Países:** `kFrenchCountries = {FR, BE, CH, LU, CA, HT, CD, CM, CI, MG, BI, RW, BF, SN, TG, BJ, GA, CG}`.
- **Idioma do celular:**
  - `fr` → francês, com o calendário do país, se estiver na lista, ou senão o `ROMANO`.
  - Outra língua num país francófono, como lingala, wolof, kinyarwanda ou malgaxe, → francês.
  - No Canadá, quem está em outra língua continua no inglês.
- **Padroeira:** onde o Brasil tem Aparecida, o francês usa Nossa Senhora de Lourdes, devoção comum a todo o mundo francófono. O calendário de cada país continua com os seus próprios patronos.
- **Leituras do dia:**
  - AELF (aelf.org) na França, Bélgica, Suíça, Luxemburgo, África e Haiti;
  - no Canadá, a página oficial da conferência canadense, se houver uma estável; senão, a AELF.
- **Vozes:** uma masculina e uma feminina com francês claro (sotaque da França), na ElevenLabs.
  - Os mesmos 32 trechos.
  - Acima de US$ 6, parar e perguntar ao dono.
- **Dia das Mães:** o de cada país, só com fonte. Na França é o último domingo de maio, que vira o 1º domingo de junho quando cai no Pentecostes.
- **Loja Play:**
  - fichas `fr-FR` e `fr-CA`;
  - nome "Rosario Vivo : Saint Rosaire", no mesmo padrão de "Rosario Vivo: Santo Rosario" e "Holy Rosary";
  - preços em euro, dólar canadense e franco CFA, convertidos pela Play.
- **Versão:** 1.4.0+8. Enviar só depois da aprovação da 1.3.0 e com o ok do dono.

## Fora deste trabalho

- Italiano, polonês e onda 4.
- Apple.
- Páginas do site em francês, porque as de inglês servem.
