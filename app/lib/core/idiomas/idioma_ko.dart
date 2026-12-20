/// Coreano (ko): configuração do idioma. Só o agente do coreano edita este
/// arquivo.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`. Fontes e
/// decisões: `docs/pesquisa/ko/`.
library;

import 'idioma_novo.dart';

/// Países de língua coreana que o app atende.
const kKoreanCountries = {'KR'};

/// As vozes em coreano ainda não foram geradas (o dono não decidiu o gasto na
/// ElevenLabs): o áudio continua o do inglês (`audioPrefix` padrão). As
/// vozes escolhidas estão em `tool/audio/idiomas/ko.json`.
const idiomaKo = IdiomaNovo(
  code: 'ko',
  countries: kKoreanCountries,
  contentFolder: 'ko',
  dateLocale: 'ko',
  // "12월 17일 목요일", "2026년 12월", "12월 17일 (목)".
  longDate: 'M월 d일 EEEE',
  monthYear: 'y년 M월',
  shortDate: 'M월 d일 EEEE',
  monthDay: 'M월 d일 (E)',
  novenaStart: 'M월 d일',
  termsPage: 'iyong-yakgwan.html',
  privacyPage: 'gaein-jeongbo.html',
  // Missa do dia da Conferência Episcopal da Coreia (매일미사); resposta 200
  // conferida em 18/12/2026.
  readingsUrl: 'https://missa.cbck.or.kr/DailyMissa',
  // Hangul não tem acentos: a busca já funciona com `normalize()`.
  // Padroeira da Igreja na Coreia: a Imaculada Conceição (8/12, "한국 교회의
  // 수호자"). Vale em qualquer calendário, com o app em coreano.
  patroness: PatronessDay(12, 8),
  // Coreia: 어버이날 (dia dos pais e das mães), 8 de maio, data fixa.
  // Fonte: docs/pesquisa/ko/dias-especiais-ko.md.
  mothersDay: {'KR': MothersDayRule.fixed(5, 8)},
);
