/// Referências bíblicas das leituras em eslovaco (só a referência; nunca o
/// texto do lecionário).
///
/// TODO(sk): trocar pelas siglas da Bíblia católica em eslovaco e pela numeração
/// dos salmos do lecionário (modelo: `refs_de.dart`), com
/// `docs/pesquisa/leituras-sk.md`. Enquanto isso, a forma do inglês.
library;

import 'refs_en.dart';

/// A referência da CNBB ([refPt]) como o app em sk mostra.
String refSk(String refPt) => refEn(refPt);
