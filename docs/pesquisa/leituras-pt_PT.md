# Leituras em português de Portugal (ptPT)

Pesquisa de 16/12/2026. Só referências bíblicas; nenhum texto de lecionário foi copiado.

## Onde ler o texto completo (botão do cartão da liturgia)

Escolha: **https://liturgia.pt/liturgiadiaria/** (Secretariado Nacional de Liturgia, da Conferência Episcopal Portuguesa).

- Verificado em 16/12/2026: HTTP 200 (também `https://liturgia.pt/` e `https://www.liturgia.pt/`); a página mostra a "Liturgia diária" do dia (antífonas, orações, 1.ª leitura, salmo, evangelho, comentário e martirológio) e abre sem login.
- O endereço é fixo e a página muda com o dia, como o da CNBB no Brasil; não há parâmetro de data.
- Plano B, também verificado (HTTP 200): https://www.vaticannews.va/pt/palavra-do-dia.html (constante `vaticanNewsPtUrl`, sem uso por enquanto).

Fontes: https://liturgia.pt/liturgiadiaria/ e https://www.vaticannews.va/pt/palavra-do-dia.html.

## Abreviações bíblicas

As referências do app (`leituras.json`) estão no padrão da CNBB. Em Portugal os lecionários e a Bíblia do Secretariado Nacional de Liturgia abreviam vários livros de outro modo, então há `refs_pt_pt.dart` (`refPtPt`), que só troca o livro: At→Act, Rm→Rom, Jó→Job, Pr→Prov, Ct→Cant, Sb→Sab, Eclo→Sir, Jr→Jer, Lm→Lam, Br→Bar, Dn→Dan, Ab→Abd, Jn→Jon, Mq→Miq, Sf→Sof, Zc→Zac, Ml→Mal, Gl→Gal, Fl→Flp, 1Ts→1 Tes, 1Tm→1 Tim, Tt→Tit, Fm→Flm, Hb→Heb, 1Pd→1 Pe, Jd→Jud, 1Rs→1 Re, 1Mc→1 Mac, e o espaço nos livros numerados ("1 Cor"). Mt, Mc, Lc, Jo, Gn, Ex, Sl e outros ficam iguais. Os números de capítulo e versículo não mudam. Teste: toda `ref` e `refBreve` de `leituras.json` converte para abreviações da lista `portugueseBookAbbreviations`.

Limite: as abreviações vêm do uso conhecido da Bíblia/lecionário português, não de uma tabela oficial lida (não encontrada em linha); conferir com o Lecionário antes de publicar. A pontuação de versículos ("Mt 5, 1-12") segue a do JSON.

## Nomes

- Santoral geral: `app/assets/conteudo/pt_PT/santoral_names.json` (todos os ids do `santoral.json` mais as 2 memórias móveis), em ptPT, grafia do Acordo Ortográfico.
- Festas próprias dos 7 países: o campo `nombre` de cada `calendarios/<PAIS>.json` já está em ptPT. Teste: todo id do santoral e todo próprio dos 7 países tem nome não vazio, sem palavras do Brasil.
- Quem usa ptPT e escolhe à mão o calendário de um país de língua espanhola/inglesa recebe o nome de `nomes_pt.json` (grafia do Brasil) em vez do espanhol/inglês.

## Leituras próprias

`leituras_propias.pt_PT.json` (PT/AO Fátima, PT Santo António, ST São Tomé, TL Aitara) agora é carregado e soma-se à tabela sem sobrescrever. "PT.five_wounds_of_the_lord" não tem leituras próprias (a referência não foi confirmada): o cartão usa as do dia de semana, nunca fica vazio.
