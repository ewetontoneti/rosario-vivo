/// Referências bíblicas das leituras em holandês (só a referência; nunca o
/// texto do lecionário).
///
/// TODO(nl): trocar pelas siglas da Bíblia católica em holandês e pela numeração
/// dos salmos do lecionário (modelo: `refs_de.dart`), com
/// `docs/pesquisa/leituras-nl.md`. Enquanto isso, a forma do inglês.
library;

import 'refs_en.dart';

/// A referência da CNBB ([refPt]) como o app em nl mostra.
String refNl(String refPt) => refEn(refPt);
