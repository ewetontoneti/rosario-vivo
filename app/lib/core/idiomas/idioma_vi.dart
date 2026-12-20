/// Vietnamita (vi): configuração do idioma. Só o agente do vietnamita edita este
/// arquivo.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`. Pesquisa e
/// fontes: `docs/pesquisa/vi/`.
library;

import 'idioma_novo.dart';

/// Países de língua vietnamita que o app atende.
const kVietnameseCountries = {'VN'};

const idiomaVi = IdiomaNovo(
  code: 'vi',
  countries: kVietnameseCountries,
  contentFolder: 'vi',
  // As vozes em vietnamita ainda não foram geradas (o dono não decidiu o
  // gasto na ElevenLabs): o terço falado segue em inglês até lá. Vozes
  // escolhidas em `tool/audio/idiomas/vi.json`.
  audioPrefix: 'en',
  dateLocale: 'vi',
  // "Thứ Năm, 17 tháng 12"; "Tháng 12 năm 2026".
  longDate: 'EEEE, d MMMM',
  monthYear: "'Tháng' M 'năm' y",
  shortDate: 'EEEE, d/M',
  monthDay: 'EEE, d/M',
  novenaStart: 'd/M',
  termsPage: 'dieu-khoan.html',
  privacyPage: 'quyen-rieng-tu.html',
  // Lời Chúa hằng ngày do Vatican News tiếng Việt đăng theo lịch phụng vụ
  // của Hội đồng Giám mục Việt Nam (conferido: HTTP 200).
  readingsUrl: 'https://www.vaticannews.va/vi/loi-chua-hang-ngay.html',
  // Busca sem acentos: as letras com acento do vietnamita (já compostas) e
  // o đ; as marcas soltas (texto decomposto) somem. "kinh kinh mung" acha
  // "Kinh Kính Mừng".
  searchLetters: {
    'ý': 'y',
    'ă': 'a',
    'ĩ': 'i',
    'ũ': 'u',
    'ơ': 'o',
    'ư': 'u',
    'ạ': 'a',
    'ả': 'a',
    'ấ': 'a',
    'ầ': 'a',
    'ẩ': 'a',
    'ẫ': 'a',
    'ậ': 'a',
    'ắ': 'a',
    'ằ': 'a',
    'ẳ': 'a',
    'ẵ': 'a',
    'ặ': 'a',
    'ẹ': 'e',
    'ẻ': 'e',
    'ẽ': 'e',
    'ế': 'e',
    'ề': 'e',
    'ể': 'e',
    'ễ': 'e',
    'ệ': 'e',
    'ỉ': 'i',
    'ị': 'i',
    'ọ': 'o',
    'ỏ': 'o',
    'ố': 'o',
    'ồ': 'o',
    'ổ': 'o',
    'ỗ': 'o',
    'ộ': 'o',
    'ớ': 'o',
    'ờ': 'o',
    'ở': 'o',
    'ỡ': 'o',
    'ợ': 'o',
    'ụ': 'u',
    'ủ': 'u',
    'ứ': 'u',
    'ừ': 'u',
    'ử': 'u',
    'ữ': 'u',
    'ự': 'u',
    'ỳ': 'y',
    'ỵ': 'y',
    'ỷ': 'y',
    'ỹ': 'y',
    'đ': 'd',
    '\u0300': '',
    '\u0301': '',
    '\u0302': '',
    '\u0303': '',
    '\u0306': '',
    '\u0309': '',
    '\u031b': '',
    '\u0323': '',
  },
  // Đức Mẹ La Vang: sem festa litúrgica própria; a grande peregrinação
  // nacional ao santuário é na Assunção (15/8). Vale em qualquer calendário
  // (o vietnamita também é falado na diáspora).
  patroness: PatronessDay(8, 15),
  // Vietnã: sem Dia das Mães único (8/3 e 20/10 são dias da mulher; o Vu Lan
  // é lunar e budista). Fica de fora, como GW e TL. Ver
  // docs/pesquisa/vi/dias-especiais-vi.md.
);
