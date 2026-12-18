/// Referências bíblicas das leituras em coreano (só a referência; nunca o
/// texto do lecionário).
///
/// TODO(ko): trocar pelas siglas da Bíblia católica em coreano e pela numeração
/// dos salmos do lecionário (modelo: `refs_de.dart`), com
/// `docs/pesquisa/leituras-ko.md`. Enquanto isso, a forma do inglês.
library;

import 'refs_en.dart';

/// A referência da CNBB ([refPt]) como o app em ko mostra.
String refKo(String refPt) => refEn(refPt);
