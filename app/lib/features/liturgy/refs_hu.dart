/// Referências bíblicas das leituras em húngaro (só a referência; nunca o
/// texto do lecionário nem da Bíblia da Szent István Társulat).
///
/// Estilo do Igenaptár da Conferência dos Bispos da Hungria
/// (igenaptar.katolikus.hu), com as siglas da Bíblia católica húngara (Szent
/// István Társulat): "Jn 3,16-18", "Ter 49,2.8-10", "ApCsel 2,1-11",
/// "Róm 8,31b-39", "Lk 1,26-38", "1Kor 7,25-35" (livros numerados sem
/// espaço); capítulo e versículo com "," sem espaço e grupos com ".". Salmos na
/// numeração da Vulgata, a do lecionário húngaro ("Zsolt 71" no Igenaptár de
/// 1/12/2026, onde a Bíblia hebraica tem o salmo 72): é o número que a CNBB
/// escreve primeiro ("Sl 71(72)" → "Zsolt 71"). "ou" vira "vagy"; "e" entre
/// grupos de versículos vira "és"; o refrão "(R. 7)" vira "(V. 7)" (válasz);
/// "cf." vira "vö."; "(gr. 1-11)" vira "(gör. 1-11)". Ver
/// `docs/pesquisa/hu/leituras-hu.md`.
library;

/// Abreviação da CNBB → sigla da Bíblia católica húngara. Vários nomes trocam
/// de lugar em húngaro (Jo = João → "Jn"; Jn = Jonas → "Jón"; Jl = Joel →
/// "Jo"; Jt = Judite → "Jud"; Jd = Judas → "Júd"); por isso a troca é feita
/// numa única passada. Os livros escritos com espaço ("1 Jo") entram sem ele.
const _books = {
  'Gn': 'Ter', 'Ex': 'Kiv', 'Lv': 'Lev', 'Nm': 'Szám', 'Dt': 'MTörv', //
  'Js': 'Józs', 'Jz': 'Bír', 'Rt': 'Rut', '1Sm': '1Sám', '2Sm': '2Sám',
  '1Rs': '1Kir', '2Rs': '2Kir', '1Cr': '1Krón', '2Cr': '2Krón',
  'Esd': 'Ezd', 'Ne': 'Neh', 'Tb': 'Tób', 'Jt': 'Jud', 'Est': 'Eszt',
  '1Mc': '1Mak', '2Mc': '2Mak', 'Jó': 'Jób', 'Sl': 'Zsolt', 'Pr': 'Péld',
  'Ecl': 'Préd', 'Ct': 'Én', 'Sb': 'Bölcs', 'Eclo': 'Sir', 'Is': 'Iz',
  'Jr': 'Jer', 'Lm': 'Siral', 'Br': 'Bár', 'Ez': 'Ez', 'Dn': 'Dán',
  'Os': 'Oz', 'Jl': 'Jo', 'Am': 'Ám', 'Ab': 'Abd', 'Jn': 'Jón',
  'Mq': 'Mik', 'Na': 'Náh', 'Hab': 'Hab', 'Sf': 'Szof', 'Ag': 'Ag',
  'Zc': 'Zak', 'Ml': 'Mal',
  'Mt': 'Mt', 'Mc': 'Mk', 'Lc': 'Lk', 'Jo': 'Jn', 'João': 'Jn',
  'At': 'ApCsel', 'Rm': 'Róm', '1Cor': '1Kor', '2Cor': '2Kor', 'Gl': 'Gal',
  'Ef': 'Ef', 'Fl': 'Fil', 'Cl': 'Kol', '1Ts': '1Tessz', '2Ts': '2Tessz',
  '1Tm': '1Tim', '2Tm': '2Tim', 'Tt': 'Tit', 'Fm': 'Filem', 'Hb': 'Zsid',
  'Tg': 'Jak', '1Pd': '1Pét', '2Pd': '2Pét', '1Jo': '1Jn', '2Jo': '2Jn',
  '3Jo': '3Jn', 'Jd': 'Júd', 'Ap': 'Jel',
  // Algumas referências já vêm em francês (arquivos dos países francófonos).
  '1Co': '1Kor', '2Co': '2Kor', 'Ga': 'Gal', '1Pt': '1Pét', '2Pt': '2Pét',
};

/// Todas as siglas em húngaro que [refHu] pode produzir.
final Set<String> hungarianBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Salmo: "90(91)" ou "113A(114)" → "90" ou "113A": o lecionário húngaro usa
/// a numeração da Vulgata (a que a CNBB escreve primeiro); "[42]" é o mesmo.
final _psalmNumber = RegExp(r'(\d+[A-Z]?)[(\[]\d+[A-Z]?[)\]]');

/// A referência da CNBB ([refPt]) como o app em hu mostra (estilo do
/// Igenaptár).
String refHu(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  r = r.replaceAllMapped(_psalmNumber, (m) => m[1]!);
  r = r.replaceAll(RegExp(r'\bou\b'), 'vagy');
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => ' és ');
  // O refrão: "(R. 7)" e as variantes dos dados "(R 33a)", "(R:.1)",
  // "(R . 1)".
  r = r.replaceAllMapped(RegExp(r'\(R(?=[\s.:])[\s.:]*'), (_) => '(V. ');
  // "cf.", "Cf." e "cf" sem ponto → "vö." ("(R. cf.18a)" → "(V. vö. 18a)").
  r = r.replaceAllMapped(
    RegExp(r'(?<![A-Za-z])[Cc]f(?![A-Za-z])\.?\s*'),
    (_) => 'vö. ',
  );
  // Numeração grega ou hebraica entre parênteses (Eclo, Sb, Gn, Jó):
  // "(gr. 1-11)" → "(gör. 1-11)", "(hebr. 22-33)" → "(héb. 22-33)".
  r = r.replaceAllMapped(RegExp(r'\(gr\.\s*'), (_) => '(gör. ');
  r = r.replaceAllMapped(RegExp(r'\(hebr\.\s*'), (_) => '(héb. ');
  // Erro de digitação nos dados: "Sl 23(24),l-2" (letra l no lugar de 1).
  r = r.replaceAll(',l-', ',1-');
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
