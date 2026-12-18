/// Lituano (lt): configuração do idioma. Só o agente do lituano edita este
/// arquivo. Enquanto os valores abaixo forem os padrões de [IdiomaNovo], o
/// app em lt se comporta como em inglês.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`.
library;

import 'idioma_novo.dart';

/// Países de língua lituana que o app atende.
const kLithuanianCountries = {'LT'};

// TODO(lt): ligar o idioma trocando os valores padrão (pasta de conteúdo,
// vozes, datas, páginas legais, leituras do dia, busca sem acentos,
// padroeira e Dia das Mães).
const idiomaLt = IdiomaNovo(code: 'lt', countries: kLithuanianCountries);
