/// Eslovaco (sk): configuração do idioma. Só o agente do eslovaco edita este
/// arquivo. Enquanto os valores abaixo forem os padrões de [IdiomaNovo], o
/// app em sk se comporta como em inglês.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`.
library;

import 'idioma_novo.dart';

/// Países de língua eslovaca que o app atende.
const kSlovakCountries = {'SK'};

// TODO(sk): ligar o idioma trocando os valores padrão (pasta de conteúdo,
// vozes, datas, páginas legais, leituras do dia, busca sem acentos,
// padroeira e Dia das Mães).
const idiomaSk = IdiomaNovo(code: 'sk', countries: kSlovakCountries);
