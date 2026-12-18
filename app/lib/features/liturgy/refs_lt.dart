/// Referências bíblicas das leituras em lituano (só a referência; nunca o
/// texto do lecionário).
///
/// TODO(lt): trocar pelas siglas da Bíblia católica em lituano e pela numeração
/// dos salmos do lecionário (modelo: `refs_de.dart`), com
/// `docs/pesquisa/leituras-lt.md`. Enquanto isso, a forma do inglês.
library;

import 'refs_en.dart';

/// A referência da CNBB ([refPt]) como o app em lt mostra.
String refLt(String refPt) => refEn(refPt);
