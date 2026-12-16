# Rosário Vivo: mais idiomas em paralelo (conteúdo e pesquisa)

Data: 16/12/2026. Pedido do dono: adiantar em paralelo os idiomas das ondas 2 e 3.

Cada idioma tem o seu ramo e a sua cópia do projeto. Valem as mesmas regras do inglês (`2026-12-16-rosario-ingles-design.md`) e do espanhol (`2026-12-16-rosario-espanhol-design.md`). **O trabalho é só conteúdo e pesquisa, em arquivos novos, sem mexer no código do app.**

## Arquivos de cada idioma (troque `<l>` pelo código do idioma)

- `app/lib/l10n/app_<l>.arb`
- `app/assets/conteudo/<l>/terco.json`
- `app/assets/conteudo/<l>/oracoes.json`
- `app/assets/conteudo/<l>/novenas.json`
- `app/assets/conteudo/<l>/santos.json`
- `app/assets/conteudo/<l>/santoral_names.json`
- `docs/pesquisa/<l>/oracoes-<l>.md`
- `docs/pesquisa/<l>/calendarios/<país>.md`

## Idiomas e países

### Português de Portugal e África (`pt_PT`, ramo `plano-9-ptpt`)

**Países:** Portugal (PT), Angola (AO), Moçambique (MZ), Timor-Leste (TL), Cabo Verde (CV), Guiné-Bissau (GW) e São Tomé e Príncipe (ST).

**Conferência rigorosa:** PT, AO e MZ.

**Orações:** as orações no texto usado em Portugal (por exemplo, "Avé Maria, cheia de graça, o Senhor é convosco…") e na ortografia europeia.

**Santos:** os textos dos santos são uma adaptação ao português europeu, que é bem mais leve que uma tradução. Ficam a ortografia, o vocabulário e o tratamento ("vós" e "tu" em vez de "você"). Os fatos não mudam.

**Telas:** o arquivo `app_pt_PT.arb` só leva as chaves que mudam em relação ao português do Brasil.

### Francês (`fr`, ramo `plano-9-frances`)

**Países:**

| País | Código |
|---|---|
| França | FR |
| RD Congo | CD |
| Camarões | CM |
| Madagascar | MG |
| Burundi | BI |
| Haiti | HT |
| Costa do Marfim | CI |
| Bélgica | BE |
| Canadá (Quebec) | CA |
| Ruanda | RW |
| Burkina Faso | BF |
| Senegal | SN |
| Togo | TG |
| Benim | BJ |
| Gabão | GA |
| Congo | CG |
| Suíça | CH |
| Luxemburgo | LU |

**Conferência rigorosa:** FR, CD, BE, CA, CM e CI.

**Orações:** no texto litúrgico atual em francês ("Je vous salue, Marie…"; o Pai Nosso de 2013, com "ne nous laisse pas entrer en tentation").

### Italiano (`it`, ramo `plano-9-italiano`)

**Países:** Itália (IT), San Marino (SM), Vaticano (VA) e Suíça (CH, região italiana).

**Conferência rigorosa:** IT.

**Orações:** no texto da CEI ("Ave, o Maria, piena di grazia…"; o Pai Nosso de 2020, com "non abbandonarci alla tentazione").

### Polonês (`pl`, ramo `plano-9-polones`)

**Países:** Polônia (PL). Os poloneses no exterior usam o calendário da Polônia; essa regra é decidida na hora de ligar o idioma ao app.

**Conferência rigorosa:** PL.

**Orações:** no texto tradicional usado na Polônia ("Zdrowaś Maryjo, łaski pełna…").

## Regras

As regras do espanhol valem para todos estes idiomas:
- cada oração fixa só entra com o texto idêntico em 2 fontes oficiais;
- do calendário entram só fatos (datas, graus, nomes, referências);
- na dúvida sobre um fato, o texto fica mais curto.
