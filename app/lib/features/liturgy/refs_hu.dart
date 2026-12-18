/// Referências bíblicas das leituras em húngaro (só a referência; nunca o
/// texto do lecionário).
///
/// TODO(hu): trocar pelas siglas da Bíblia católica em húngaro e pela numeração
/// dos salmos do lecionário (modelo: `refs_de.dart`), com
/// `docs/pesquisa/leituras-hu.md`. Enquanto isso, a forma do inglês.
library;

import 'refs_en.dart';

/// A referência da CNBB ([refPt]) como o app em hu mostra.
String refHu(String refPt) => refEn(refPt);
