# Calendários em português de Portugal: pendências

## Regras de transferência não confirmadas

- **MZ e GW**: nenhuma fonte (conferência episcopal, Ordo ou gcatholic). Adotado: Epifania e Ascensão no domingo; Corpus Christi no domingo (CV, ST e TL estão no domingo; PT e AO na quinta).
- **Todos os países**: o site da Conferência Episcopal Portuguesa, da CEAST e da CEM não puderam ser abertos; vale o gcatholic 2026 ate haver o Ordo.

## Notas

- Nomes dos JSON em português de Portugal (campo `nombre`, como nos arquivos em espanhol).
- Nenhuma fonte oficial lida para o próprio de AO, MZ, CV, GW, ST e TL: **Fonte oficial pendente**.
- Oração e novena "nossa_senhora_aparecida" (mesmo id) agora são de Nossa Senhora de Fátima (novena de outubro, 5 a 13/10). O Santuário (fatima.pt) e o vatican.va não abriram (rede): texto escrito por nós a partir de factos de 1916 a 1920 e 2000/2017; **Fonte oficial pendente**. A novena de maio ("nossa_senhora_de_fatima") já existia.
- santos.json: 1119 passou a Santa Matilde de Hackeborn (martirológio, como nos ramos fr/it); chaves novas TL.our_lady_of_aitara e ST.thomas_apostle_patron_of_sao_tome.

## Carregamento no app (Tarefa 2)

Os 7 JSON são lidos por `rulesByCodeProvider` em qualquer idioma. MZ e GW continuam sem fonte confirmada (acima): ficam como estão (sem próprio, Epifania/Ascensão/Corpus no domingo). `PT.five_wounds_of_the_lord` sem leituras próprias confirmadas (usa as do dia). Link das leituras e abreviações: `docs/pesquisa/leituras-pt_PT.md`.
