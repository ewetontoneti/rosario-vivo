/// Indonésio (id): configuração do idioma. Só o agente do indonésio edita este
/// arquivo. Enquanto os valores abaixo forem os padrões de [IdiomaNovo], o
/// app em id se comporta como em inglês.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`.
library;

import 'idioma_novo.dart';

/// Países de língua indonésia que o app atende.
const kIndonesianCountries = {'ID'};

// TODO(id): ligar o idioma trocando os valores padrão (pasta de conteúdo,
// vozes, datas, páginas legais, leituras do dia, busca sem acentos,
// padroeira e Dia das Mães).
const idiomaId = IdiomaNovo(code: 'id', countries: kIndonesianCountries);
