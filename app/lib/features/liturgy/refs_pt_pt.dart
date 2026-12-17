/// Referências bíblicas das leituras em português de Portugal (só a
/// referência; nunca o texto do lecionário).
///
/// As referências do app vêm no padrão da CNBB (Brasil). Os lecionários e a
/// Bíblia usados em Portugal (Secretariado Nacional de Liturgia) abreviam
/// vários livros de outro modo: "Act" (Actos), "Rom", "Zac", "Miq", "Sof",
/// "Prov", "Sab", "Jer", "Job", "Cant", "Flp", "1 Re", "1 Pe", "1 Mac"...
/// Os números dos versículos ficam como estão. Ver
/// `docs/pesquisa/leituras-pt_PT.md`.
library;

/// Abreviação da CNBB → abreviação usada em Portugal. "Jn" (Jonas) e "Jo"
/// (João) não se confundem; a troca é numa única passada.
const _books = {
  'Gn': 'Gn', 'Ex': 'Ex', 'Lv': 'Lv', 'Nm': 'Nm', 'Dt': 'Dt', //
  'Js': 'Js', 'Jz': 'Jz', 'Rt': 'Rt', '1Sm': '1 Sm', '2Sm': '2 Sm',
  '1Rs': '1 Re', '2Rs': '2 Re', '1Cr': '1 Cr', '2Cr': '2 Cr',
  'Esd': 'Esd', 'Ne': 'Ne', 'Tb': 'Tb', 'Jt': 'Jt', 'Est': 'Est',
  '1Mc': '1 Mac', '2Mc': '2 Mac', 'Jó': 'Job', 'Sl': 'Sl', 'Pr': 'Prov',
  'Ecl': 'Ecl', 'Ct': 'Cant', 'Sb': 'Sab', 'Eclo': 'Sir', 'Is': 'Is',
  'Jr': 'Jer', 'Lm': 'Lam', 'Br': 'Bar', 'Ez': 'Ez', 'Dn': 'Dan', 'Os': 'Os',
  'Jl': 'Jl', 'Am': 'Am', 'Ab': 'Abd', 'Jn': 'Jon', 'Mq': 'Miq', 'Na': 'Na',
  'Hab': 'Hab', 'Sf': 'Sof', 'Ag': 'Ag', 'Zc': 'Zac', 'Ml': 'Mal',
  'Mt': 'Mt', 'Mc': 'Mc', 'Lc': 'Lc', 'Jo': 'Jo', 'João': 'Jo',
  'At': 'Act', 'Rm': 'Rom', '1Cor': '1 Cor', '2Cor': '2 Cor', 'Gl': 'Gal',
  'Ef': 'Ef', 'Fl': 'Flp', 'Cl': 'Col', '1Ts': '1 Tes', '2Ts': '2 Tes',
  '1Tm': '1 Tim', '2Tm': '2 Tim', 'Tt': 'Tit', 'Fm': 'Flm', 'Hb': 'Heb',
  'Tg': 'Tg', '1Pd': '1 Pe', '2Pd': '2 Pe', '1Jo': '1 Jo', '2Jo': '2 Jo',
  '3Jo': '3 Jo', 'Jd': 'Jud', 'Ap': 'Ap',
};

/// Todas as abreviações que [refPtPt] pode produzir.
final Set<String> portugueseBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Converte uma referência escrita no padrão da CNBB para o de Portugal.
String refPtPt(String refBr) =>
    refBr.trim().replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
