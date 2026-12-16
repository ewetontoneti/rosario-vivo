/// Referências bíblicas das leituras em inglês (só a referência; nunca o
/// texto do lecionário).
///
/// Convenções dos lecionários de língua inglesa (EUA, Inglaterra e Gales,
/// Irlanda, Austrália...): salmos na numeração hebraica ("Ps 91:1-2", e não
/// "Sl 90(91),1-2"), capítulo e versículo separados por ":" ("Mt 18:1-5") e
/// grupos de versículos separados por vírgula ("Ps 145:10-11, 12-13ab").
/// Ver `docs/pesquisa/leituras-en.md`.
library;

/// Abreviação do português (CNBB) → inglês. "Jo" (João) e "Jn" (Jonas) trocam
/// de lugar em inglês (Jn = John, Jon = Jonah), por isso a troca é feita numa
/// única passada.
const _books = {
  'Gn': 'Gn', 'Ex': 'Ex', 'Lv': 'Lv', 'Nm': 'Nm', 'Dt': 'Dt', //
  'Js': 'Jos', 'Jz': 'Jgs', 'Rt': 'Ru', '1Sm': '1 Sm', '2Sm': '2 Sm',
  '1Rs': '1 Kgs', '2Rs': '2 Kgs', '1Cr': '1 Chr', '2Cr': '2 Chr',
  'Esd': 'Ezr', 'Ne': 'Neh', 'Tb': 'Tb', 'Jt': 'Jdt', 'Est': 'Est',
  '1Mc': '1 Mc', '2Mc': '2 Mc', 'Jó': 'Jb', 'Sl': 'Ps', 'Pr': 'Prv',
  'Ecl': 'Eccl', 'Ct': 'Song', 'Sb': 'Wis', 'Eclo': 'Sir', 'Is': 'Is',
  'Jr': 'Jer', 'Lm': 'Lam', 'Br': 'Bar', 'Ez': 'Ez', 'Dn': 'Dn', 'Os': 'Hos',
  'Jl': 'Jl', 'Am': 'Am', 'Ab': 'Ob', 'Jn': 'Jon', 'Mq': 'Mi', 'Na': 'Na',
  'Hab': 'Hab', 'Sf': 'Zep', 'Ag': 'Hg', 'Zc': 'Zec', 'Ml': 'Mal',
  'Mt': 'Mt', 'Mc': 'Mk', 'Lc': 'Lk', 'Jo': 'Jn', 'João': 'Jn',
  'At': 'Acts', 'Rm': 'Rom', '1Cor': '1 Cor', '2Cor': '2 Cor', 'Gl': 'Gal',
  'Ef': 'Eph', 'Fl': 'Phil', 'Cl': 'Col', '1Ts': '1 Thes', '2Ts': '2 Thes',
  '1Tm': '1 Tm', '2Tm': '2 Tm', 'Tt': 'Ti', 'Fm': 'Phlm', 'Hb': 'Heb',
  'Tg': 'Jas', '1Pd': '1 Pt', '2Pd': '2 Pt', '1Jo': '1 Jn', '2Jo': '2 Jn',
  '3Jo': '3 Jn', 'Jd': 'Jude', 'Ap': 'Rv',
};

/// Todas as abreviações em inglês que [refEn] pode produzir.
final Set<String> englishBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Converte os grupos de versículos e o "e"/"ou" de um trecho sem livro.
String _verses(String s) {
  s = s.replaceAll(RegExp(r'\.-'), '-');
  s = s.replaceAllMapped(RegExp(r'(?<=[\da-d])\.\s?(?=\d)'), (_) => ', ');
  s = s.replaceAll(RegExp(r'\bou\b'), 'or');
  s = s.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => ' and ');
  return s;
}

/// Uma parte (entre ";") sem a resposta "(R. ...)".
String _part(String p) {
  p = p.trim();
  final isPsalm = p.startsWith('Sl ');
  if (isPsalm) {
    // "90(91),": o número entre parênteses é o hebraico (o dos lecionários em
    // inglês). Capítulo e versículos: ":".
    p = p.replaceAllMapped(
      RegExp(r'(\d+)\((\d+)[A-Z]?\),\s?'),
      (m) => '${m[2]}:',
    );
    p = p.replaceFirstMapped(RegExp(r'^Sl (\d+),\s?'), (m) => 'Sl ${m[1]}:');
    p = p.replaceAllMapped(RegExp(r'(\d+)\((\d+)[A-Z]?\)'), (m) => m[2]!);
    // Demais vírgulas separam grupos de versículos.
    p = p.replaceAllMapped(RegExp(r',\s?'), (_) => ', ');
  } else {
    p = p.replaceAllMapped(RegExp(r'(?<=\d[a-d]?),\s?(?=\d)'), (_) => ':');
  }
  return _verses(p);
}

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// inglês: livros, numeração hebraica dos salmos, "capítulo:versículos",
/// vírgula entre grupos de versículos e "ou"/"e" viram "or"/"and".
String refEn(String refPt) {
  var r = refPt.trim();
  var resp = '';
  final i = r.indexOf('(R.');
  if (i > 0) {
    resp = r.substring(i);
    r = r.substring(0, i).trim();
  }
  r = r.split(';').map(_part).join('; ');
  if (resp.isNotEmpty) {
    resp = resp.replaceAllMapped(
      RegExp(r'(\d+)\[(\d+)\]|(\d+)\((\d+)[A-Z]?\)'),
      (m) => m[2] ?? m[4]!,
    );
    resp = resp.replaceAllMapped(RegExp(r'(?<=\d),\s?(?=\d)'), (_) => ':');
    resp = _verses(resp);
    r = '$r $resp';
  }
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
