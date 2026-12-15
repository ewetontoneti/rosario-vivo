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
  String mysteryOrdinal(int n, String set) {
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
  String get voicesGenerated => 'As vozes são geradas por computador.';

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
  String get supporterTitle => 'Seja Apoiador';

  @override
  String get supporterIntro =>
      'O Rosário Vivo é sem anúncio e nenhuma oração fica trancada. Quem apoia mantém o app vivo e ganha alguns extras.';

  @override
  String get supporterMonthly => 'Mensal';

  @override
  String get supporterAnnual => 'Anual';

  @override
  String get supporterLifetime => 'Para sempre';

  @override
  String get supporterRestore => 'Restaurar compra';

  @override
  String get supporterRestored => 'Compra restaurada. Obrigado por apoiar!';

  @override
  String get supporterRestoreNone =>
      'Nenhuma compra encontrada nesta conta da loja.';

  @override
  String get supporterStoreDown =>
      'Não foi possível falar com a loja agora. Confira a internet e tente de novo.';

  @override
  String get supporterPending =>
      'Pagamento em análise. Os extras abrem assim que a loja confirmar.';

  @override
  String get supporterThanks => 'Você é Apoiador. Obrigado!';

  @override
  String get supporterManage => 'Gerenciar ou cancelar';

  @override
  String get supporterOnly => 'Do Apoiador';

  @override
  String get supporterSubscribe => 'Apoiar';

  @override
  String get supporterYouAre => 'Você é Apoiador';

  @override
  String get supporterInviteTitle => 'Conheça o Apoiador';

  @override
  String get supporterInviteBody =>
      'O app é sem anúncio. Quem apoia ajuda a mantê-lo e ganha alguns extras.';

  @override
  String get supporterInviteOpen => 'Ver o Apoiador';

  @override
  String get notNow => 'Agora não';

  @override
  String get tipTitle => 'Fazer uma oferta';

  @override
  String get tipIntro =>
      'Uma ajuda única, de qualquer valor abaixo. Não libera extras, é só um presente para manter o app.';

  @override
  String get tipThanks => 'Deus lhe pague pela oferta!';

  @override
  String get trialEndingTitle => 'Seu teste do Apoiador acaba em 2 dias';

  @override
  String get trialEndingBody =>
      'Se não quiser continuar, cancele na loja. Nenhuma oração vai ficar trancada.';

  @override
  String get reportError => 'Reportar um erro';

  @override
  String get monthCalendarOpen => 'Ver o mês inteiro';

  @override
  String get monthPrevious => 'Mês anterior';

  @override
  String get monthNext => 'Próximo mês';

  @override
  String get extraMonthCalendar => 'Calendário do mês inteiro';

  @override
  String get extraMonthCalendarHint =>
      'Veja a liturgia de todos os dias do mês.';

  @override
  String get extraColorThemes => 'Temas de cores';

  @override
  String get extraColorThemesHint => 'Escolha a cor de destaque do app.';

  @override
  String get extraLifePlan => 'Plano de Vida';

  @override
  String get extraLifePlanHint =>
      'Um registro discreto dos dias em que você rezou.';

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
  String get continueLabel => 'Continuar';

  @override
  String supporterPerMonth(String price) {
    return '$price por mês';
  }

  @override
  String supporterPerYear(String price) {
    return '$price por ano';
  }

  @override
  String supporterOnce(String price) {
    return '$price uma vez só';
  }

  @override
  String supporterTrialThenMonth(String price) {
    return '7 dias grátis; depois, $price por mês';
  }

  @override
  String supporterTrialThenYear(String price) {
    return '7 dias grátis; depois, $price por ano';
  }

  @override
  String get supporterAutoRenew =>
      'A assinatura renova sozinha no fim de cada período, a menos que seja cancelada até 24 horas antes. O \"Para sempre\" é pago uma vez só.';

  @override
  String get supporterCancelPlay =>
      'Cancele quando quiser na Play Store, em Assinaturas.';

  @override
  String get supporterCancelIos =>
      'Cancele quando quiser nos Ajustes do iPhone, em Assinaturas.';

  @override
  String get termsOfUse => 'Termos de uso';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get trialPermissionNote =>
      'Para avisar 2 dias antes do fim do teste, o app precisa poder mandar avisos.';

  @override
  String supporterRenews(String date) {
    return 'Renova em $date';
  }

  @override
  String supporterEnds(String date) {
    return 'Termina em $date';
  }

  @override
  String supporterTrialUntil(String date) {
    return 'Teste grátis até $date';
  }

  @override
  String get reportErrorFallback =>
      'Escreva para contato@tonetisistemas.com.br';
}
