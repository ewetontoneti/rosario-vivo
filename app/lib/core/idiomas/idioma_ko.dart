/// Coreano (ko): configuração do idioma. Só o agente do coreano edita este
/// arquivo. Enquanto os valores abaixo forem os padrões de [IdiomaNovo], o
/// app em ko se comporta como em inglês.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`.
library;

import 'idioma_novo.dart';

/// Países de língua coreana que o app atende.
const kKoreanCountries = {'KR'};

// TODO(ko): ligar o idioma trocando os valores padrão (pasta de conteúdo,
// vozes, datas, páginas legais, leituras do dia, busca sem acentos,
// padroeira e Dia das Mães).
const idiomaKo = IdiomaNovo(code: 'ko', countries: kKoreanCountries);
