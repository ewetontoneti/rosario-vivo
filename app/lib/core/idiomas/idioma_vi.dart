/// Vietnamita (vi): configuração do idioma. Só o agente do vietnamita edita este
/// arquivo. Enquanto os valores abaixo forem os padrões de [IdiomaNovo], o
/// app em vi se comporta como em inglês.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`.
library;

import 'idioma_novo.dart';

/// Países de língua vietnamita que o app atende.
const kVietnameseCountries = {'VN'};

// TODO(vi): ligar o idioma trocando os valores padrão (pasta de conteúdo,
// vozes, datas, páginas legais, leituras do dia, busca sem acentos,
// padroeira e Dia das Mães).
const idiomaVi = IdiomaNovo(code: 'vi', countries: kVietnameseCountries);
