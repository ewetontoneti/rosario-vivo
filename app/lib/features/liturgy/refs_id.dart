/// Referências bíblicas das leituras em indonésio (só a referência; nunca o
/// texto do lecionário nem da Alkitab).
///
/// Estilo dos calendários litúrgicos católicos da Indonésia (Iman Katolik,
/// Katolisitas, Ziarah Batin), com as siglas da Alkitab Deuterokanonika
/// (LAI/LBI): "Yoh 3:16-18", "Kej 49:2.8-10", "Kis 2:1-11", "Rm 8:31b-39",
/// "Luk 1:26-38", "1Kor 7:25-35" (livros numerados sem espaço). Capítulo e
/// versículo com ":", grupos de versículos com "." como na CNBB. Salmos na
/// numeração hebraica, a da Alkitab ("Mzm 72" onde a CNBB escreve
/// "Sl 71(72)"). "ou" vira "atau"; "e" entre versículos vira "dan"; o refrão
/// "(R. 7)" vira "(Ref. 7)" (o "Ref." do Mazmur Tanggapan); "cf." vira "bdk.".
/// Ver `docs/pesquisa/id/leituras-id.md`.
library;

/// Abreviação da CNBB → sigla da Alkitab em indonésio. Vários nomes trocam de
/// lugar (Jo = João → "Yoh"; Jn = Jonas → "Yun"; Js = Josué → "Yos"); por isso
/// a troca é feita numa única passada. Os livros com espaço ("1 Jo") entram
/// sem ele.
const _books = {
  'Gn': 'Kej', 'Ex': 'Kel', 'Lv': 'Im', 'Nm': 'Bil', 'Dt': 'Ul', //
  'Js': 'Yos', 'Jz': 'Hak', 'Rt': 'Rut', '1Sm': '1Sam', '2Sm': '2Sam',
  '1Rs': '1Raj', '2Rs': '2Raj', '1Cr': '1Taw', '2Cr': '2Taw',
  'Esd': 'Ezr', 'Ne': 'Neh', 'Tb': 'Tob', 'Jt': 'Ydt', 'Est': 'Est',
  '1Mc': '1Mak', '2Mc': '2Mak', 'Jó': 'Ayb', 'Sl': 'Mzm', 'Pr': 'Ams',
  'Ecl': 'Pkh', 'Ct': 'Kid', 'Sb': 'Keb', 'Eclo': 'Sir', 'Is': 'Yes',
  'Jr': 'Yer', 'Lm': 'Rat', 'Br': 'Bar', 'Ez': 'Yeh', 'Dn': 'Dan',
  'Os': 'Hos', 'Jl': 'Yl', 'Am': 'Am', 'Ab': 'Ob', 'Jn': 'Yun',
  'Mq': 'Mi', 'Na': 'Nah', 'Hab': 'Hab', 'Sf': 'Zef', 'Ag': 'Hag',
  'Zc': 'Za', 'Ml': 'Mal',
  'Mt': 'Mat', 'Mc': 'Mrk', 'Lc': 'Luk', 'Jo': 'Yoh', 'João': 'Yoh',
  'At': 'Kis', 'Rm': 'Rm', '1Cor': '1Kor', '2Cor': '2Kor', 'Gl': 'Gal',
  'Ef': 'Ef', 'Fl': 'Flp', 'Cl': 'Kol', '1Ts': '1Tes', '2Ts': '2Tes',
  '1Tm': '1Tim', '2Tm': '2Tim', 'Tt': 'Tit', 'Fm': 'Flm', 'Hb': 'Ibr',
  'Tg': 'Yak', '1Pd': '1Ptr', '2Pd': '2Ptr', '1Jo': '1Yoh',
  '2Jo': '2Yoh', '3Jo': '3Yoh', 'Jd': 'Yud', 'Ap': 'Why',
  // Algumas referências já vêm em francês (arquivos dos países francófonos).
  '1Co': '1Kor', '2Co': '2Kor', 'Ga': 'Gal', '1Pt': '1Ptr', '2Pt': '2Ptr',
};

/// Todas as siglas em indonésio que [refId] pode produzir.
final Set<String> indonesianBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// "e"/"ou", "cf." e o ".-" solto de um trecho.
String _words(String s) {
  s = s.replaceAll(RegExp(r'\.-'), '-');
  s = s.replaceAll(RegExp(r'\bou\b'), 'atau');
  s = s.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => ' dan ');
  s = s.replaceAll('cf.', 'bdk.');
  return s;
}

/// Uma parte (entre ";") sem o refrão "(R. ...)".
String _part(String p) {
  p = p.trim();
  if (p.startsWith('Sl ')) {
    // "90(91),": o número entre parênteses é o hebraico (o da Alkitab).
    p = p.replaceAllMapped(
      RegExp(r'(\d+)[A-Z]?[(\[](\d+)[A-Z]?[)\]],\s?'),
      (m) => '${m[2]}:',
    );
    p = p.replaceFirstMapped(RegExp(r'^Sl (\d+),\s?'), (m) => 'Sl ${m[1]}:');
    p = p.replaceAllMapped(
      RegExp(r'(\d+)[A-Z]?[(\[](\d+)[A-Z]?[)\]]'),
      (m) => m[2]!,
    );
    // Demais vírgulas separam grupos de versículos.
    p = p.replaceAllMapped(RegExp(r',\s?'), (_) => '.');
  } else {
    p = p.replaceAllMapped(RegExp(r'(?<=\d[a-d]?),\s?(?=\d)'), (_) => ':');
  }
  return _words(p);
}

/// A referência da CNBB ([refPt]) como o app em id mostra.
String refId(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  var resp = '';
  final i = r.indexOf('(R.');
  if (i > 0) {
    resp = r.substring(i);
    r = r.substring(0, i).trim();
  }
  r = r.split(';').map(_part).join('; ');
  if (resp.isNotEmpty) {
    resp = resp.replaceAllMapped(
      RegExp(r'(\d+)\[(\d+)\]|(\d+)[A-Z]?\((\d+)[A-Z]?\)'),
      (m) => m[2] ?? m[4]!,
    );
    resp = resp.replaceAllMapped(
      RegExp(r'(?<=\d[a-d]?),\s?(?=\d)'),
      (_) => ':',
    );
    resp = resp.replaceAllMapped(RegExp(r'\(R\.\s*'), (_) => '(Ref. ');
    r = '$r ${_words(resp)}';
  }
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
