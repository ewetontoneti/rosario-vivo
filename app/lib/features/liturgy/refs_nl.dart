/// Referências bíblicas das leituras em holandês (só a referência; nunca o
/// texto do lecionário nem da Willibrordvertaling).
///
/// Estilo dos lecionários católicos de língua holandesa (Países Baixos e
/// Flandres), com as siglas da Willibrordvertaling: "Joh 3,16-18",
/// "Gen 49,2.8-10", "Hand 2,1-11", "Rom 8,31b-39", "Lc 1,26-38",
/// "1 Kor 7,25-35" (livros numerados com espaço); capítulo e versículo com ","
/// sem espaço e grupos com ".". Salmos na numeração hebraica, a que o
/// lecionário holandês usa ("Ps 72" onde a CNBB escreve "Sl 71(72)"). "ou"
/// vira "of"; "e" entre grupos de versículos vira "en"; o refrão "(R. 7)" vira
/// "(Refr. 7)"; "cf." vira "vgl.". Ver `docs/pesquisa/nl/leituras-nl.md`.
library;

const _books = {
  'Gn': 'Gen', 'Ex': 'Ex', 'Lv': 'Lev', 'Nm': 'Num', 'Dt': 'Deut', //
  'Js': 'Joz', 'Jz': 'Re', 'Rt': 'Rut', '1Sm': '1 Sam', '2Sm': '2 Sam',
  '1Rs': '1 Kon', '2Rs': '2 Kon', '1Cr': '1 Kron', '2Cr': '2 Kron',
  'Esd': 'Ezra', 'Ne': 'Neh', 'Tb': 'Tob', 'Jt': 'Jdt', 'Est': 'Est',
  '1Mc': '1 Mak', '2Mc': '2 Mak', 'Jó': 'Job', 'Sl': 'Ps', 'Pr': 'Spr',
  'Ecl': 'Pred', 'Ct': 'Hgl', 'Sb': 'Wijsh', 'Eclo': 'Sir', 'Is': 'Jes',
  'Jr': 'Jer', 'Lm': 'Klaagl', 'Br': 'Bar', 'Ez': 'Ez', 'Dn': 'Dan',
  'Os': 'Hos', 'Jl': 'Joël', 'Am': 'Am', 'Ab': 'Ob', 'Jn': 'Jona',
  'Mq': 'Mi', 'Na': 'Nah', 'Hab': 'Hab', 'Sf': 'Sef', 'Ag': 'Hag',
  'Zc': 'Zach', 'Ml': 'Mal',
  'Mt': 'Mt', 'Mc': 'Mc', 'Lc': 'Lc', 'Jo': 'Joh', 'João': 'Joh',
  'At': 'Hand', 'Rm': 'Rom', '1Cor': '1 Kor', '2Cor': '2 Kor', 'Gl': 'Gal',
  'Ef': 'Ef', 'Fl': 'Fil', 'Cl': 'Kol', '1Ts': '1 Tess', '2Ts': '2 Tess',
  '1Tm': '1 Tim', '2Tm': '2 Tim', 'Tt': 'Tit', 'Fm': 'Filem', 'Hb': 'Heb',
  'Tg': 'Jak', '1Pd': '1 Petr', '2Pd': '2 Petr', '1Jo': '1 Joh',
  '2Jo': '2 Joh', '3Jo': '3 Joh', 'Jd': 'Jud', 'Ap': 'Apk',
  // Algumas referências já vêm em francês (arquivos dos países francófonos).
  '1Co': '1 Kor', '2Co': '2 Kor', 'Ga': 'Gal', '1Pt': '1 Petr',
  '2Pt': '2 Petr',
};

/// Todas as siglas em holandês que [refNl] pode produzir.
final Set<String> dutchBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Salmo: "90(91)" ou "113A(114)" → "91" ou "114": o lecionário holandês
/// escreve o número hebraico (o que a CNBB põe entre parênteses); "[42]" é o
/// mesmo.
final _psalmNumber = RegExp(r'\d+[A-Z]?[(\[](\d+)[A-Z]?[)\]]');

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// estilo dos lecionários em holandês.
String refNl(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  r = r.replaceAllMapped(_psalmNumber, (m) => m[1]!);
  r = r.replaceAll(RegExp(r'\bou\b'), 'of');
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => ' en ');
  // O refrão: "(R. 7)" e as variantes dos dados "(R 33a)", "(R:.1)",
  // "(R . 1)".
  r = r.replaceAllMapped(RegExp(r'\(R(?=[\s.:])[\s.:]*'), (_) => '(Refr. ');
  // "cf.", "Cf." e "cf" sem ponto → "vgl." ("(R. cf.18a)" →
  // "(Refr. vgl. 18a)").
  r = r.replaceAllMapped(
    RegExp(r'(?<![A-Za-z])[Cc]f(?![A-Za-z])\.?\s*'),
    (_) => 'vgl. ',
  );
  // Numeração grega ou hebraica entre parênteses (Eclo, Sb, Gn, Jó): as
  // abreviações "gr." e "hebr." já são holandesas (Grieks, Hebreeuws).
  // Erro de digitação nos dados: "Sl 23(24),l-2" (letra l no lugar de 1).
  r = r.replaceAll(',l-', ',1-');
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
