/// Referências bíblicas das leituras em eslovaco (só a referência; nunca o
/// texto do lecionário).
///
/// Estilo do Liturgický kalendár da Conferência Episcopal Eslovaca
/// (lc.kbs.sk), com as siglas da Bíblia católica eslovaca (SSV): "Jn 3, 16-18",
/// "Gn 49, 2. 8-10", "Sk 2, 1-11", "Rim 8, 31b-39", "Lk 1, 26-38",
/// "1 Kor 7, 25-35" (livros numerados com espaço); capítulo e versículo com
/// ", " e grupos de versículos com ". ". Salmos na numeração hebraica, a do
/// lecionário eslovaco: "Ž 72" onde a CNBB escreve "Sl 71(72)". "ou" vira
/// "alebo"; "e" entre versículos vira "+" (como em "Ž 104, 1ab+24ac");
/// "cf." vira "porov.". Ver `docs/pesquisa/sk/leituras-sk.md`.
library;

/// Abreviação da CNBB → sigla eslovaca. Vários nomes trocam de lugar (Jo =
/// João → "Jn"; Jn = Jonas → "Jon"; At = Atos → "Sk"; Pr = Provérbios →
/// "Prís"); por isso a troca é feita numa única passada. Os livros escritos
/// com espaço ("1 Jo") entram sem ele.
const _books = {
  'Gn': 'Gn', 'Ex': 'Ex', 'Lv': 'Lv', 'Nm': 'Nm', 'Dt': 'Dt', //
  'Js': 'Joz', 'Jz': 'Sdc', 'Rt': 'Rút', '1Sm': '1 Sam', '2Sm': '2 Sam',
  '1Rs': '1 Kr', '2Rs': '2 Kr', '1Cr': '1 Krn', '2Cr': '2 Krn',
  'Esd': 'Ezd', 'Ne': 'Neh', 'Tb': 'Tob', 'Jt': 'Jdt', 'Est': 'Est',
  '1Mc': '1 Mach', '2Mc': '2 Mach', 'Jó': 'Jób', 'Sl': 'Ž', 'Pr': 'Prís',
  'Ecl': 'Kaz', 'Ct': 'Pies', 'Sb': 'Múd', 'Eclo': 'Sir', 'Is': 'Iz',
  'Jr': 'Jer', 'Lm': 'Nár', 'Br': 'Bar', 'Ez': 'Ez', 'Dn': 'Dan',
  'Os': 'Oz', 'Jl': 'Joel', 'Am': 'Am', 'Ab': 'Abd', 'Jn': 'Jon',
  'Mq': 'Mich', 'Na': 'Nah', 'Hab': 'Hab', 'Sf': 'Sof', 'Ag': 'Ag',
  'Zc': 'Zach', 'Ml': 'Mal',
  'Mt': 'Mt', 'Mc': 'Mk', 'Lc': 'Lk', 'Jo': 'Jn', 'João': 'Jn',
  'At': 'Sk', 'Rm': 'Rim', '1Cor': '1 Kor', '2Cor': '2 Kor', 'Gl': 'Gal',
  'Ef': 'Ef', 'Fl': 'Flp', 'Cl': 'Kol', '1Ts': '1 Sol', '2Ts': '2 Sol',
  '1Tm': '1 Tim', '2Tm': '2 Tim', 'Tt': 'Tít', 'Fm': 'Flm', 'Hb': 'Hebr',
  'Tg': 'Jak', '1Pd': '1 Pt', '2Pd': '2 Pt', '1Jo': '1 Jn',
  '2Jo': '2 Jn', '3Jo': '3 Jn', 'Jd': 'Júd', 'Ap': 'Zjv',
  // Algumas referências já vêm em francês (arquivos dos países francófonos).
  '1Co': '1 Kor', '2Co': '2 Kor', 'Ga': 'Gal', '1Pt': '1 Pt',
  '2Pt': '2 Pt',
};

/// Todas as siglas em eslovaco que [refSk] pode produzir.
final Set<String> slovakBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Salmo: "90(91)" ou "113A(114)" → "91" ou "114": o lecionário eslovaco
/// usa a numeração hebraica (a que a CNBB põe entre parênteses); "[42]" é o
/// mesmo.
final _psalmNumber = RegExp(r'\d+[A-Z]?[(\[](\d+)[A-Z]?[)\]]');

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// estilo do lecionário eslovaco.
String refSk(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  r = r.replaceAllMapped(_psalmNumber, (m) => m[1]!);
  r = r.replaceAll(RegExp(r'\bou\b'), 'alebo');
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => '+');
  // O refrão: "(R. 7)" e as variantes dos dados "(R 33a)", "(R:.1)",
  // "(R . 1)" → "(Odp.: 7)", como o lecionário eslovaco ("Odp.: porov. 11").
  r = r.replaceAllMapped(RegExp(r'\(R(?=[\s.:])[\s.:]*'), (_) => '(Odp.: ');
  // "cf.", "Cf." e "cf" sem ponto → "porov." ("(R. cf.18a)" →
  // "(Odp.: porov. 18a)").
  r = r.replaceAllMapped(
    RegExp(r'(?<![A-Za-z])[Cc]f(?![A-Za-z])\.?\s*'),
    (_) => 'porov. ',
  );
  // Numeração grega ou hebraica entre parênteses (Eclo, Sb, Gn, Jó):
  // "(gr. 1-11)" → "(gr. 1-11)" fica; "(hebr. 22-33)" também. Só o espaço.
  r = r.replaceAllMapped(RegExp(r'\(gr\.\s*'), (_) => '(gr. ');
  r = r.replaceAllMapped(RegExp(r'\(hebr\.\s*'), (_) => '(hebr. ');
  // Erro de digitação nos dados: "Sl 23(24),l-2" (letra l no lugar de 1).
  r = r.replaceAll(',l-', ',1-');
  // Espaços do estilo eslovaco: "3,16" → "3, 16" e "2.8" → "2. 8".
  r = r.replaceAllMapped(RegExp(r'(?<=\d),(?=\d)'), (_) => ', ');
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-z])\.(?=\d)'), (_) => '. ');
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
