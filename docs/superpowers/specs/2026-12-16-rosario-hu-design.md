# Rosário Vivo em húngaro (hu): desenho curto

Data: 16/12/2026. Ramo: plano-10-hungaro. Escopo desta onda: só conteúdo e pesquisa (arb, terço, orações, novenas, nomes do santoral). Sem mudança de código.

## Países e língua
- País principal: Hungria (HU). Uma única versão `hu` para todos.
- Comunidades de língua húngara fora da Hungria (só nota, sem versão separada): Romênia (Transilvânia, inclui Csíksomlyó), Eslováquia (Felvidék), Sérvia (Voivodina), Ucrânia (Kárpátalja). Usam os mesmos textos de oração (mesmos livros).
- Conferência principal: Magyar Katolikus Püspöki Konferencia (MKPK, katolikus.hu).

## Marca
- Nome mantido como "Rosário Vivo" (sem tradução), porque "Élő Rózsafüzér" é o nome de um movimento católico existente (Rosário Vivo/Living Rosary) e causaria confusão. Decisão do dono pendente.

## Textos fixos das orações
- Padrão: texto atual do Compêndio do Catecismo em húngaro (vatican.va), conferido com páginas católicas húngaras (Éneklő Egyház, arquidiocese de Pozsony, capelania de Budapeste, juventude da MKPK). Detalhes em docs/pesquisa/hu/oracoes-hu.md.
- Contagem: 64 orações (61 do app + 3 do terço da Misericórdia): 10 CONFIRMADA, 10 UMA FONTE, 44 TRADUÇÃO NOSSA.
- Decisões: Sinal da Cruz na forma curta oficial ("Az Atya, a Fiú és a Szentlélek nevében. Ámen."); Pai-Nosso "Mi Atyánk" sem doxologia; Ave-Maria "kegyelemmel teljes" (forma do Compêndio e da maioria das fontes; a variante antiga "malaszttal teljes" foi encontrada em uma fonte e não foi usada); Salve Regina na forma de hino "Mennyországnak királynéja"; Regina Caeli "Mennynek Királyné asszonya"; ortografia "Ámen".
- Devoções sem fórmula fixa colacionada (oferecimentos, orações do dia, santos, litania de Loreto, São Francisco, Veni Sancte, terço da Misericórdia): redação nossa, marcada TRADUÇÃO NOSSA, para revisão por falante nativo.
- Títulos dos mistérios em húngaro com referências bíblicas húngaras (Lk, Mt, Jn, Mk, ApCsel, Jel).

## Padroeiro nacional (id nossa_senhora_aparecida)
- Escolhido: Magyarok Nagyasszonya (Patrona Hungariae), festa em 8 de outubro. A festa da novena foi mudada para 10/08.
- Fonte oficial da oração: não encontrada (nenhum texto da MKPK ou do Magyar Kurír acessível pela busca). A oração e a novena são texto original nosso, só com fatos (Santo Estêvão e a oferta do país a Maria, Boldogasszony, santos húngaros, Máriapócs 1696/1715, santuários, húngaros além das fronteiras). Pendente de revisão e de busca de texto oficial.
- O santoral mantém o id our_lady_of_aparecida com o nome literal; no calendário húngaro essa memória não existe e deve ser tratada na onda do calendário.

## Interface (app_hu.arb)
- 199 chaves, mesma estrutura e mesmos marcadores do app_pt.arb. Tratamento "te". Sem valores em reais (a oferta usa o preço da loja).
- Dia das Mães = Anyák napja; mês de Maria (maio) e do Rosário (outubro) mantidos.
- Locução de áudio: as vozes Leo/Elena precisam gerar o áudio em húngaro (não coberto nesta onda).

## Perguntas em aberto
1. Dono aprova manter "Rosário Vivo" como nome na Hungria?
2. Revisor nativo para as 44 orações TRADUÇÃO NOSSA e para as novenas (texto longo, redação nossa).
3. Procurar o texto oficial de oração a Magyarok Nagyasszonya (MKPK, Magyar Kurír) e o texto do Missal húngaro (Szent István Társulat) para trocar UMA FONTE por CONFIRMADA.
4. Próximos pacotes: santos.json (366 dias) e calendário nacional húngaro (Szent István 20/8, Szent Imre, data a confirmar, Szent Erzsébet, Szent Margit, Magyarok Nagyasszonya 8/10).
5. Áudio em húngaro (vozes) e licença das fontes de leitura.
