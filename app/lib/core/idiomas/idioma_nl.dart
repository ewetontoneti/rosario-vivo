/// Holandês (nl): configuração do idioma. Só o agente do holandês edita este
/// arquivo. Enquanto os valores abaixo forem os padrões de [IdiomaNovo], o
/// app em nl se comporta como em inglês.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`.
library;

import 'idioma_novo.dart';

/// Países de língua holandesa que o app atende.
const kDutchCountries = {'NL', 'SR'};

// TODO(nl): ligar o idioma trocando os valores padrão (pasta de conteúdo,
// vozes, datas, páginas legais, leituras do dia, busca sem acentos,
// padroeira e Dia das Mães).
const idiomaNl = IdiomaNovo(
  code: 'nl',
  countries: kDutchCountries,
  // Bélgica: o calendário BE (o mesmo do francês) com os nomes em holandês
  // de `BE.nl.names.json`.
  calendarAlsoIn: {'BE'},
);
