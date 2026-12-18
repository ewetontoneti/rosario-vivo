/// Referências bíblicas das leituras em indonésio (só a referência; nunca o
/// texto do lecionário).
///
/// TODO(id): trocar pelas siglas da Bíblia católica em indonésio e pela numeração
/// dos salmos do lecionário (modelo: `refs_de.dart`), com
/// `docs/pesquisa/leituras-id.md`. Enquanto isso, a forma do inglês.
library;

import 'refs_en.dart';

/// A referência da CNBB ([refPt]) como o app em id mostra.
String refId(String refPt) => refEn(refPt);
