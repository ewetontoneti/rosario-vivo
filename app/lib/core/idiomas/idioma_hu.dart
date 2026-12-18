/// Húngaro (hu): configuração do idioma. Só o agente do húngaro edita este
/// arquivo. Enquanto os valores abaixo forem os padrões de [IdiomaNovo], o
/// app em hu se comporta como em inglês.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`.
library;

import 'idioma_novo.dart';

/// Países de língua húngara que o app atende.
const kHungarianCountries = {'HU'};

// TODO(hu): ligar o idioma trocando os valores padrão (pasta de conteúdo,
// vozes, datas, páginas legais, leituras do dia, busca sem acentos,
// padroeira e Dia das Mães).
const idiomaHu = IdiomaNovo(code: 'hu', countries: kHungarianCountries);
