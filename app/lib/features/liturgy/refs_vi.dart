/// Referências bíblicas das leituras em vietnamita (só a referência; nunca o
/// texto do lecionário).
///
/// TODO(vi): trocar pelas siglas da Bíblia católica em vietnamita e pela numeração
/// dos salmos do lecionário (modelo: `refs_de.dart`), com
/// `docs/pesquisa/leituras-vi.md`. Enquanto isso, a forma do inglês.
library;

import 'refs_en.dart';

/// A referência da CNBB ([refPt]) como o app em vi mostra.
String refVi(String refPt) => refEn(refPt);
