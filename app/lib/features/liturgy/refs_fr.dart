/// Referências bíblicas das leituras em francês (só a referência; nunca o
/// texto do lecionário).
///
/// Estilo da AELF (lecionário francófono): livros abreviados como "Jn", "Ac",
/// "1 Co", "He", "Jc"; capítulo e versículo com ", " ("Jn 3, 16-18");
/// salmos na numeração da Vulgata com a hebraica entre parênteses
/// ("Ps 71 (72), 1-2, 3-4"), a mesma lógica da CNBB; trecho que passa de um
/// capítulo a outro com " – " ("2 Co 4, 13 – 5, 1"). Ver
/// `docs/pesquisa/leituras-fr.md`.
library;

/// Abreviação da CNBB → abreviação da AELF. "Jo" (João) e "Jn" (Jonas) trocam
/// de lugar em francês (Jn = Jean, Jon = Jonas); por isso a troca é feita
/// numa única passada. Os livros escritos com espaço ("1 Co") entram sem ele.
const _books = {
  'Gn': 'Gn', 'Ex': 'Ex', 'Lv': 'Lv', 'Nm': 'Nb', 'Dt': 'Dt', //
  'Js': 'Jos', 'Jz': 'Jg', 'Rt': 'Rt', '1Sm': '1 S', '2Sm': '2 S',
  '1Rs': '1 R', '2Rs': '2 R', '1Cr': '1 Ch', '2Cr': '2 Ch',
  'Esd': 'Esd', 'Ne': 'Ne', 'Tb': 'Tb', 'Jt': 'Jdt', 'Est': 'Est',
  '1Mc': '1 M', '2Mc': '2 M', 'Jó': 'Jb', 'Sl': 'Ps', 'Pr': 'Pr',
  'Ecl': 'Qo', 'Ct': 'Ct', 'Sb': 'Sg', 'Eclo': 'Si', 'Is': 'Is',
  'Jr': 'Jr', 'Lm': 'Lm', 'Br': 'Ba', 'Ez': 'Ez', 'Dn': 'Dn', 'Os': 'Os',
  'Jl': 'Jl', 'Am': 'Am', 'Ab': 'Ab', 'Jn': 'Jon', 'Mq': 'Mi', 'Na': 'Na',
  'Hab': 'Ha', 'Sf': 'So', 'Ag': 'Ag', 'Zc': 'Za', 'Ml': 'Ml',
  'Mt': 'Mt', 'Mc': 'Mc', 'Lc': 'Lc', 'Jo': 'Jn', 'João': 'Jn',
  'At': 'Ac', 'Rm': 'Rm', '1Cor': '1 Co', '2Cor': '2 Co', 'Gl': 'Ga',
  'Ef': 'Ep', 'Fl': 'Ph', 'Cl': 'Col', '1Ts': '1 Th', '2Ts': '2 Th',
  '1Tm': '1 Tm', '2Tm': '2 Tm', 'Tt': 'Tt', 'Fm': 'Phm', 'Hb': 'He',
  'Tg': 'Jc', '1Pd': '1 P', '2Pd': '2 P', '1Jo': '1 Jn', '2Jo': '2 Jn',
  '3Jo': '3 Jn', 'Jd': 'Jude', 'Ap': 'Ap',
  // Algumas referências já vêm em francês (arquivos dos países francófonos).
  '1Co': '1 Co', '2Co': '2 Co', 'Ga': 'Ga', 'Ep': 'Ep', 'Ph': 'Ph',
  'Col': 'Col', '1Th': '1 Th', '2Th': '2 Th', 'He': 'He', 'Jc': 'Jc',
  '1P': '1 P', '2P': '2 P', 'Ac': 'Ac',
};

/// Todas as abreviações em francês que [refFr] pode produzir.
final Set<String> frenchBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Uma parte (entre ";") sem a resposta "(R. ...)".
String _part(String p) {
  p = p.trim();
  final isPsalm = p.startsWith('Sl ');
  if (!isPsalm) {
    // "13-5,1": o trecho passa para outro capítulo.
    p = p.replaceAllMapped(
      RegExp(r'(\d[a-d]?)-(\d+),(?=\d)'),
      (m) => '${m[1]} – ${m[2]},',
    );
  }
  // Salmo: "90(91)," ou "113A(114)," → "90 (91),"; "[42]" é o mesmo.
  p = p.replaceAllMapped(
    RegExp(r'(\d+[A-Z]?)[(\[](\d+[A-Z]?)[)\]]'),
    (m) => '${m[1]} (${m[2]})',
  );
  // Capítulo e versículo, e grupos escritos com vírgula.
  p = p.replaceAllMapped(RegExp(r',\s?(?=\d)'), (_) => ', ');
  if (isPsalm) {
    // Grupos de versículos do salmo: vírgula, como na AELF.
    p = p.replaceAllMapped(RegExp(r'(?<=[\da-d])\.(?=\d)'), (_) => ', ');
  }
  p = p.replaceAllMapped(RegExp(r'(?<=[\da-d]) e (?=\d)'), (_) => ' et ');
  return p;
}

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// estilo da AELF. "ou" já é "ou" em francês; "e" entre versículos vira "et".
String refFr(String refPt) {
  var r = refPt.trim();
  var resp = '';
  final i = r.indexOf('(R.');
  if (i > 0) {
    resp = r.substring(i);
    r = r.substring(0, i).trim();
  }
  // "1 Co 4,13" → "1Co 4,13": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  r = r.split(';').map(_part).join('; ');
  if (resp.isNotEmpty) {
    resp = resp.replaceAllMapped(
      RegExp(r'(\d+[A-Z]?)[(\[](\d+[A-Z]?)[)\]]'),
      (m) => '${m[1]} (${m[2]})',
    );
    resp = resp.replaceAllMapped(RegExp(r',\s?(?=\d)'), (_) => ', ');
    resp = resp.replaceAllMapped(
      RegExp(r'(?<=[\da-d]) e (?=\d)'),
      (_) => ' et ',
    );
    r = '$r $resp';
  }
  return r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
}
