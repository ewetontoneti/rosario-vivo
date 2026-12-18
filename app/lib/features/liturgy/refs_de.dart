/// Referências bíblicas das leituras em alemão (só a referência; nunca o
/// texto do Messlektionar nem da Einheitsübersetzung).
///
/// Estilo do Schott (Erzabtei Beuron) e dos Direktorien, com as siglas da
/// Einheitsübersetzung: "Joh 3,16-18", "Gen 49,2.8-10", "Apg 2,1-11",
/// "Röm 8,31b-39", "Lk 1,26-38", "1 Kor 7,25-35" (livros numerados com
/// espaço); capítulo e versículo com "," sem espaço e grupos com ".". Salmos na
/// numeração hebraica, a que o lecionário alemão escreve primeiro ("Ps 72
/// (71)" no Schott): "Ps 72" onde a CNBB escreve "Sl 71(72)". "ou" vira
/// "oder"; "e" entre grupos de versículos vira "und"; o refrão "(R. 7)" vira
/// "(Kv 7)" (Kehrvers). Ver `docs/pesquisa/leituras-de.md`.
library;

/// Abreviação da CNBB → sigla da Einheitsübersetzung. Vários nomes trocam de
/// lugar em alemão (Jo = João → "Joh"; Jn = Jonas → "Jona"; Jl = Joel →
/// "Joël"; Gl = Gálatas → "Gal"; Jz = Juízes → "Ri"); por isso a troca é feita
/// numa única passada. Os livros escritos com espaço ("1 Jo") entram sem ele.
const _books = {
  'Gn': 'Gen', 'Ex': 'Ex', 'Lv': 'Lev', 'Nm': 'Num', 'Dt': 'Dtn', //
  'Js': 'Jos', 'Jz': 'Ri', 'Rt': 'Rut', '1Sm': '1 Sam', '2Sm': '2 Sam',
  '1Rs': '1 Kön', '2Rs': '2 Kön', '1Cr': '1 Chr', '2Cr': '2 Chr',
  'Esd': 'Esra', 'Ne': 'Neh', 'Tb': 'Tob', 'Jt': 'Jdt', 'Est': 'Est',
  '1Mc': '1 Makk', '2Mc': '2 Makk', 'Jó': 'Ijob', 'Sl': 'Ps', 'Pr': 'Spr',
  'Ecl': 'Koh', 'Ct': 'Hld', 'Sb': 'Weish', 'Eclo': 'Sir', 'Is': 'Jes',
  'Jr': 'Jer', 'Lm': 'Klgl', 'Br': 'Bar', 'Ez': 'Ez', 'Dn': 'Dan',
  'Os': 'Hos', 'Jl': 'Joël', 'Am': 'Am', 'Ab': 'Obd', 'Jn': 'Jona',
  'Mq': 'Mi', 'Na': 'Nah', 'Hab': 'Hab', 'Sf': 'Zef', 'Ag': 'Hag',
  'Zc': 'Sach', 'Ml': 'Mal',
  'Mt': 'Mt', 'Mc': 'Mk', 'Lc': 'Lk', 'Jo': 'Joh', 'João': 'Joh',
  'At': 'Apg', 'Rm': 'Röm', '1Cor': '1 Kor', '2Cor': '2 Kor', 'Gl': 'Gal',
  'Ef': 'Eph', 'Fl': 'Phil', 'Cl': 'Kol', '1Ts': '1 Thess', '2Ts': '2 Thess',
  '1Tm': '1 Tim', '2Tm': '2 Tim', 'Tt': 'Tit', 'Fm': 'Phlm', 'Hb': 'Hebr',
  'Tg': 'Jak', '1Pd': '1 Petr', '2Pd': '2 Petr', '1Jo': '1 Joh',
  '2Jo': '2 Joh', '3Jo': '3 Joh', 'Jd': 'Jud', 'Ap': 'Offb',
  // Algumas referências já vêm em francês (arquivos dos países francófonos).
  '1Co': '1 Kor', '2Co': '2 Kor', 'Ga': 'Gal', '1Pt': '1 Petr',
  '2Pt': '2 Petr',
};

/// Todas as siglas em alemão que [refDe] pode produzir.
final Set<String> germanBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Salmo: "90(91)" ou "113A(114)" → "91" ou "114": o lecionário alemão
/// escreve o número hebraico (o que a CNBB põe entre parênteses); "[42]" é o
/// mesmo.
final _psalmNumber = RegExp(r'\d+[A-Z]?[(\[](\d+)[A-Z]?[)\]]');

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// estilo do Schott e da Einheitsübersetzung.
String refDe(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  r = r.replaceAllMapped(_psalmNumber, (m) => m[1]!);
  r = r.replaceAll(RegExp(r'\bou\b'), 'oder');
  r = r.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => ' und ');
  r = r.replaceAllMapped(RegExp(r'\(R\.\s*'), (_) => '(Kv ');
  r = r.replaceAll('cf.', 'vgl.');
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
