/// Referências bíblicas das leituras em lituano (só a referência; nunca o
/// texto do lecionário nem da Bíblia).
///
/// Estilo do Liturginis kalendorius (lk.katalikai.lt) e dos lecionários
/// lituanos, com as siglas da Bíblia católica lituana: "Jn 3, 16–18",
/// "Pr 49, 2. 8–10", "Apd 2, 1–11", "1 Kor 7, 25–35", "1 Jn 1, 5 – 2, 2".
/// Capítulo e versículo com ", " (vírgula e espaço), intervalos com "–" e
/// grupos com ". ". Salmos na numeração hebraica ("Ps 72, 1–2. 12–13"), a do
/// lecionário lituano: "Ps 72" onde a CNBB escreve "Sl 71(72)". "ou" vira
/// "arba"; "e" entre versículos vira "ir"; o refrão "(R. 7)" vira "(P. 7)"
/// (priegiesmis). Ver `docs/pesquisa/lt/leituras-lt.md`.
library;

/// Abreviação da CNBB → sigla lituana. Vários nomes trocam de lugar (Pr =
/// Provérbios → "Pat", mas Gn → "Pr"; Jo = João → "Jn", Jn = Jonas → "Jon";
/// Is → "Iz"); por isso a troca é feita numa única passada. Os livros
/// escritos com espaço ("1 Jo") entram sem ele.
const _books = {
  'Gn': 'Pr', 'Ex': 'Iš', 'Lv': 'Kun', 'Nm': 'Sk', 'Dt': 'Įst', //
  'Js': 'Joz', 'Jz': 'Ts', 'Rt': 'Rut', '1Sm': '1 Sam', '2Sm': '2 Sam',
  '1Rs': '1 Kar', '2Rs': '2 Kar', '1Cr': '1 Kr', '2Cr': '2 Kr',
  'Esd': 'Ezd', 'Ne': 'Neh', 'Tb': 'Tob', 'Jt': 'Jdt', 'Est': 'Est',
  '1Mc': '1 Mak', '2Mc': '2 Mak', 'Jó': 'Job', 'Sl': 'Ps', 'Pr': 'Pat',
  'Ecl': 'Koh', 'Ct': 'Gg', 'Sb': 'Išm', 'Eclo': 'Sir', 'Is': 'Iz',
  'Jr': 'Jer', 'Lm': 'Rd', 'Br': 'Bar', 'Ez': 'Ez', 'Dn': 'Dan',
  'Os': 'Oz', 'Jl': 'Jl', 'Am': 'Am', 'Ab': 'Abd', 'Jn': 'Jon',
  'Mq': 'Mch', 'Na': 'Nah', 'Hab': 'Hab', 'Sf': 'Sof', 'Ag': 'Ag',
  'Zc': 'Zch', 'Ml': 'Mal',
  'Mt': 'Mt', 'Mc': 'Mk', 'Lc': 'Lk', 'Jo': 'Jn', 'João': 'Jn',
  'At': 'Apd', 'Rm': 'Rom', '1Cor': '1 Kor', '2Cor': '2 Kor', 'Gl': 'Gal',
  'Ef': 'Ef', 'Fl': 'Fil', 'Cl': 'Kol', '1Ts': '1 Tes', '2Ts': '2 Tes',
  '1Tm': '1 Tim', '2Tm': '2 Tim', 'Tt': 'Tit', 'Fm': 'Fm', 'Hb': 'Žyd',
  'Tg': 'Jok', '1Pd': '1 Pt', '2Pd': '2 Pt', '1Jo': '1 Jn',
  '2Jo': '2 Jn', '3Jo': '3 Jn', 'Jd': 'Jud', 'Ap': 'Apr',
  // Algumas referências já vêm em francês (arquivos dos países francófonos).
  '1Co': '1 Kor', '2Co': '2 Kor', 'Ga': 'Gal', '1Pt': '1 Pt', '2Pt': '2 Pt',
};

/// Todas as siglas em lituano que [refLt] pode produzir.
final Set<String> lithuanianBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Salmo: "90(91)" ou "113A(114)" → "91" ou "114": o lecionário lituano
/// escreve o número hebraico (o que a CNBB põe entre parênteses).
final _psalmNumber = RegExp(r'\d+[A-Z]?[(\[](\d+)[A-Z]?[)\]]');

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// estilo dos lecionários lituanos.
String refLt(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  r = r.replaceAllMapped(_psalmNumber, (m) => m[1]!);
  r = r.replaceAll(RegExp(r'\bou\b'), 'arba');
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => ' ir ');
  // O refrão: "(R. 7)" e as variantes dos dados "(R 33a)", "(R:.1)",
  // "(R . 1)" → "(P. 7)" (priegiesmis).
  r = r.replaceAllMapped(RegExp(r'\(R(?=[\s.:])[\s.:]*'), (_) => '(P. ');
  // "cf.", "Cf." e "cf" sem ponto → "plg." (palygink): "(R. cf.18a)" →
  // "(P. plg. 18a)".
  r = r.replaceAllMapped(
    RegExp(r'(?<![A-Za-z])[Cc]f(?![A-Za-z])\.?\s*'),
    (_) => 'plg. ',
  );
  // Numeração grega entre parênteses (Eclo, Est): "(gr.15-20)" →
  // "(gr. 15-20)".
  r = r.replaceAllMapped(RegExp(r'\(gr\.\s*'), (_) => '(gr. ');
  r = r.replaceAllMapped(RegExp(r'\(hebr\.\s*'), (_) => '(hebr. ');
  // Erro de digitação nos dados: "Sl 23(24),l-2" (letra l no lugar de 1).
  r = r.replaceAll(',l-', ',1-');
  r = r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
  // Capítulo e versículo: "3,16" → "3, 16".
  r = r.replaceAllMapped(RegExp(r'(\d),(?=\d)'), (m) => '${m[1]}, ');
  // Intervalo que passa de um capítulo a outro: "5-2, 2" → "5 – 2, 2".
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-z])-(?=\d+, )'), (_) => ' – ');
  // Outros intervalos: "16-18" → "16–18".
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-z])-(?=\d)'), (_) => '–');
  // Grupos de versículos: "2.8" → "2. 8".
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-z])\.(?=\d)'), (_) => '. ');
  return r;
}
