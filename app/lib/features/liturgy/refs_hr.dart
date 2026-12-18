/// Referências bíblicas das leituras em croata (só a referência; nunca o
/// texto do lecionário).
///
/// TODO(hr): trocar pelas siglas da Bíblia católica em croata e pela numeração
/// dos salmos do lecionário (modelo: `refs_de.dart`), com
/// `docs/pesquisa/leituras-hr.md`. Enquanto isso, a forma do inglês.
library;

import 'refs_en.dart';

/// A referência da CNBB ([refPt]) como o app em hr mostra.
String refHr(String refPt) => refEn(refPt);
