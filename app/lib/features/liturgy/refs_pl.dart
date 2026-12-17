/// Referências bíblicas das leituras em polonês (só a referência; nunca o
/// texto do lecionário polonês).
///
/// Estilo do Lekcjonarz e dos sites de leituras (episkopat.pl, wiara.pl) com as
/// siglas da Biblia Tysiąclecia: "J 3,16-18", "Rdz 49,2.8-10", "Dz 2,1-11",
/// "Rz 8,31b-39", "Łk 1,26-38", "1 Kor 7,25-35" (livros numerados com espaço);
/// capítulo e versículo com "," sem espaço e grupos com ".". Salmos na
/// numeração hebraica, a do lecionário polonês: "Ps 72" onde a CNBB escreve
/// "Sl 71(72)". "ou" vira "albo"; "e" vira "i". Ver `docs/pesquisa/leituras-pl.md`.
library;

/// Abreviação da CNBB → sigla da Biblia Tysiąclecia. Vários nomes trocam de
/// lugar em polonês (Jo = João → "J"; Jn = Jonas → "Jon"; Jl = Joel → "Jl";
/// Gl = Gálatas → "Ga"; Mc = Marcos → "Mk"); por isso a troca é feita numa
/// única passada. Os livros escritos com espaço ("1 Jo") entram sem ele.
const _books = {
  'Gn': 'Rdz', 'Ex': 'Wj', 'Lv': 'Kpł', 'Nm': 'Lb', 'Dt': 'Pwt', //
  'Js': 'Joz', 'Jz': 'Sdz', 'Rt': 'Rt', '1Sm': '1 Sm', '2Sm': '2 Sm',
  '1Rs': '1 Krl', '2Rs': '2 Krl', '1Cr': '1 Krn', '2Cr': '2 Krn',
  'Esd': 'Ezd', 'Ne': 'Ne', 'Tb': 'Tb', 'Jt': 'Jdt', 'Est': 'Est',
  '1Mc': '1 Mch', '2Mc': '2 Mch', 'Jó': 'Hi', 'Sl': 'Ps', 'Pr': 'Prz',
  'Ecl': 'Koh', 'Ct': 'Pnp', 'Sb': 'Mdr', 'Eclo': 'Syr', 'Is': 'Iz',
  'Jr': 'Jr', 'Lm': 'Lm', 'Br': 'Ba', 'Ez': 'Ez', 'Dn': 'Dn', 'Os': 'Oz',
  'Jl': 'Jl', 'Am': 'Am', 'Ab': 'Ab', 'Jn': 'Jon', 'Mq': 'Mi', 'Na': 'Na',
  'Hab': 'Ha', 'Sf': 'So', 'Ag': 'Ag', 'Zc': 'Za', 'Ml': 'Ml',
  'Mt': 'Mt', 'Mc': 'Mk', 'Lc': 'Łk', 'Jo': 'J', 'João': 'J',
  'At': 'Dz', 'Rm': 'Rz', '1Cor': '1 Kor', '2Cor': '2 Kor', 'Gl': 'Ga',
  'Ef': 'Ef', 'Fl': 'Flp', 'Cl': 'Kol', '1Ts': '1 Tes', '2Ts': '2 Tes',
  '1Tm': '1 Tm', '2Tm': '2 Tm', 'Tt': 'Tt', 'Fm': 'Flm', 'Hb': 'Hbr',
  'Tg': 'Jk', '1Pd': '1 P', '2Pd': '2 P', '1Jo': '1 J', '2Jo': '2 J',
  '3Jo': '3 J', 'Jd': 'Jud', 'Ap': 'Ap',
  // Algumas referências já vêm em francês ou em italiano (arquivos dos
  // países francófonos e italianos).
  '1Co': '1 Kor', '2Co': '2 Kor', 'Ga': 'Ga', '1Pt': '1 P', '2Pt': '2 P',
};

/// Todas as siglas em polonês que [refPl] pode produzir.
final Set<String> polishBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Salmo: "90(91)" ou "113A(114)" → "91" ou "114": o lecionário polonês usa
/// a numeração hebraica (a que a CNBB põe entre parênteses); "[42]" é o mesmo.
final _psalmNumber = RegExp(r'\d+[A-Z]?[(\[](\d+)[A-Z]?[)\]]');

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// estilo do lecionário polonês.
String refPl(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  r = r.replaceAllMapped(_psalmNumber, (m) => m[1]!);
  r = r.replaceAll(RegExp(r'\bou\b'), 'albo');
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => ' i ');
  r = r.replaceAll('cf.', 'por.');
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
