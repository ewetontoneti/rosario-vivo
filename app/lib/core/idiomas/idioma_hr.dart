/// Croata (hr): configuração do idioma. Só o agente do croata edita este
/// arquivo. Enquanto os valores abaixo forem os padrões de [IdiomaNovo], o
/// app em hr se comporta como em inglês.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`.
library;

import 'idioma_novo.dart';

/// Países de língua croata que o app atende.
const kCroatianCountries = {'HR', 'BA'};

// TODO(hr): ligar o idioma trocando os valores padrão (pasta de conteúdo,
// vozes, datas, páginas legais, leituras do dia, busca sem acentos,
// padroeira e Dia das Mães).
const idiomaHr = IdiomaNovo(code: 'hr', countries: kCroatianCountries);
