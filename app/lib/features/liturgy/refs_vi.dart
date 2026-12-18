/// Referências bíblicas das leituras em vietnamita (só a referência; nunca o
/// texto do lecionário nem da Bíblia).
///
/// Estilo da página "Lời Chúa hằng ngày" do Vatican News em vietnamita e das
/// siglas da Bíblia do Nhóm Phiên Dịch Các Giờ Kinh Phụng Vụ: "Ga 3,16-18",
/// "2 Mcb 7,1.20-23.27b-29", "Cv 1,1-11", "Rm 8,31b-39" (livros numerados com
/// espaço); capítulo e versículo com "," e grupos com ".". Salmos na numeração
/// grega, a do lecionário vietnamita ("Tv 125" onde a CNBB escreve
/// "Sl 125(126)"). "e" entre grupos vira "và"; "ou" vira "hoặc"; o refrão
/// "(R. 7)" vira "(Đ. 7)" (Đáp ca); "cf." vira "x.". Ver
/// `docs/pesquisa/vi/leituras-vi.md`.
library;

/// Abreviação da CNBB → sigla vietnamita. Vários nomes trocam de lugar
/// (Jo = João → "Ga"; Ga em francês = Gálatas → "Gl"; Dt = Deuteronômio →
/// "Đnl", e "Dt" em vietnamita é Hebreus), por isso a troca é feita numa
/// única passada. Os livros escritos com espaço ("1 Jo") entram sem ele.
const _books = {
  'Gn': 'St', 'Ex': 'Xh', 'Lv': 'Lv', 'Nm': 'Ds', 'Dt': 'Đnl', //
  'Js': 'Gs', 'Jz': 'Tl', 'Rt': 'R', '1Sm': '1 Sm', '2Sm': '2 Sm',
  '1Rs': '1 V', '2Rs': '2 V', '1Cr': '1 Sb', '2Cr': '2 Sb',
  'Esd': 'Er', 'Ne': 'Nkm', 'Tb': 'Tb', 'Jt': 'Gđt', 'Est': 'Et',
  '1Mc': '1 Mcb', '2Mc': '2 Mcb', 'Jó': 'G', 'Sl': 'Tv', 'Pr': 'Cn',
  'Ecl': 'Gv', 'Ct': 'Dc', 'Sb': 'Kn', 'Eclo': 'Hc', 'Is': 'Is',
  'Jr': 'Gr', 'Lm': 'Ac', 'Br': 'Br', 'Ez': 'Ed', 'Dn': 'Đn',
  'Os': 'Hs', 'Jl': 'Ge', 'Am': 'Am', 'Ab': 'Ôv', 'Jn': 'Gn',
  'Mq': 'Mk', 'Na': 'Nk', 'Hab': 'Kb', 'Sf': 'Xp', 'Ag': 'Kg',
  'Zc': 'Dcr', 'Ml': 'Ml',
  'Mt': 'Mt', 'Mc': 'Mc', 'Lc': 'Lc', 'Jo': 'Ga', 'João': 'Ga',
  'At': 'Cv', 'Rm': 'Rm', '1Cor': '1 Cr', '2Cor': '2 Cr', 'Gl': 'Gl',
  'Ef': 'Ep', 'Fl': 'Pl', 'Cl': 'Cl', '1Ts': '1 Tx', '2Ts': '2 Tx',
  '1Tm': '1 Tm', '2Tm': '2 Tm', 'Tt': 'Tt', 'Fm': 'Plm', 'Hb': 'Dt',
  'Tg': 'Gc', '1Pd': '1 Pr', '2Pd': '2 Pr', '1Jo': '1 Ga',
  '2Jo': '2 Ga', '3Jo': '3 Ga', 'Jd': 'Gđ', 'Ap': 'Kh',
  // Algumas referências já vêm em francês (arquivos dos países francófonos).
  '1Co': '1 Cr', '2Co': '2 Cr', 'Ga': 'Gl', '1Pt': '1 Pr', '2Pt': '2 Pr',
};

/// Todas as siglas em vietnamita que [refVi] pode produzir.
final Set<String> vietnameseBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Salmo: "90(91)" ou "113A(114)" → "90" ou "113A": o lecionário vietnamita
/// escreve o número grego (o primeiro da CNBB); "[42]" é o mesmo.
final _psalmNumber = RegExp(r'(\d+[A-Z]?)[(\[]\d+[A-Z]?[)\]]');

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// estilo do lecionário vietnamita.
String refVi(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  r = r.replaceAllMapped(_psalmNumber, (m) => m[1]!);
  r = r.replaceAll(RegExp(r'\bou\b'), 'hoặc');
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => ' và ');
  r = r.replaceAllMapped(RegExp(r'\(R\.\s*'), (_) => '(Đ. ');
  r = r.replaceAll('cf.', 'x.');
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
