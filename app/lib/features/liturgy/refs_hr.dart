/// Referências bíblicas das leituras em croata (só a referência; nunca o
/// texto do lecionário nem da Bíblia).
///
/// Estilo do Hrvatski institut za liturgijski pastoral (hilp.hr, leituras do
/// dia da HBK): "Iv 3,16-18", "Post 49,2.8-10", "Dj 2,1-11", "Rim 8,31b-39",
/// "Lk 1,26-38", "1Kor 7,25-35" (livros numerados sem espaço, como em "1Kr",
/// "3Iv"); capítulo e versículo com "," e grupos com ".". Salmos na numeração
/// hebraica, a do lecionário croata ("Ps 72,1-2.12-13" em 18/12/2026): "Ps 72"
/// onde a CNBB escreve "Sl 71(72)". "ou" vira "ili"; "e" entre grupos de
/// versículos vira "i"; o refrão "(R. 7)" vira "(Pripj. 7)" (pripjev); "cf."
/// vira "usp."; "(gr. 1-11)" vira "(grč. 1-11)".
/// Ver `docs/pesquisa/hr/leituras-hr.md`.
library;

/// Abreviação da CNBB → sigla croata (Biblija, Kršćanska sadašnjost, e
/// lecionário da HBK). Vários nomes trocam de lugar em croata (Jo = João →
/// "Iv"; Jn = Jonas → "Jon"; Jl = Joel → "Jl"; Pr = Provérbios → "Izr";
/// Is = Isaías → "Iz"); por isso a troca é feita numa única passada.
const _books = {
  'Gn': 'Post', 'Ex': 'Izl', 'Lv': 'Lev', 'Nm': 'Br', 'Dt': 'Pnz', //
  'Js': 'Jš', 'Jz': 'Suci', 'Rt': 'Rut', '1Sm': '1Sam', '2Sm': '2Sam',
  '1Rs': '1Kr', '2Rs': '2Kr', '1Cr': '1Ljet', '2Cr': '2Ljet',
  'Esd': 'Ezr', 'Ne': 'Neh', 'Tb': 'Tob', 'Jt': 'Jdt', 'Est': 'Est',
  '1Mc': '1Mak', '2Mc': '2Mak', 'Jó': 'Job', 'Sl': 'Ps', 'Pr': 'Izr',
  'Ecl': 'Prop', 'Ct': 'Pj', 'Sb': 'Mudr', 'Eclo': 'Sir', 'Is': 'Iz',
  'Jr': 'Jr', 'Lm': 'Tuž', 'Br': 'Bar', 'Ez': 'Ez', 'Dn': 'Dn',
  'Os': 'Hoš', 'Jl': 'Jl', 'Am': 'Am', 'Ab': 'Ob', 'Jn': 'Jon',
  'Mq': 'Mih', 'Na': 'Nah', 'Hab': 'Hab', 'Sf': 'Sef', 'Ag': 'Hag',
  'Zc': 'Zah', 'Ml': 'Mal',
  'Mt': 'Mt', 'Mc': 'Mk', 'Lc': 'Lk', 'Jo': 'Iv', 'João': 'Iv',
  'At': 'Dj', 'Rm': 'Rim', '1Cor': '1Kor', '2Cor': '2Kor', 'Gl': 'Gal',
  'Ef': 'Ef', 'Fl': 'Fil', 'Cl': 'Kol', '1Ts': '1Sol', '2Ts': '2Sol',
  '1Tm': '1Tim', '2Tm': '2Tim', 'Tt': 'Tit', 'Fm': 'Flm', 'Hb': 'Heb',
  'Tg': 'Jak', '1Pd': '1Pt', '2Pd': '2Pt', '1Jo': '1Iv',
  '2Jo': '2Iv', '3Jo': '3Iv', 'Jd': 'Jd', 'Ap': 'Otk',
  // Algumas referências já vêm em francês (arquivos dos países francófonos).
  '1Co': '1Kor', '2Co': '2Kor', 'Ga': 'Gal', '1Pt': '1Pt', '2Pt': '2Pt',
};

/// Todas as siglas em croata que [refHr] pode produzir.
final Set<String> croatianBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Salmo: "90(91)" ou "113A(114)" → "91" ou "114": o lecionário croata
/// escreve o número hebraico (o que a CNBB põe entre parênteses); "[42]" é o
/// mesmo.
final _psalmNumber = RegExp(r'\d+[A-Z]?[(\[](\d+)[A-Z]?[)\]]');

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// estilo do lecionário croata.
String refHr(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  r = r.replaceAllMapped(_psalmNumber, (m) => m[1]!);
  r = r.replaceAll(RegExp(r'\bou\b'), 'ili');
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => ' i ');
  // O refrão: "(R. 7)" e as variantes dos dados "(R 33a)", "(R:.1)",
  // "(R . 1)".
  r = r.replaceAllMapped(RegExp(r'\(R(?=[\s.:])[\s.:]*'), (_) => '(Pripj. ');
  // "cf.", "Cf." e "cf" sem ponto → "usp." ("(R. cf.18a)" →
  // "(Pripj. usp. 18a)").
  r = r.replaceAllMapped(
    RegExp(r'(?<![A-Za-z])[Cc]f(?![A-Za-z])\.?\s*'),
    (_) => 'usp. ',
  );
  // Numeração grega ou hebraica entre parênteses (Eclo, Sb, Gn, Jó):
  // "(gr. 1-11)" → "(grč. 1-11)"; "(hebr. 22-33)" fica igual em croata.
  r = r.replaceAllMapped(RegExp(r'\(gr\.\s*'), (_) => '(grč. ');
  r = r.replaceAllMapped(RegExp(r'\(hebr\.\s*'), (_) => '(hebr. ');
  // Erro de digitação nos dados: "Sl 23(24),l-2" (letra l no lugar de 1).
  r = r.replaceAll(',l-', ',1-');
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
