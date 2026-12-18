// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Rosário Vivo';

  @override
  String get tabToday => 'Hoje';

  @override
  String get tabRosary => 'Terço';

  @override
  String get tabPrayers => 'Orações';

  @override
  String get tabMe => 'Eu';

  @override
  String get tabOffering => 'Ofertar';

  @override
  String get displayTitle => 'Tamanho da letra';

  @override
  String get displaySample => 'Ave Maria, cheia de graça, o Senhor é convosco.';

  @override
  String get decreaseFont => 'Diminuir a letra';

  @override
  String get increaseFont => 'Aumentar a letra';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeSepia => 'Sépia';

  @override
  String get accentTitle => 'Cor de destaque';

  @override
  String get accentManto => 'Padrão';

  @override
  String get accentRosa => 'Rosa';

  @override
  String get accentVerde => 'Verde';

  @override
  String get accentDourado => 'Dourado';

  @override
  String get rosaryOptionsTitle => 'Ajustes do terço';

  @override
  String get optOferecimento => 'Oferecimento';

  @override
  String get optAbertura => 'Creio e orações iniciais';

  @override
  String get optOMeuJesus => 'Ó meu Jesus (depois do Glória)';

  @override
  String get optAgradecimento => 'Agradecimento';

  @override
  String get optSalveRainha => 'Salve-Rainha';

  @override
  String get optAppliesNext => 'Vale a partir do próximo terço';

  @override
  String get rosaryToday => 'Terço de hoje';

  @override
  String get rosaryPray => 'Rezar o terço';

  @override
  String get rosaryContinue => 'Continuar o terço';

  @override
  String get rosaryRestart => 'Recomeçar';

  @override
  String get rosaryOtherTitle => 'Começar outro terço?';

  @override
  String get rosaryOtherBody =>
      'Você está no meio de um terço. Se começar outro, o lugar onde parou será perdido.';

  @override
  String get rosaryOtherConfirm => 'Começar outro';

  @override
  String get rosaryRestartTitle => 'Recomeçar do início?';

  @override
  String get rosaryRestartBody => 'O terço volta para o Sinal da Cruz.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get rosaryOthers => 'Outros terços';

  @override
  String get rosaryFull => 'Rosário completo';

  @override
  String get rosaryMercy => 'Terço da Misericórdia';

  @override
  String get tapForNext => 'Toque para a próxima oração';

  @override
  String get back => 'Voltar';

  @override
  String get backOnePrayer => 'Voltar uma oração';

  @override
  String get close => 'Fechar';

  @override
  String get rosaryDone => 'Terço concluído';

  @override
  String get rosaryDoneText => 'Que Nossa Senhora interceda por você.';

  @override
  String get backHome => 'Voltar ao início';

  @override
  String get prayAgain => 'Rezar de novo';

  @override
  String get introLabel => 'Orações iniciais';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'Gozoso',
      'luminosos': 'Luminoso',
      'dolorosos': 'Doloroso',
      'other': 'Glorioso',
    });
    return '$nº Mistério $_temp0';
  }

  @override
  String aveOrdinal(int n) {
    return '$nª Ave-Maria';
  }

  @override
  String mercyDecade(int n) {
    return '$nª dezena';
  }

  @override
  String beadOrdinal(int n) {
    return '$nª conta';
  }

  @override
  String get churchMode => 'Modo igreja';

  @override
  String get audioPlay => 'Rezar com voz';

  @override
  String get audioPause => 'Pausar';

  @override
  String get voiceSection => 'Voz';

  @override
  String get audioEnabled => 'Rezar com voz';

  @override
  String get voiceMale => 'Voz masculina (Leo)';

  @override
  String get voiceFemale => 'Voz feminina (Elena)';

  @override
  String get voicePreview => 'Ouvir';

  @override
  String get speedTitle => 'Velocidade da reza';

  @override
  String get speedHint => 'À esquerda, mais devagar; à direita, mais rápido.';

  @override
  String get sleepMusicTitle => 'Música para dormir';

  @override
  String get sleepMusicHint =>
      'Toca baixinho por baixo da voz, só no modo dormir.';

  @override
  String get sleepTrack1 => 'Gymnopédie nº 1 — Satie';

  @override
  String get sleepTrack2 => 'Prelúdio em Dó maior — Bach';

  @override
  String get sleepTrack3 => 'Noturno em Mi menor (póstumo) — Chopin';

  @override
  String get voicesGenerated => 'As vozes são geradas por computador.';

  @override
  String get widgetToday => 'Hoje';

  @override
  String get creditsVoices =>
      'Vozes do terço: Leo Antonio e Elena Vinter, geradas com ElevenLabs.';

  @override
  String get modeMenu => 'Modos do terço';

  @override
  String get modeNormal => 'Modo normal';

  @override
  String get modeCar => 'Modo carro';

  @override
  String get modeSleep => 'Modo dormir';

  @override
  String get rankSolemnity => 'Solenidade';

  @override
  String get rankFeast => 'Festa';

  @override
  String get rankMemorial => 'Memória';

  @override
  String get rankOptional => 'Memória facultativa';

  @override
  String get seasonAdvent => 'Advento';

  @override
  String get seasonChristmas => 'Tempo do Natal';

  @override
  String get seasonOrdinary => 'Tempo Comum';

  @override
  String get seasonLent => 'Quaresma';

  @override
  String get seasonTriduum => 'Tríduo Pascal';

  @override
  String get seasonEaster => 'Tempo Pascal';

  @override
  String seasonWeek(int n) {
    return '$nª semana';
  }

  @override
  String sundayCycle(String c) {
    return 'Ano $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Ano $_temp0';
  }

  @override
  String get readingFirst => '1ª leitura';

  @override
  String get readingPsalm => 'Salmo';

  @override
  String get readingSecond => '2ª leitura';

  @override
  String get readingGospel => 'Evangelho';

  @override
  String readingShort(String ref) {
    return 'forma breve: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Memória facultativa: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'verde',
      'red': 'vermelho',
      'purple': 'roxo',
      'rose': 'rosa',
      'other': 'branco',
    });
    return 'Cor litúrgica: $_temp0';
  }

  @override
  String get readOnCnbb => 'Ler no site da CNBB';

  @override
  String get linkFailed => 'Não foi possível abrir o site.';

  @override
  String get nextDays => 'Próximos dias';

  @override
  String get liturgyToday => 'Liturgia de hoje';

  @override
  String get creditsCalendar =>
      'Calendário calculado com base no romcal (licença MIT).';

  @override
  String get creditsReadings =>
      'Referências das leituras conferidas com malbq/lectionary e LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Buscar oração';

  @override
  String get noPrayerFound => 'Nenhuma oração encontrada.';

  @override
  String get favorites => 'Favoritas';

  @override
  String get prayerNotFound => 'Oração não encontrada.';

  @override
  String addFavorite(String title) {
    return 'Marcar $title como favorita';
  }

  @override
  String removeFavorite(String title) {
    return 'Tirar $title das favoritas';
  }

  @override
  String get novenas => 'Novenas';

  @override
  String get novenaStart => 'Começar a novena';

  @override
  String novenaDayOf(int n) {
    return 'Dia $n de 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'Rezei o dia $n';
  }

  @override
  String get novenaPrayedToday => 'Rezado hoje';

  @override
  String get novenaDone => 'Novena concluída. Deus seja louvado!';

  @override
  String novenaStartsOn(String date) {
    return 'Começa em $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'Em andamento · dia $n de 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'Em andamento · hoje é o dia $n de 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · dia $n de 9';
  }

  @override
  String get novenaPray => 'Rezar';

  @override
  String get novenaSwitchTitle => 'Trocar de novena?';

  @override
  String novenaSwitchBody(String title) {
    return 'Você está rezando a $title. Se trocar, ela para no dia em que está.';
  }

  @override
  String get novenaSwitch => 'Trocar';

  @override
  String get novenaOpening => 'Para começar';

  @override
  String get novenaClosingPrayer => 'Oração final';

  @override
  String get novenaStop => 'Parar esta novena';

  @override
  String get novenaStopTitle => 'Parar a novena?';

  @override
  String get novenaStopBody => 'O progresso dos dias já rezados será apagado.';

  @override
  String get novenaStopConfirm => 'Parar';

  @override
  String get novenaNotFound => 'Novena não encontrada.';

  @override
  String get saintOfDay => 'Santo do dia';

  @override
  String get readMore => 'Ler mais';

  @override
  String get readLess => 'Ler menos';

  @override
  String get reminders => 'Lembretes';

  @override
  String get reminderRosary => 'Lembrar do terço todo dia';

  @override
  String reminderTime(String time) {
    return 'Horário: $time';
  }

  @override
  String get reminderAngelus => 'Ângelus ao meio-dia';

  @override
  String get reminderAngelusHint => 'No Tempo Pascal, a Rainha do Céu.';

  @override
  String get reminderNovena => 'Lembrar da novena em andamento';

  @override
  String get reminderNovenaHint => 'Todo dia, até terminar a novena.';

  @override
  String get reminderNovenaStart => 'Avisar quando uma novena começar';

  @override
  String get reminderNovenaStartHint => 'Às 9h do primeiro dia de cada novena.';

  @override
  String get remindersOffInPhone =>
      'Os avisos do Rosário Vivo estão desligados no celular, então os lembretes não vão chegar.';

  @override
  String get remindersAllow => 'Permitir avisos';

  @override
  String get remindersDenied =>
      'Para receber lembretes, permita as notificações do Rosário Vivo nos ajustes do celular.';

  @override
  String get reminderRosaryTitle => 'Hora do terço';

  @override
  String get reminderRosaryBody => 'Vamos rezar o terço de hoje?';

  @override
  String get reminderAngelusTitle => 'Ângelus';

  @override
  String get reminderReginaTitle => 'Rainha do Céu';

  @override
  String get reminderAngelusBody => 'Meio-dia: um momento com Nossa Senhora.';

  @override
  String get reminderNovenaBody => 'Hora de rezar o dia da sua novena.';

  @override
  String get reminderNovenaStartTitle => 'Começa hoje uma novena';

  @override
  String get notNow => 'Agora não';

  @override
  String get tipTitle => 'Fazer uma oferta';

  @override
  String get tipIntro =>
      'O Rosário Vivo é grátis, sem anúncio e sem cadastro, para todos. Se ele te ajuda a rezar, você pode ajudar com uma oferta de R\$ 5 a R\$ 50, quantas vezes quiser.';

  @override
  String get storeUnavailable =>
      'Não foi possível falar com a loja agora. Confira a internet e tente de novo.';

  @override
  String get offeringPending => 'Pagamento em análise. Obrigado!';

  @override
  String get offeringInviteTitle => 'O Rosário Vivo te ajudou hoje?';

  @override
  String get offeringInviteBody =>
      'Ele é grátis e sem anúncio. Uma oferta ajuda a mantê-lo assim.';

  @override
  String get offeringInviteOpen => 'Fazer uma oferta';

  @override
  String get offeringLink => '💛 Fazer uma oferta';

  @override
  String get offeringInviteChristmas =>
      'Feliz e santo Natal! O Rosário Vivo te acompanhou este ano?';

  @override
  String get offeringInviteEaster =>
      'Feliz Páscoa! O Rosário Vivo te ajudou nesta Semana Santa?';

  @override
  String get offeringInviteAparecida =>
      'Nossa Senhora Aparecida, rogai por nós! Quer ajudar o Rosário Vivo?';

  @override
  String get offeringInviteNewYear =>
      'Feliz Ano Novo com Maria! Quer ajudar o Rosário Vivo?';

  @override
  String get offeringInviteNovena =>
      'Novena concluída! O Rosário Vivo te ajudou nesses nove dias?';

  @override
  String get offeringInviteRosaryDay =>
      'Hoje é dia de Nossa Senhora do Rosário! Quer ajudar o Rosário Vivo?';

  @override
  String get offeringInviteRosaryMonth =>
      'Outubro, mês do Rosário! O Rosário Vivo te ajuda a rezar?';

  @override
  String get offeringInviteFatima =>
      'Nossa Senhora de Fátima pediu o terço todos os dias. Quer ajudar o Rosário Vivo?';

  @override
  String get offeringInviteMothersDay =>
      'Feliz Dia das Mães, com a Mãe de Deus! Quer ajudar o Rosário Vivo?';

  @override
  String get offeringInviteMaryMonth =>
      'Maio, mês de Maria! O Rosário Vivo te ajuda a rezar?';

  @override
  String get offeringInviteImmaculate =>
      'Imaculada Conceição, rogai por nós! Quer ajudar o Rosário Vivo?';

  @override
  String get offeringInvitePentecost =>
      'Vinde, Espírito Santo! Quer ajudar o Rosário Vivo?';

  @override
  String get offeringInviteAnniversary =>
      'Faz um ano que rezamos juntos! Quer ajudar o Rosário Vivo?';

  @override
  String get offeringInviteFullRosary =>
      'Rosário completo! Que bênção. O Rosário Vivo te ajudou hoje?';

  @override
  String get milestoneDays7 => 'Que bênção: 7 dias rezando o terço! 🙏';

  @override
  String get milestoneDays30 => 'Que bênção: 30 dias rezando o terço! 🙏';

  @override
  String get milestoneRosaries100 => 'Que bênção: 100 terços rezados! 🙏';

  @override
  String get shareApp => 'Compartilhar o Rosário Vivo';

  @override
  String shareText(String url) {
    return 'Estou rezando o terço com o Rosário Vivo: terço com voz, liturgia do dia e novenas, grátis e sem anúncio. Baixe: $url';
  }

  @override
  String get rateApp => 'Avaliar o app';

  @override
  String get tipThanks => 'Deus lhe pague pela oferta!';

  @override
  String get reportError => 'Reportar um erro';

  @override
  String get monthCalendarOpen => 'Ver o mês inteiro';

  @override
  String get monthPrevious => 'Mês anterior';

  @override
  String get monthNext => 'Próximo mês';

  @override
  String get lifePlanTitle => 'Plano de Vida';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Neste mês: $n dias com terço',
      one: 'Neste mês: 1 dia com terço',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias de novena',
      one: '1 dia de novena',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Quando você rezar, os dias aparecem aqui.';

  @override
  String get lifePlanMarkRosary => 'terço';

  @override
  String get lifePlanMarkNovena => 'novena';

  @override
  String get tryAgain => 'Tentar de novo';

  @override
  String get contentError =>
      'Não foi possível abrir este conteúdo. Tente de novo; se continuar, feche e abra o app.';

  @override
  String get termsOfUse => 'Termos de uso';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get reportErrorFallback =>
      'Escreva para contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Domínio público';

  @override
  String get sacredArtZoom => 'Ampliar a pintura';

  @override
  String get audioChannelName => 'Terço em áudio';

  @override
  String get remindersChannelName => 'Lembretes de oração';

  @override
  String get sleepMusicLicense => 'Músicas para dormir';

  @override
  String get reportSubject => 'Rosário Vivo – erro';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageAuto => 'Automático (idioma do celular)';

  @override
  String get languagePt => 'Português (Brasil)';

  @override
  String get languagePtPT => 'Português (Portugal)';

  @override
  String get languageEs => 'Español';

  @override
  String get languageEn => 'English';

  @override
  String get languageFr => 'Français';

  @override
  String get languageIt => 'Italiano';

  @override
  String get languagePl => 'Polski';

  @override
  String get languageDe => 'Deutsch';

  @override
  String get languageId => 'Bahasa Indonesia';

  @override
  String get languageVi => 'Tiếng Việt';

  @override
  String get languageKo => '한국어';

  @override
  String get languageHu => 'Magyar';

  @override
  String get languageNl => 'Nederlands';

  @override
  String get languageHr => 'Hrvatski';

  @override
  String get languageSk => 'Slovenčina';

  @override
  String get languageLt => 'Lietuvių';

  @override
  String get calendarCountryTitle => 'País do calendário';

  @override
  String get calendarAuto => 'Automático';

  @override
  String get calendarBrazil => 'Brasil';

  @override
  String get calendarRoman => 'Calendário Romano Geral';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'México',
      'CO': 'Colômbia',
      'AR': 'Argentina',
      'ES': 'Espanha',
      'PE': 'Peru',
      'VE': 'Venezuela',
      'EC': 'Equador',
      'CL': 'Chile',
      'GT': 'Guatemala',
      'BO': 'Bolívia',
      'PY': 'Paraguai',
      'DO': 'República Dominicana',
      'HN': 'Honduras',
      'CR': 'Costa Rica',
      'SV': 'El Salvador',
      'NI': 'Nicarágua',
      'PA': 'Panamá',
      'UY': 'Uruguai',
      'PR': 'Porto Rico',
      'GQ': 'Guiné Equatorial',
      'US': 'Estados Unidos',
      'PT': 'Portugal',
      'AO': 'Angola',
      'MZ': 'Moçambique',
      'CV': 'Cabo Verde',
      'GW': 'Guiné-Bissau',
      'ST': 'São Tomé e Príncipe',
      'TL': 'Timor-Leste',
      'PH': 'Filipinas',
      'NG': 'Nigéria',
      'IN': 'Índia',
      'UG': 'Uganda',
      'TZ': 'Tanzânia',
      'KE': 'Quênia',
      'CA': 'Canadá',
      'GB': 'Reino Unido',
      'IE': 'Irlanda',
      'AU': 'Austrália',
      'NZ': 'Nova Zelândia',
      'GH': 'Gana',
      'ZM': 'Zâmbia',
      'MW': 'Malawi',
      'ZA': 'África do Sul',
      'FR': 'França',
      'BE': 'Bélgica',
      'CH': 'Suíça',
      'LU': 'Luxemburgo',
      'HT': 'Haiti',
      'CD': 'RD Congo',
      'CM': 'Camarões',
      'CI': 'Costa do Marfim',
      'MG': 'Madagascar',
      'BI': 'Burundi',
      'RW': 'Ruanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benim',
      'GA': 'Gabão',
      'CG': 'Congo-Brazzaville',
      'IT': 'Itália',
      'SM': 'San Marino',
      'VA': 'Vaticano',
      'PL': 'Polônia',
      'DE': 'Alemanha',
      'AT': 'Áustria',
      'LI': 'Liechtenstein',
      'ID': 'Indonésia',
      'VN': 'Vietnã',
      'KR': 'Coreia do Sul',
      'HU': 'Hungria',
      'NL': 'Países Baixos',
      'SR': 'Suriname',
      'HR': 'Croácia',
      'BA': 'Bósnia e Herzegovina',
      'SK': 'Eslováquia',
      'LT': 'Lituânia',
      'other': '$code',
    });
    return '$_temp0';
  }
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class AppLocalizationsPtPt extends AppLocalizationsPt {
  AppLocalizationsPtPt() : super('pt_PT');

  @override
  String get displaySample => 'Avé Maria, cheia de graça, o Senhor é convosco.';

  @override
  String get rosaryOptionsTitle => 'Definições do terço';

  @override
  String get optSalveRainha => 'Salve Rainha';

  @override
  String get rosaryOtherBody =>
      'Estás a meio de um terço. Se começares outro, perde-se o sítio onde paraste.';

  @override
  String get tapForNext => 'Toca para a oração seguinte';

  @override
  String get rosaryDoneText => 'Que Nossa Senhora interceda por ti.';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'Gozoso',
      'luminosos': 'Luminoso',
      'dolorosos': 'Doloroso',
      'other': 'Glorioso',
    });
    return '$n.º Mistério $_temp0';
  }

  @override
  String aveOrdinal(int n) {
    return '$n.ª Avé-Maria';
  }

  @override
  String mercyDecade(int n) {
    return '$n.ª dezena';
  }

  @override
  String beadOrdinal(int n) {
    return '$n.ª conta';
  }

  @override
  String get voiceMale => 'Voz masculina (Pedro)';

  @override
  String get voiceFemale => 'Voz feminina (Joana)';

  @override
  String get creditsVoices =>
      'Vozes do terço: Pedro e Joana, geradas com ElevenLabs.';

  @override
  String seasonWeek(int n) {
    return '$n.ª semana';
  }

  @override
  String get readingFirst => '1.ª leitura';

  @override
  String get readingSecond => '2.ª leitura';

  @override
  String get readOnCnbb => 'Ler as leituras do dia';

  @override
  String get searchPrayers => 'Procurar oração';

  @override
  String novenaInProgress(int n) {
    return 'Em curso · dia $n de 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'Em curso · hoje é o dia $n de 9';
  }

  @override
  String novenaSwitchBody(String title) {
    return 'Estás a rezar a $title. Se trocares, ela para no dia em que está.';
  }

  @override
  String get reminderRosary => 'Lembrar o terço todos os dias';

  @override
  String get reminderNovena => 'Lembrar a novena em curso';

  @override
  String get reminderNovenaHint => 'Todos os dias, até terminar a novena.';

  @override
  String get remindersOffInPhone =>
      'Os avisos do Rosário Vivo estão desligados no telemóvel, por isso os lembretes não vão chegar.';

  @override
  String get remindersDenied =>
      'Para receber lembretes, permite as notificações do Rosário Vivo nas definições do telemóvel.';

  @override
  String get reminderNovenaBody => 'Hora de rezar o dia da tua novena.';

  @override
  String get tipIntro =>
      'O Rosário Vivo é grátis, sem anúncios e sem registo, para todos. Se te ajuda a rezar, podes ajudar com uma oferta, as vezes que quiseres.';

  @override
  String get storeUnavailable =>
      'Não foi possível comunicar com a loja agora. Verifica a internet e tenta novamente.';

  @override
  String get offeringInviteTitle => 'O Rosário Vivo ajudou-te hoje?';

  @override
  String get offeringInviteBody =>
      'É grátis e sem anúncios. Uma oferta ajuda a mantê-lo assim.';

  @override
  String get offeringInviteChristmas =>
      'Feliz e santo Natal! O Rosário Vivo acompanhou-te este ano?';

  @override
  String get offeringInviteEaster =>
      'Feliz Páscoa! O Rosário Vivo ajudou-te nesta Semana Santa?';

  @override
  String get offeringInviteAparecida =>
      'Nossa Senhora Aparecida, rogai por nós! Queres ajudar o Rosário Vivo?';

  @override
  String get offeringInviteNewYear =>
      'Feliz Ano Novo com Maria! Queres ajudar o Rosário Vivo?';

  @override
  String get offeringInviteNovena =>
      'Novena concluída! O Rosário Vivo ajudou-te nestes nove dias?';

  @override
  String get offeringInviteRosaryDay =>
      'Hoje é dia de Nossa Senhora do Rosário! Queres ajudar o Rosário Vivo?';

  @override
  String get offeringInviteRosaryMonth =>
      'Outubro, mês do Rosário! O Rosário Vivo ajuda-te a rezar?';

  @override
  String get offeringInviteFatima =>
      'Nossa Senhora de Fátima pediu o terço todos os dias. Queres ajudar o Rosário Vivo?';

  @override
  String get offeringInviteMothersDay =>
      'Feliz Dia da Mãe, com a Mãe de Deus! Queres ajudar o Rosário Vivo?';

  @override
  String get offeringInviteMaryMonth =>
      'Maio, mês de Maria! O Rosário Vivo ajuda-te a rezar?';

  @override
  String get offeringInviteImmaculate =>
      'Imaculada Conceição, rogai por nós! Queres ajudar o Rosário Vivo?';

  @override
  String get offeringInvitePentecost =>
      'Vinde, Espírito Santo! Queres ajudar o Rosário Vivo?';

  @override
  String get offeringInviteAnniversary =>
      'Faz um ano que rezamos juntos! Queres ajudar o Rosário Vivo?';

  @override
  String get offeringInviteFullRosary =>
      'Rosário completo! Que bênção. O Rosário Vivo ajudou-te hoje?';

  @override
  String get milestoneDays7 => 'Que bênção: 7 dias a rezar o terço! 🙏';

  @override
  String get milestoneDays30 => 'Que bênção: 30 dias a rezar o terço! 🙏';

  @override
  String get shareApp => 'Partilhar o Rosário Vivo';

  @override
  String shareText(String url) {
    return 'Estou a rezar o terço com o Rosário Vivo: terço com voz, liturgia do dia e novenas, grátis e sem anúncios. Descarrega: $url';
  }

  @override
  String get rateApp => 'Avaliar a aplicação';

  @override
  String get tipThanks => 'Bem-haja pela oferta!';

  @override
  String get reportError => 'Comunicar um erro';

  @override
  String get lifePlanEmpty => 'Quando rezares, os dias aparecem aqui.';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get contentError =>
      'Não foi possível abrir este conteúdo. Tenta novamente; se continuar, fecha e abre a aplicação.';

  @override
  String get termsOfUse => 'Termos de utilização';

  @override
  String get reportErrorFallback =>
      'Escreve para contato@tonetisistemas.com.br';

  @override
  String get languageAuto => 'Automático (idioma do telemóvel)';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'PT': 'Portugal',
      'AO': 'Angola',
      'MZ': 'Moçambique',
      'CV': 'Cabo Verde',
      'GW': 'Guiné-Bissau',
      'ST': 'São Tomé e Príncipe',
      'TL': 'Timor-Leste',
      'MX': 'México',
      'CO': 'Colômbia',
      'AR': 'Argentina',
      'ES': 'Espanha',
      'PE': 'Peru',
      'VE': 'Venezuela',
      'EC': 'Equador',
      'CL': 'Chile',
      'GT': 'Guatemala',
      'BO': 'Bolívia',
      'PY': 'Paraguai',
      'DO': 'República Dominicana',
      'HN': 'Honduras',
      'CR': 'Costa Rica',
      'SV': 'El Salvador',
      'NI': 'Nicarágua',
      'PA': 'Panamá',
      'UY': 'Uruguai',
      'PR': 'Porto Rico',
      'GQ': 'Guiné Equatorial',
      'US': 'Estados Unidos',
      'PH': 'Filipinas',
      'NG': 'Nigéria',
      'IN': 'Índia',
      'UG': 'Uganda',
      'TZ': 'Tanzânia',
      'KE': 'Quénia',
      'CA': 'Canadá',
      'GB': 'Reino Unido',
      'IE': 'Irlanda',
      'AU': 'Austrália',
      'NZ': 'Nova Zelândia',
      'GH': 'Gana',
      'ZM': 'Zâmbia',
      'MW': 'Malawi',
      'ZA': 'África do Sul',
      'FR': 'França',
      'BE': 'Bélgica',
      'CH': 'Suíça',
      'LU': 'Luxemburgo',
      'HT': 'Haiti',
      'CD': 'RD Congo',
      'CM': 'Camarões',
      'CI': 'Costa do Marfim',
      'MG': 'Madagáscar',
      'BI': 'Burúndi',
      'RW': 'Ruanda',
      'BF': 'Burquina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benim',
      'GA': 'Gabão',
      'CG': 'Congo-Brazzaville',
      'IT': 'Itália',
      'SM': 'São Marinho',
      'VA': 'Vaticano',
      'PL': 'Polónia',
      'DE': 'Alemanha',
      'AT': 'Áustria',
      'LI': 'Listenstaine',
      'ID': 'Indonésia',
      'VN': 'Vietname',
      'KR': 'Coreia do Sul',
      'HU': 'Hungria',
      'NL': 'Países Baixos',
      'SR': 'Suriname',
      'HR': 'Croácia',
      'BA': 'Bósnia e Herzegovina',
      'SK': 'Eslováquia',
      'LT': 'Lituânia',
      'other': '$code',
    });
    return '$_temp0';
  }
}
