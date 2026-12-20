/// Referências bíblicas das leituras em coreano (só a referência; nunca o
/// texto do lecionário nem da 성경 da CBCK).
///
/// Estilo da 매일미사 da Conferência Episcopal da Coreia (missa.cbck.or.kr),
/// com as siglas da Bíblia católica coreana (성경, 2005): "요한 3,16-18",
/// "1코린 7,25-35" (livros numerados sem espaço), capítulo e versículo com
/// "," e grupos com "." (como a CNBB). Partes de versículo com as letras
/// coreanas: "3ㄱ", "2ㄷㄹ" (a, b, c, d → ㄱ, ㄴ, ㄷ, ㄹ). Salmos com o
/// número hebraico primeiro e o grego entre parênteses: "시편 31(30),3-4"
/// onde a CNBB escreve "Sl 30(31),3-4". "ou" vira "또는"; "e" entre grupos
/// vira "과"/"와" colado ao número ("6과 7ㄴ"); o refrão "(R. 7)" vira
/// "(◎ 7)" e "cf." vira "참조" no fim. Ver `docs/pesquisa/ko/leituras-ko.md`.
library;

/// Abreviação da CNBB → sigla da 성경 (CBCK). Vários nomes trocam de lugar
/// (Jo = João → "요한"; Jn = Jonas → "요나"), por isso a troca é feita numa
/// única passada. Os livros escritos com espaço ("1 Jo") entram sem ele.
const _books = {
  'Gn': '창세', 'Ex': '탈출', 'Lv': '레위', 'Nm': '민수', 'Dt': '신명', //
  'Js': '여호', 'Jz': '판관', 'Rt': '룻', '1Sm': '1사무', '2Sm': '2사무',
  '1Rs': '1열왕', '2Rs': '2열왕', '1Cr': '1역대', '2Cr': '2역대',
  'Esd': '에즈', 'Ne': '느헤', 'Tb': '토빗', 'Jt': '유딧', 'Est': '에스',
  '1Mc': '1마카', '2Mc': '2마카', 'Jó': '욥', 'Sl': '시편', 'Pr': '잠언',
  'Ecl': '코헬', 'Ct': '아가', 'Sb': '지혜', 'Eclo': '집회', 'Is': '이사',
  'Jr': '예레', 'Lm': '애가', 'Br': '바룩', 'Ez': '에제', 'Dn': '다니',
  'Os': '호세', 'Jl': '요엘', 'Am': '아모', 'Ab': '오바', 'Jn': '요나',
  'Mq': '미카', 'Na': '나훔', 'Hab': '하바', 'Sf': '스바', 'Ag': '하까',
  'Zc': '즈카', 'Ml': '말라',
  'Mt': '마태', 'Mc': '마르', 'Lc': '루카', 'Jo': '요한', 'João': '요한',
  'At': '사도', 'Rm': '로마', '1Cor': '1코린', '2Cor': '2코린', 'Gl': '갈라',
  'Ef': '에페', 'Fl': '필리', 'Cl': '콜로', '1Ts': '1테살', '2Ts': '2테살',
  '1Tm': '1티모', '2Tm': '2티모', 'Tt': '티토', 'Fm': '필레', 'Hb': '히브',
  'Tg': '야고', '1Pd': '1베드', '2Pd': '2베드', '1Jo': '1요한',
  '2Jo': '2요한', '3Jo': '3요한', 'Jd': '유다', 'Ap': '묵시',
  // Algumas referências já vêm em francês (arquivos dos países francófonos).
  '1Co': '1코린', '2Co': '2코린', 'Ga': '갈라', '1Pt': '1베드', '2Pt': '2베드',
};

/// Todas as siglas em coreano que [refKo] pode produzir.
final Set<String> koreanBookAbbreviations = _books.values.toSet();

final _book = RegExp(r'(?<![A-Za-zÀ-ÿ\d])(\d?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)');

/// Salmo "90(91)" ou "113A(114)" (grego e hebraico entre parênteses) →
/// "91(90)": o lecionário coreano escreve o hebraico primeiro.
final _psalm = RegExp(r'(\d+)([A-Z]?)[(\[](\d+)([A-Z]?)[)\]]');

const _letters = {'a': 'ㄱ', 'b': 'ㄴ', 'c': 'ㄷ', 'd': 'ㄹ', 'e': 'ㅁ'};
const _upperLetters = {'A': 'ㄱ', 'B': 'ㄴ'};

/// Partícula "과"/"와" depois de um número ou de uma letra de versículo,
/// como a leitura em voz alta: 2 (이), 4 (사), 5 (오) e 9 (구) terminam em
/// vogal ("와"); os outros números e as letras ㄱ-ㅁ, em consoante ("과").
String _and(String before) =>
    '2459'.contains(before[before.length - 1]) ? '와' : '과';

/// Uma parte (entre ";") sem o refrão.
String _part(String p) {
  p = p.trim();
  var cf = false;
  // "cf." e também "cf" sem ponto (assim em alguns refrões dos dados).
  if (p.contains(RegExp(r'\b[Cc]f\b'))) {
    cf = true;
    p = p.replaceAll(RegExp(r'\b[Cc]f\b\.?\s*'), '').trim();
  }
  // Erro de digitação nos dados: "l-2" (letra L) no lugar de "1-2".
  p = p.replaceAll(RegExp(r'(?<=,)l(?=-)'), '1');
  p = p.replaceAllMapped(
    _psalm,
    (m) =>
        '${m[3]}${_upperLetters[m[4]] ?? m[4]}'
        '(${m[1]}${_upperLetters[m[2]] ?? m[2]})',
  );
  // "3ab" → "3ㄱㄴ" (só letras de a a e logo depois de um número).
  p = p.replaceAllMapped(
    RegExp(r'(?<=\d)([a-e]+)(?![a-zA-Z])'),
    (m) => m[1]!.split('').map((c) => _letters[c]!).join(),
  );
  // "10a.c" (10a e 10c) → "10ㄱ.ㄷ".
  p = p.replaceAllMapped(
    RegExp(r'(?<=[ㄱ-ㅁ]\.)([a-e])(?![a-zA-Z])'),
    (m) => _letters[m[1]]!,
  );
  p = p.replaceAll(RegExp(r'\bou\b'), '또는');
  p = p.replaceAllMapped(
    RegExp(r'(\d+[ㄱ-ㅁ]*) e (?=\d|[A-ZÀ-Ú])'),
    (m) => '${m[1]}${_and(m[1]!)} ',
  );
  p = p.replaceAll('gr.', '그리스어본');
  p = p.replaceAll('hebr.', '히브리어본');
  p = p.replaceAllMapped(_book, (m) => _books[m[1]] ?? m[1]!);
  return cf ? '$p 참조' : p;
}

/// Converte uma referência escrita no padrão da CNBB (português) para o
/// estilo da 매일미사 da CBCK.
String refKo(String refPt) {
  var r = refPt.trim();
  // "1 Jo 4,7" → "1Jo 4,7": livros numerados entram na tabela sem espaço.
  r = r.replaceAllMapped(
    RegExp(r'(?<![\d,.\-\w])([123]) (?=[A-ZÀ-Ú][a-zà-ÿ]* \d)'),
    (m) => m[1]!,
  );
  var resp = '';
  // O refrão: "(R. 7)" e as variantes dos dados "(R 33a)", "(R:.1)",
  // "(R . 1)".
  final m = RegExp(r'\(R(?=[\s.:])[\s.:]*').firstMatch(r);
  if (m != null) {
    final end = r.lastIndexOf(')');
    resp = r.substring(m.end, end > m.start ? end : r.length).trim();
    r = r.substring(0, m.start).trim();
  }
  r = r.split(';').map(_part).join('; ');
  if (resp.isEmpty) return r;
  return '$r (◎ ${_part(resp)})';
}
