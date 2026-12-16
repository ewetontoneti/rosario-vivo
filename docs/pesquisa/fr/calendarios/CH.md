# Calendário litúrgico: Suíça (dioceses de língua francesa) (CH)

**Fonte oficial pendente** (nenhuma conferência de bispos ou diretório oficial foi lido; só fontes secundárias).

Data de acesso: 16/12/2026. Só fatos (data, grau, cor, nome); nenhum texto de lecionário. Nomes no JSON em francês (campo `nombre`).

## Fontes

- https://gcatholic.org/calendar/2027/CH-fr (e 2026, 2028)
- https://api.aelf.org/v1/informations/2027-09-25/suisse (AELF, zona suisse)

## Regras adotadas

Epifania em 6/1; Ascensão na quinta; Corpus Christi na quinta-feira (27/5/2027 no gcatholic e no AELF-Suíça).

## Leituras próprias

Só solenidades e festas nacionais têm leitura em `leituras_propias.fr.json`; onde não achei lecionário nacional foi usado o Comum do Missal (marcado «commune»). Memórias usam a leitura do dia.

- CH.nicholas_of_flue_hermit: commune (saints et saintes)

## Próprio nacional no JSON (3 entradas)

- 27/04 peter_canisius_priest: Saint Pierre Canisius, prêtre et docteur de l’Église (facultativa, white)
- 22/09 maurice_and_companions_martyrs: Saint Maurice et ses compagnons, martyrs (facultativa, red)
- 25/09 nicholas_of_flue_hermit: Saint Nicolas de Flüe, ermite (solenidade, white)

## Omissões, divergências e dúvidas

- Aviso: a conferência episcopal (CES) publica calendário comum para a Suíça inteira em vários idiomas; só foi usada a versão em francês, dioceses de Lausanne-Genève-Fribourg, Sion e Bâle (francófonos).
- Epifania 6/1 e Corpus Christi na quinta vêm do gcatholic. A zona «suisse» do AELF discorda (mostra Epifania no domingo), por isso é só uma conferência parcial; marcar como pendente.
- São Nicolau de Flüe (25/9) é solenidade na Suíça (AELF-Suíça e gcatholic). São Maurício (22/9, AELF-Suíça) e São Pedro Canísio (27/4, AELF-Suíça) como facultativos.
- O arquivo CH.json pode ser reaproveitado por outros idiomas (alemão, italiano) com os mesmos ids; só muda o campo «nombre».
