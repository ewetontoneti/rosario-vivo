/// Os 8 idiomas do plano 13 (id, vi, ko, hu, nl, hr, sk, lt).
///
/// Cada idioma tem o seu arquivo `idioma_<código>.dart` nesta pasta, com um
/// [IdiomaNovo] e a lista de países. Só o agente daquele idioma edita o
/// arquivo dele. Enquanto o idioma não é ligado, todos os valores padrão
/// daqui fazem o app se comportar como em inglês (conteúdo, vozes, datas,
/// páginas legais e leituras do dia).
///
/// Passo a passo para ligar um idioma: `docs/superpowers/esqueleto-8-idiomas.md`.
library;

/// Regra do Dia das Mães de um país (ver `special_days.dart`).
class MothersDayRule {
  /// Dia fixo: [month]/[day].
  const MothersDayRule.fixed(this.month, int this.day) : nthSunday = null;

  /// O [n]º domingo de [month] (1 a 4).
  const MothersDayRule.nthSunday(this.month, int n) : nthSunday = n, day = null;

  /// O último domingo de [month].
  const MothersDayRule.lastSunday(this.month) : nthSunday = -1, day = null;

  final int month;
  final int? day;

  /// 1 a 4, ou -1 para o último domingo; null quando o dia é fixo.
  final int? nthSunday;

  bool matches(DateTime d) {
    if (d.month != month) return false;
    if (day != null) return d.day == day;
    if (d.weekday != DateTime.sunday) return false;
    if (nthSunday == -1) {
      return d.day + 7 > DateTime(d.year, month + 1, 0).day;
    }
    return d.day > (nthSunday! - 1) * 7 && d.day <= nthSunday! * 7;
  }
}

/// Dia da padroeira do idioma (o convite da oferta usa a chave
/// `offeringInviteAparecida` do ARB do idioma, que nomeia a padroeira dele).
class PatronessDay {
  const PatronessDay(this.month, this.day, {this.countries});

  final int month;
  final int day;

  /// Só nestes calendários; null vale em qualquer calendário.
  final Set<String>? countries;
}

/// Tudo o que muda de um idioma novo para outro, fora os textos (ARB), o
/// calendário (`labels_<código>.dart` e `refs_<código>.dart`) e o conteúdo.
class IdiomaNovo {
  const IdiomaNovo({
    required this.code,
    required this.countries,
    this.calendarAlsoIn = const {},
    this.contentFolder = 'en',
    this.audioPrefix = 'en',
    this.dateLocale = 'en',
    this.longDate = 'EEEE, MMMM d',
    this.monthYear = 'MMMM y',
    this.shortDate = 'EEEE, MMM d',
    this.monthDay = 'EEE, MMM d',
    this.novenaStart = 'MMM d',
    this.termsPage = 'terms.html',
    this.privacyPage = 'privacy.html',
    this.readingsUrl = 'https://www.vaticannews.va/en/word-of-the-day.html',
    this.readingsUrlByCountry = const {},
    this.searchLetters = const {},
    this.patroness,
    this.mothersDay = const {},
  });

  /// Código do idioma (`Locale`, nome do ARB e do arquivo gravado).
  final String code;

  /// Países do idioma: com o celular num destes países (e um idioma sem
  /// tradução), o app abre neste idioma; e o calendário é o do país.
  final Set<String> countries;

  /// Países de outro idioma cujo calendário também vale com este idioma
  /// (ex.: nl na Bélgica, com os nomes de `BE.nl.names.json`).
  final Set<String> calendarAlsoIn;

  /// Pasta do conteúdo: `assets/conteudo/<pasta>/`.
  final String contentFolder;

  /// Prefixo das pastas de voz: `assets/audio/<prefixo>_leo/` e `_elena/`.
  final String audioPrefix;

  /// Idioma do `DateFormat`.
  final String dateLocale;

  /// Data longa ("Thursday, December 17").
  final String longDate;

  /// Mês e ano ("December 2026").
  final String monthYear;

  /// Data curta da tela Hoje.
  final String shortDate;

  /// Dia da lista do mês ("Thu, Dec 17").
  final String monthDay;

  /// Começo da novena ("Dec 8").
  final String novenaStart;

  /// Páginas legais no site (`kSiteUrl/<página>`).
  final String termsPage;
  final String privacyPage;

  /// Onde ler as leituras do dia; [readingsUrlByCountry] vence por país.
  final String readingsUrl;
  final Map<String, String> readingsUrlByCountry;

  /// Busca sem acentos: letra (minúscula) → como ela fica na busca.
  final Map<String, String> searchLetters;

  /// Padroeira do idioma; null = sem convite de padroeira.
  final PatronessDay? patroness;

  /// Dia das Mães por país (código do calendário), com fonte em
  /// `docs/pesquisa/dias-especiais.md`. Países que já estão na tabela de
  /// `special_days.dart` ficam como estão.
  final Map<String, MothersDayRule> mothersDay;

  String readingsUrlFor(String? country) =>
      readingsUrlByCountry[country] ?? readingsUrl;
}
