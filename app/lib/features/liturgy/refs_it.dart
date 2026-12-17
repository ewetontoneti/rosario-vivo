/// Referências bíblicas das leituras em italiano (só a referência; nunca o
/// texto do lecionário da CEI).
///
/// Estilo da «Liturgia del giorno» da CEI (chiesacattolica.it), com as
/// abreviações da Bíblia CEI 2008: "Gv 3,16-18", "Gen 49,2.8-10",
/// "1Sam 3,3-10.19", "1Cor 6,13-15" (livros numerados sem espaço, como a CEI
/// escreve); capítulo e versículo com "," sem espaço e grupos com "."; salmos
/// na numeração litúrgica (grega/Vulgata) com a hebraica entre parênteses,
/// "Sal 71 (72)" (CEI, 17/12/2026; Vatican News e liturgia.silvestrini.org
/// escrevem "Sal 71"). "ou" vira "oppure"; "e" fica "e". Ver
/// `docs/pesquisa/leituras-it.md`.
library;

/// Abreviação da CNBB → abreviação da CEI. Vários nomes trocam de lugar em
/// italiano (Jn = Jonas → "Gn" = Giona; Gn = Gênesis → "Gen"; Jl = Joel →
/// "Gl" = Gioele; Gl = Gálatas → "Gal"; Hab → "Ab", Ab = Abdias → "Abd");
/// por isso a troca é feita numa única passada. Os livros escritos com espaço
/// ("1 Jo") entram sem ele.
const _books = {
  'Gn': 'Gen', 'Ex': 'Es', 'Lv': 'Lv', 'Nm': 'Nm', 'Dt': 'Dt', //
  'Js': 'Gs', 'Jz': 'Gdc', 'Rt': 'Rt', '1Sm': '1Sam', '2Sm': '2Sam',
  '1Rs': '1Re', '2Rs': '2Re', '1Cr': '1Cr', '2Cr': '2Cr',
  'Esd': 'Esd', 'Ne': 'Ne', 'Tb': 'Tb', 'Jt': 'Gdt', 'Est': 'Est',
  '1Mc': '1Mac', '2Mc': '2Mac', 'Jó': 'Gb', 'Sl': 'Sal', 'Pr': 'Pr',
  'Ecl': 'Qo', 'Ct': 'Ct', 'Sb': 'Sap', 'Eclo': 'Sir', 'Is': 'Is',
  'Jr': 'Ger', 'Lm': 'Lam', 'Br': 'Bar', 'Ez': 'Ez', 'Dn': 'Dn', 'Os': 'Os',
  'Jl': 'Gl', 'Am': 'Am', 'Ab': 'Abd', 'Jn': 'Gn', 'Mq': 'Mi', 'Na': 'Na',
  'Hab': 'Ab', 'Sf': 'Sof', 'Ag': 'Ag', 'Zc': 'Zc', 'Ml': 'Ml',
  'Mt': 'Mt', 'Mc': 'Mc', 'Lc': 'Lc', 'Jo': 'Gv', 'João': 'Gv',
  'At': 'At', 'Rm': 'Rm', '1Cor': '1Cor', '2Cor': '2Cor', 'Gl': 'Gal',
  'Ef': 'Ef', 'Fl': 'Fil', 'Cl': 'Col', '1Ts': '1Ts', '2Ts': '2Ts',
  '1Tm': '1Tm', '2Tm': '2Tm', 'Tt': 'Tt', 'Fm': 'Fm', 'Hb': 'Eb',
  'Tg': 'Gc', '1Pd': '1Pt', '2Pd': '2Pt', '1Jo': '1Gv', '2Jo': '2Gv',
  '3Jo': '3Gv', 'Jd': 'Gd', 'Ap': 'Ap',
  // Algumas referências já vêm em francês ou em italiano (arquivos dos
  // países francófonos e italianos).
  '1Co': '1Cor', '2Co': '2Cor', 'Ga': 'Gal', '1Pt': '1Pt', '2Pt': '2Pt',
};

/// Todas as abreviações em italiano que [refIt] pode produzir.
final Set<String> italianBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Salmo: "90(91)" ou "113A(114)" → "90 (91)"; "[42]" é o mesmo.
final _psalmNumber = RegExp(r'(\d+[A-Z]?)[(\[](\d+[A-Z]?)[)\]]');

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// estilo da CEI.
String refIt(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  r = r.replaceAllMapped(_psalmNumber, (m) => '${m[1]} (${m[2]})');
  r = r.replaceAll(RegExp(r'\bou\b'), 'oppure');
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
