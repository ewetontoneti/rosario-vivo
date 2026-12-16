/// Referências bíblicas das leituras em espanhol (só a referência; nunca o
/// texto do lecionário).
///
/// Convenção dos salmos: os lecionários de língua espanhola (CEE, Espanha;
/// CEM, México) usam a numeração da Vulgata/Septuaginta, sem o número hebraico
/// entre parênteses ("Sal 90, 1-2", e não "Sl 90(91),1-2"). Ver
/// `docs/pesquisa/leituras-es.md`.
library;

/// Abreviação do português → espanhol. "Jo" (João) e "Jn" (Jonas) trocam de
/// lugar em espanhol (Jn = Juan, Jon = Jonás), por isso a troca é feita numa
/// única passada.
const _books = {
  'Gn': 'Gén', 'Ex': 'Éx', 'Lv': 'Lev', 'Nm': 'Núm', 'Dt': 'Dt', //
  'Js': 'Jos', 'Jz': 'Jue', 'Rt': 'Rut', '1Sm': '1Sam', '2Sm': '2Sam',
  '1Rs': '1Re', '2Rs': '2Re', '1Cr': '1Cro', '2Cr': '2Cro', 'Esd': 'Esd',
  'Ne': 'Neh', 'Tb': 'Tob', 'Jt': 'Jdt', 'Est': 'Est', '1Mc': '1Mac',
  '2Mc': '2Mac', 'Jó': 'Job', 'Sl': 'Sal', 'Pr': 'Prov', 'Ecl': 'Ecl',
  'Ct': 'Cant', 'Sb': 'Sab', 'Eclo': 'Eclo', 'Is': 'Is', 'Jr': 'Jer',
  'Lm': 'Lam', 'Br': 'Bar', 'Ez': 'Ez', 'Dn': 'Dan', 'Os': 'Os', 'Jl': 'Jl',
  'Am': 'Am', 'Ab': 'Abd', 'Jn': 'Jon', 'Mq': 'Miq', 'Na': 'Nah',
  'Hab': 'Hab', 'Sf': 'Sof', 'Ag': 'Ag', 'Zc': 'Zac', 'Ml': 'Mal',
  'Mt': 'Mt', 'Mc': 'Mc', 'Lc': 'Lc', 'Jo': 'Jn', 'João': 'Jn',
  'At': 'Hch', 'Rm': 'Rom', '1Cor': '1Cor', '2Cor': '2Cor', 'Gl': 'Gál',
  'Ef': 'Ef', 'Fl': 'Flp', 'Cl': 'Col', '1Ts': '1Tes', '2Ts': '2Tes',
  '1Tm': '1Tim', '2Tm': '2Tim', 'Tt': 'Tit', 'Fm': 'Flm', 'Hb': 'Heb',
  'Tg': 'Sant', '1Pd': '1Pe', '2Pd': '2Pe', '1Jo': '1Jn', '2Jo': '2Jn',
  '3Jo': '3Jn', 'Jd': 'Jds', 'Ap': 'Ap',
};

/// Todas as abreviações em espanhol que [refEs] pode produzir.
final Set<String> spanishBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// espanhol: livros, numeração dos salmos, "capítulo, versículos" com espaço
/// e "ou"/"e" viram "o"/"y".
String refEs(String refPt) {
  var r = refPt.trim();
  final isPsalm = r.startsWith('Sl ');
  // Tira o número hebraico "(91)", "(19A)" ou "[42]" que vem depois do número.
  r = r.replaceAll(RegExp(r'(?<=\d)(\(\d+[A-Z]?\)|\[\d+\])'), '');
  r = r.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
  r = r.replaceAll(RegExp(r'\bou\b'), 'o');
  r = r.replaceAllMapped(RegExp(r'(?<=\d[a-d]?) e (?=\d)'), (_) => ' y ');
  // Espaço depois da vírgula que segue o capítulo. Nos salmos, só a primeira
  // (as demais separam grupos de versículos).
  final parts = r.split(';');
  for (var i = 0; i < parts.length; i++) {
    parts[i] = parts[i].replaceFirstMapped(
      RegExp(r'(\d),(?=\d)'),
      (m) => '${m[1]}, ',
    );
    if (!isPsalm) {
      parts[i] = parts[i].replaceAllMapped(
        RegExp(r'(-\d+),(?=\d)'),
        (m) => '${m[1]}, ',
      );
    }
  }
  return parts.join(';');
}
