import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ko'),
    Locale('lt'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'PT'),
    Locale('sk'),
    Locale('vi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In pt, this message translates to:
  /// **'Rosário Vivo'**
  String get appTitle;

  /// No description provided for @tabToday.
  ///
  /// In pt, this message translates to:
  /// **'Hoje'**
  String get tabToday;

  /// No description provided for @tabRosary.
  ///
  /// In pt, this message translates to:
  /// **'Terço'**
  String get tabRosary;

  /// No description provided for @tabPrayers.
  ///
  /// In pt, this message translates to:
  /// **'Orações'**
  String get tabPrayers;

  /// No description provided for @tabMe.
  ///
  /// In pt, this message translates to:
  /// **'Eu'**
  String get tabMe;

  /// No description provided for @tabOffering.
  ///
  /// In pt, this message translates to:
  /// **'Ofertar'**
  String get tabOffering;

  /// No description provided for @displayTitle.
  ///
  /// In pt, this message translates to:
  /// **'Tamanho da letra'**
  String get displayTitle;

  /// No description provided for @displaySample.
  ///
  /// In pt, this message translates to:
  /// **'Ave Maria, cheia de graça, o Senhor é convosco.'**
  String get displaySample;

  /// No description provided for @decreaseFont.
  ///
  /// In pt, this message translates to:
  /// **'Diminuir a letra'**
  String get decreaseFont;

  /// No description provided for @increaseFont.
  ///
  /// In pt, this message translates to:
  /// **'Aumentar a letra'**
  String get increaseFont;

  /// No description provided for @themeTitle.
  ///
  /// In pt, this message translates to:
  /// **'Tema'**
  String get themeTitle;

  /// No description provided for @themeLight.
  ///
  /// In pt, this message translates to:
  /// **'Claro'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In pt, this message translates to:
  /// **'Escuro'**
  String get themeDark;

  /// No description provided for @themeSepia.
  ///
  /// In pt, this message translates to:
  /// **'Sépia'**
  String get themeSepia;

  /// No description provided for @accentTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cor de destaque'**
  String get accentTitle;

  /// No description provided for @accentManto.
  ///
  /// In pt, this message translates to:
  /// **'Padrão'**
  String get accentManto;

  /// No description provided for @accentRosa.
  ///
  /// In pt, this message translates to:
  /// **'Rosa'**
  String get accentRosa;

  /// No description provided for @accentVerde.
  ///
  /// In pt, this message translates to:
  /// **'Verde'**
  String get accentVerde;

  /// No description provided for @accentDourado.
  ///
  /// In pt, this message translates to:
  /// **'Dourado'**
  String get accentDourado;

  /// No description provided for @rosaryOptionsTitle.
  ///
  /// In pt, this message translates to:
  /// **'Ajustes do terço'**
  String get rosaryOptionsTitle;

  /// No description provided for @optOferecimento.
  ///
  /// In pt, this message translates to:
  /// **'Oferecimento'**
  String get optOferecimento;

  /// No description provided for @optAbertura.
  ///
  /// In pt, this message translates to:
  /// **'Creio e orações iniciais'**
  String get optAbertura;

  /// No description provided for @optOMeuJesus.
  ///
  /// In pt, this message translates to:
  /// **'Ó meu Jesus (depois do Glória)'**
  String get optOMeuJesus;

  /// No description provided for @optAgradecimento.
  ///
  /// In pt, this message translates to:
  /// **'Agradecimento'**
  String get optAgradecimento;

  /// No description provided for @optSalveRainha.
  ///
  /// In pt, this message translates to:
  /// **'Salve-Rainha'**
  String get optSalveRainha;

  /// No description provided for @optAppliesNext.
  ///
  /// In pt, this message translates to:
  /// **'Vale a partir do próximo terço'**
  String get optAppliesNext;

  /// No description provided for @rosaryToday.
  ///
  /// In pt, this message translates to:
  /// **'Terço de hoje'**
  String get rosaryToday;

  /// No description provided for @rosaryPray.
  ///
  /// In pt, this message translates to:
  /// **'Rezar o terço'**
  String get rosaryPray;

  /// No description provided for @rosaryContinue.
  ///
  /// In pt, this message translates to:
  /// **'Continuar o terço'**
  String get rosaryContinue;

  /// No description provided for @rosaryRestart.
  ///
  /// In pt, this message translates to:
  /// **'Recomeçar'**
  String get rosaryRestart;

  /// No description provided for @rosaryOtherTitle.
  ///
  /// In pt, this message translates to:
  /// **'Começar outro terço?'**
  String get rosaryOtherTitle;

  /// No description provided for @rosaryOtherBody.
  ///
  /// In pt, this message translates to:
  /// **'Você está no meio de um terço. Se começar outro, o lugar onde parou será perdido.'**
  String get rosaryOtherBody;

  /// No description provided for @rosaryOtherConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Começar outro'**
  String get rosaryOtherConfirm;

  /// No description provided for @rosaryRestartTitle.
  ///
  /// In pt, this message translates to:
  /// **'Recomeçar do início?'**
  String get rosaryRestartTitle;

  /// No description provided for @rosaryRestartBody.
  ///
  /// In pt, this message translates to:
  /// **'O terço volta para o Sinal da Cruz.'**
  String get rosaryRestartBody;

  /// No description provided for @cancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @rosaryOthers.
  ///
  /// In pt, this message translates to:
  /// **'Outros terços'**
  String get rosaryOthers;

  /// No description provided for @rosaryFull.
  ///
  /// In pt, this message translates to:
  /// **'Rosário completo'**
  String get rosaryFull;

  /// No description provided for @rosaryMercy.
  ///
  /// In pt, this message translates to:
  /// **'Terço da Misericórdia'**
  String get rosaryMercy;

  /// No description provided for @tapForNext.
  ///
  /// In pt, this message translates to:
  /// **'Toque para a próxima oração'**
  String get tapForNext;

  /// No description provided for @back.
  ///
  /// In pt, this message translates to:
  /// **'Voltar'**
  String get back;

  /// No description provided for @backOnePrayer.
  ///
  /// In pt, this message translates to:
  /// **'Voltar uma oração'**
  String get backOnePrayer;

  /// No description provided for @close.
  ///
  /// In pt, this message translates to:
  /// **'Fechar'**
  String get close;

  /// No description provided for @rosaryDone.
  ///
  /// In pt, this message translates to:
  /// **'Terço concluído'**
  String get rosaryDone;

  /// No description provided for @rosaryDoneText.
  ///
  /// In pt, this message translates to:
  /// **'Que Nossa Senhora interceda por você.'**
  String get rosaryDoneText;

  /// No description provided for @backHome.
  ///
  /// In pt, this message translates to:
  /// **'Voltar ao início'**
  String get backHome;

  /// No description provided for @prayAgain.
  ///
  /// In pt, this message translates to:
  /// **'Rezar de novo'**
  String get prayAgain;

  /// No description provided for @introLabel.
  ///
  /// In pt, this message translates to:
  /// **'Orações iniciais'**
  String get introLabel;

  /// No description provided for @mysteryOrdinal.
  ///
  /// In pt, this message translates to:
  /// **'{n}º Mistério {set, select, gozosos{Gozoso} luminosos{Luminoso} dolorosos{Doloroso} other{Glorioso}}'**
  String mysteryOrdinal(String n, String set);

  /// No description provided for @aveOrdinal.
  ///
  /// In pt, this message translates to:
  /// **'{n}ª Ave-Maria'**
  String aveOrdinal(int n);

  /// No description provided for @mercyDecade.
  ///
  /// In pt, this message translates to:
  /// **'{n}ª dezena'**
  String mercyDecade(int n);

  /// No description provided for @beadOrdinal.
  ///
  /// In pt, this message translates to:
  /// **'{n}ª conta'**
  String beadOrdinal(int n);

  /// No description provided for @churchMode.
  ///
  /// In pt, this message translates to:
  /// **'Modo igreja'**
  String get churchMode;

  /// No description provided for @audioPlay.
  ///
  /// In pt, this message translates to:
  /// **'Rezar com voz'**
  String get audioPlay;

  /// No description provided for @audioPause.
  ///
  /// In pt, this message translates to:
  /// **'Pausar'**
  String get audioPause;

  /// No description provided for @voiceSection.
  ///
  /// In pt, this message translates to:
  /// **'Voz'**
  String get voiceSection;

  /// No description provided for @audioEnabled.
  ///
  /// In pt, this message translates to:
  /// **'Rezar com voz'**
  String get audioEnabled;

  /// No description provided for @voiceMale.
  ///
  /// In pt, this message translates to:
  /// **'Voz masculina (Leo)'**
  String get voiceMale;

  /// No description provided for @voiceFemale.
  ///
  /// In pt, this message translates to:
  /// **'Voz feminina (Elena)'**
  String get voiceFemale;

  /// No description provided for @voicePreview.
  ///
  /// In pt, this message translates to:
  /// **'Ouvir'**
  String get voicePreview;

  /// No description provided for @speedTitle.
  ///
  /// In pt, this message translates to:
  /// **'Velocidade da reza'**
  String get speedTitle;

  /// No description provided for @speedHint.
  ///
  /// In pt, this message translates to:
  /// **'À esquerda, mais devagar; à direita, mais rápido.'**
  String get speedHint;

  /// No description provided for @sleepMusicTitle.
  ///
  /// In pt, this message translates to:
  /// **'Música para dormir'**
  String get sleepMusicTitle;

  /// No description provided for @sleepMusicHint.
  ///
  /// In pt, this message translates to:
  /// **'Toca baixinho por baixo da voz, só no modo dormir.'**
  String get sleepMusicHint;

  /// No description provided for @sleepTrack1.
  ///
  /// In pt, this message translates to:
  /// **'Gymnopédie nº 1 — Satie'**
  String get sleepTrack1;

  /// No description provided for @sleepTrack2.
  ///
  /// In pt, this message translates to:
  /// **'Prelúdio em Dó maior — Bach'**
  String get sleepTrack2;

  /// No description provided for @sleepTrack3.
  ///
  /// In pt, this message translates to:
  /// **'Noturno em Mi menor (póstumo) — Chopin'**
  String get sleepTrack3;

  /// No description provided for @voicesGenerated.
  ///
  /// In pt, this message translates to:
  /// **'As vozes são geradas por computador.'**
  String get voicesGenerated;

  /// No description provided for @widgetToday.
  ///
  /// In pt, this message translates to:
  /// **'Hoje'**
  String get widgetToday;

  /// No description provided for @creditsVoices.
  ///
  /// In pt, this message translates to:
  /// **'Vozes do terço: Leo Antonio e Elena Vinter, geradas com ElevenLabs.'**
  String get creditsVoices;

  /// No description provided for @modeMenu.
  ///
  /// In pt, this message translates to:
  /// **'Modos do terço'**
  String get modeMenu;

  /// No description provided for @modeNormal.
  ///
  /// In pt, this message translates to:
  /// **'Modo normal'**
  String get modeNormal;

  /// No description provided for @modeCar.
  ///
  /// In pt, this message translates to:
  /// **'Modo carro'**
  String get modeCar;

  /// No description provided for @modeSleep.
  ///
  /// In pt, this message translates to:
  /// **'Modo dormir'**
  String get modeSleep;

  /// No description provided for @rankSolemnity.
  ///
  /// In pt, this message translates to:
  /// **'Solenidade'**
  String get rankSolemnity;

  /// No description provided for @rankFeast.
  ///
  /// In pt, this message translates to:
  /// **'Festa'**
  String get rankFeast;

  /// No description provided for @rankMemorial.
  ///
  /// In pt, this message translates to:
  /// **'Memória'**
  String get rankMemorial;

  /// No description provided for @rankOptional.
  ///
  /// In pt, this message translates to:
  /// **'Memória facultativa'**
  String get rankOptional;

  /// No description provided for @seasonAdvent.
  ///
  /// In pt, this message translates to:
  /// **'Advento'**
  String get seasonAdvent;

  /// No description provided for @seasonChristmas.
  ///
  /// In pt, this message translates to:
  /// **'Tempo do Natal'**
  String get seasonChristmas;

  /// No description provided for @seasonOrdinary.
  ///
  /// In pt, this message translates to:
  /// **'Tempo Comum'**
  String get seasonOrdinary;

  /// No description provided for @seasonLent.
  ///
  /// In pt, this message translates to:
  /// **'Quaresma'**
  String get seasonLent;

  /// No description provided for @seasonTriduum.
  ///
  /// In pt, this message translates to:
  /// **'Tríduo Pascal'**
  String get seasonTriduum;

  /// No description provided for @seasonEaster.
  ///
  /// In pt, this message translates to:
  /// **'Tempo Pascal'**
  String get seasonEaster;

  /// No description provided for @seasonWeek.
  ///
  /// In pt, this message translates to:
  /// **'{n}ª semana'**
  String seasonWeek(int n);

  /// No description provided for @sundayCycle.
  ///
  /// In pt, this message translates to:
  /// **'Ano {c}'**
  String sundayCycle(String c);

  /// No description provided for @weekdayCycle.
  ///
  /// In pt, this message translates to:
  /// **'Ano {n, select, 1{I} other{II}}'**
  String weekdayCycle(String n);

  /// No description provided for @readingFirst.
  ///
  /// In pt, this message translates to:
  /// **'1ª leitura'**
  String get readingFirst;

  /// No description provided for @readingPsalm.
  ///
  /// In pt, this message translates to:
  /// **'Salmo'**
  String get readingPsalm;

  /// No description provided for @readingSecond.
  ///
  /// In pt, this message translates to:
  /// **'2ª leitura'**
  String get readingSecond;

  /// No description provided for @readingGospel.
  ///
  /// In pt, this message translates to:
  /// **'Evangelho'**
  String get readingGospel;

  /// No description provided for @readingShort.
  ///
  /// In pt, this message translates to:
  /// **'forma breve: {ref}'**
  String readingShort(String ref);

  /// No description provided for @optionalMemorials.
  ///
  /// In pt, this message translates to:
  /// **'Memória facultativa: {names}'**
  String optionalMemorials(String names);

  /// No description provided for @colorLabel.
  ///
  /// In pt, this message translates to:
  /// **'Cor litúrgica: {color, select, green{verde} red{vermelho} purple{roxo} rose{rosa} other{branco}}'**
  String colorLabel(String color);

  /// No description provided for @readOnCnbb.
  ///
  /// In pt, this message translates to:
  /// **'Ler no site da CNBB'**
  String get readOnCnbb;

  /// No description provided for @linkFailed.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir o site.'**
  String get linkFailed;

  /// No description provided for @nextDays.
  ///
  /// In pt, this message translates to:
  /// **'Próximos dias'**
  String get nextDays;

  /// No description provided for @liturgyToday.
  ///
  /// In pt, this message translates to:
  /// **'Liturgia de hoje'**
  String get liturgyToday;

  /// No description provided for @creditsCalendar.
  ///
  /// In pt, this message translates to:
  /// **'Calendário calculado com base no romcal (licença MIT).'**
  String get creditsCalendar;

  /// No description provided for @creditsReadings.
  ///
  /// In pt, this message translates to:
  /// **'Referências das leituras conferidas com malbq/lectionary e LiturgicalCalendarAPI.'**
  String get creditsReadings;

  /// No description provided for @searchPrayers.
  ///
  /// In pt, this message translates to:
  /// **'Buscar oração'**
  String get searchPrayers;

  /// No description provided for @noPrayerFound.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma oração encontrada.'**
  String get noPrayerFound;

  /// No description provided for @favorites.
  ///
  /// In pt, this message translates to:
  /// **'Favoritas'**
  String get favorites;

  /// No description provided for @prayerNotFound.
  ///
  /// In pt, this message translates to:
  /// **'Oração não encontrada.'**
  String get prayerNotFound;

  /// No description provided for @addFavorite.
  ///
  /// In pt, this message translates to:
  /// **'Marcar {title} como favorita'**
  String addFavorite(String title);

  /// No description provided for @removeFavorite.
  ///
  /// In pt, this message translates to:
  /// **'Tirar {title} das favoritas'**
  String removeFavorite(String title);

  /// No description provided for @novenas.
  ///
  /// In pt, this message translates to:
  /// **'Novenas'**
  String get novenas;

  /// No description provided for @novenaStart.
  ///
  /// In pt, this message translates to:
  /// **'Começar a novena'**
  String get novenaStart;

  /// No description provided for @novenaDayOf.
  ///
  /// In pt, this message translates to:
  /// **'Dia {n} de 9'**
  String novenaDayOf(int n);

  /// No description provided for @novenaPrayedDay.
  ///
  /// In pt, this message translates to:
  /// **'Rezei o dia {n}'**
  String novenaPrayedDay(int n);

  /// No description provided for @novenaPrayedToday.
  ///
  /// In pt, this message translates to:
  /// **'Rezado hoje'**
  String get novenaPrayedToday;

  /// No description provided for @novenaDone.
  ///
  /// In pt, this message translates to:
  /// **'Novena concluída. Deus seja louvado!'**
  String get novenaDone;

  /// No description provided for @novenaStartsOn.
  ///
  /// In pt, this message translates to:
  /// **'Começa em {date}'**
  String novenaStartsOn(String date);

  /// No description provided for @novenaInProgress.
  ///
  /// In pt, this message translates to:
  /// **'Em andamento · dia {n} de 9'**
  String novenaInProgress(int n);

  /// No description provided for @novenaRunningNow.
  ///
  /// In pt, this message translates to:
  /// **'Em andamento · hoje é o dia {n} de 9'**
  String novenaRunningNow(int n);

  /// No description provided for @novenaCard.
  ///
  /// In pt, this message translates to:
  /// **'{title} · dia {n} de 9'**
  String novenaCard(String title, int n);

  /// No description provided for @novenaPray.
  ///
  /// In pt, this message translates to:
  /// **'Rezar'**
  String get novenaPray;

  /// No description provided for @novenaSwitchTitle.
  ///
  /// In pt, this message translates to:
  /// **'Trocar de novena?'**
  String get novenaSwitchTitle;

  /// No description provided for @novenaSwitchBody.
  ///
  /// In pt, this message translates to:
  /// **'Você está rezando a {title}. Se trocar, ela para no dia em que está.'**
  String novenaSwitchBody(String title);

  /// No description provided for @novenaSwitch.
  ///
  /// In pt, this message translates to:
  /// **'Trocar'**
  String get novenaSwitch;

  /// No description provided for @novenaOpening.
  ///
  /// In pt, this message translates to:
  /// **'Para começar'**
  String get novenaOpening;

  /// No description provided for @novenaClosingPrayer.
  ///
  /// In pt, this message translates to:
  /// **'Oração final'**
  String get novenaClosingPrayer;

  /// No description provided for @novenaStop.
  ///
  /// In pt, this message translates to:
  /// **'Parar esta novena'**
  String get novenaStop;

  /// No description provided for @novenaStopTitle.
  ///
  /// In pt, this message translates to:
  /// **'Parar a novena?'**
  String get novenaStopTitle;

  /// No description provided for @novenaStopBody.
  ///
  /// In pt, this message translates to:
  /// **'O progresso dos dias já rezados será apagado.'**
  String get novenaStopBody;

  /// No description provided for @novenaStopConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Parar'**
  String get novenaStopConfirm;

  /// No description provided for @novenaNotFound.
  ///
  /// In pt, this message translates to:
  /// **'Novena não encontrada.'**
  String get novenaNotFound;

  /// No description provided for @saintOfDay.
  ///
  /// In pt, this message translates to:
  /// **'Santo do dia'**
  String get saintOfDay;

  /// No description provided for @readMore.
  ///
  /// In pt, this message translates to:
  /// **'Ler mais'**
  String get readMore;

  /// No description provided for @readLess.
  ///
  /// In pt, this message translates to:
  /// **'Ler menos'**
  String get readLess;

  /// No description provided for @reminders.
  ///
  /// In pt, this message translates to:
  /// **'Lembretes'**
  String get reminders;

  /// No description provided for @reminderRosary.
  ///
  /// In pt, this message translates to:
  /// **'Lembrar do terço todo dia'**
  String get reminderRosary;

  /// No description provided for @reminderTime.
  ///
  /// In pt, this message translates to:
  /// **'Horário: {time}'**
  String reminderTime(String time);

  /// No description provided for @reminderAngelus.
  ///
  /// In pt, this message translates to:
  /// **'Ângelus ao meio-dia'**
  String get reminderAngelus;

  /// No description provided for @reminderAngelusHint.
  ///
  /// In pt, this message translates to:
  /// **'No Tempo Pascal, a Rainha do Céu.'**
  String get reminderAngelusHint;

  /// No description provided for @reminderNovena.
  ///
  /// In pt, this message translates to:
  /// **'Lembrar da novena em andamento'**
  String get reminderNovena;

  /// No description provided for @reminderNovenaHint.
  ///
  /// In pt, this message translates to:
  /// **'Todo dia, até terminar a novena.'**
  String get reminderNovenaHint;

  /// No description provided for @reminderNovenaStart.
  ///
  /// In pt, this message translates to:
  /// **'Avisar quando uma novena começar'**
  String get reminderNovenaStart;

  /// No description provided for @reminderNovenaStartHint.
  ///
  /// In pt, this message translates to:
  /// **'Às 9h do primeiro dia de cada novena.'**
  String get reminderNovenaStartHint;

  /// No description provided for @remindersOffInPhone.
  ///
  /// In pt, this message translates to:
  /// **'Os avisos do Rosário Vivo estão desligados no celular, então os lembretes não vão chegar.'**
  String get remindersOffInPhone;

  /// No description provided for @remindersAllow.
  ///
  /// In pt, this message translates to:
  /// **'Permitir avisos'**
  String get remindersAllow;

  /// No description provided for @remindersDenied.
  ///
  /// In pt, this message translates to:
  /// **'Para receber lembretes, permita as notificações do Rosário Vivo nos ajustes do celular.'**
  String get remindersDenied;

  /// No description provided for @reminderRosaryTitle.
  ///
  /// In pt, this message translates to:
  /// **'Hora do terço'**
  String get reminderRosaryTitle;

  /// No description provided for @reminderRosaryBody.
  ///
  /// In pt, this message translates to:
  /// **'Vamos rezar o terço de hoje?'**
  String get reminderRosaryBody;

  /// No description provided for @reminderAngelusTitle.
  ///
  /// In pt, this message translates to:
  /// **'Ângelus'**
  String get reminderAngelusTitle;

  /// No description provided for @reminderReginaTitle.
  ///
  /// In pt, this message translates to:
  /// **'Rainha do Céu'**
  String get reminderReginaTitle;

  /// No description provided for @reminderAngelusBody.
  ///
  /// In pt, this message translates to:
  /// **'Meio-dia: um momento com Nossa Senhora.'**
  String get reminderAngelusBody;

  /// No description provided for @reminderNovenaBody.
  ///
  /// In pt, this message translates to:
  /// **'Hora de rezar o dia da sua novena.'**
  String get reminderNovenaBody;

  /// No description provided for @reminderNovenaStartTitle.
  ///
  /// In pt, this message translates to:
  /// **'Começa hoje uma novena'**
  String get reminderNovenaStartTitle;

  /// No description provided for @notNow.
  ///
  /// In pt, this message translates to:
  /// **'Agora não'**
  String get notNow;

  /// No description provided for @tipTitle.
  ///
  /// In pt, this message translates to:
  /// **'Fazer uma oferta'**
  String get tipTitle;

  /// No description provided for @tipIntro.
  ///
  /// In pt, this message translates to:
  /// **'O Rosário Vivo é grátis, sem anúncio e sem cadastro, para todos. Se ele te ajuda a rezar, você pode ajudar com uma oferta de R\$ 5 a R\$ 50, quantas vezes quiser.'**
  String get tipIntro;

  /// No description provided for @storeUnavailable.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível falar com a loja agora. Confira a internet e tente de novo.'**
  String get storeUnavailable;

  /// No description provided for @offeringPending.
  ///
  /// In pt, this message translates to:
  /// **'Pagamento em análise. Obrigado!'**
  String get offeringPending;

  /// No description provided for @offeringInviteTitle.
  ///
  /// In pt, this message translates to:
  /// **'O Rosário Vivo te ajudou hoje?'**
  String get offeringInviteTitle;

  /// No description provided for @offeringInviteBody.
  ///
  /// In pt, this message translates to:
  /// **'Ele é grátis e sem anúncio. Uma oferta ajuda a mantê-lo assim.'**
  String get offeringInviteBody;

  /// No description provided for @offeringInviteOpen.
  ///
  /// In pt, this message translates to:
  /// **'Fazer uma oferta'**
  String get offeringInviteOpen;

  /// No description provided for @offeringLink.
  ///
  /// In pt, this message translates to:
  /// **'💛 Fazer uma oferta'**
  String get offeringLink;

  /// No description provided for @offeringInviteChristmas.
  ///
  /// In pt, this message translates to:
  /// **'Feliz e santo Natal! O Rosário Vivo te acompanhou este ano?'**
  String get offeringInviteChristmas;

  /// No description provided for @offeringInviteEaster.
  ///
  /// In pt, this message translates to:
  /// **'Feliz Páscoa! O Rosário Vivo te ajudou nesta Semana Santa?'**
  String get offeringInviteEaster;

  /// No description provided for @offeringInviteAparecida.
  ///
  /// In pt, this message translates to:
  /// **'Nossa Senhora Aparecida, rogai por nós! Quer ajudar o Rosário Vivo?'**
  String get offeringInviteAparecida;

  /// No description provided for @offeringInviteNewYear.
  ///
  /// In pt, this message translates to:
  /// **'Feliz Ano Novo com Maria! Quer ajudar o Rosário Vivo?'**
  String get offeringInviteNewYear;

  /// No description provided for @offeringInviteNovena.
  ///
  /// In pt, this message translates to:
  /// **'Novena concluída! O Rosário Vivo te ajudou nesses nove dias?'**
  String get offeringInviteNovena;

  /// No description provided for @offeringInviteRosaryDay.
  ///
  /// In pt, this message translates to:
  /// **'Hoje é dia de Nossa Senhora do Rosário! Quer ajudar o Rosário Vivo?'**
  String get offeringInviteRosaryDay;

  /// No description provided for @offeringInviteRosaryMonth.
  ///
  /// In pt, this message translates to:
  /// **'Outubro, mês do Rosário! O Rosário Vivo te ajuda a rezar?'**
  String get offeringInviteRosaryMonth;

  /// No description provided for @offeringInviteFatima.
  ///
  /// In pt, this message translates to:
  /// **'Nossa Senhora de Fátima pediu o terço todos os dias. Quer ajudar o Rosário Vivo?'**
  String get offeringInviteFatima;

  /// No description provided for @offeringInviteMothersDay.
  ///
  /// In pt, this message translates to:
  /// **'Feliz Dia das Mães, com a Mãe de Deus! Quer ajudar o Rosário Vivo?'**
  String get offeringInviteMothersDay;

  /// No description provided for @offeringInviteMaryMonth.
  ///
  /// In pt, this message translates to:
  /// **'Maio, mês de Maria! O Rosário Vivo te ajuda a rezar?'**
  String get offeringInviteMaryMonth;

  /// No description provided for @offeringInviteImmaculate.
  ///
  /// In pt, this message translates to:
  /// **'Imaculada Conceição, rogai por nós! Quer ajudar o Rosário Vivo?'**
  String get offeringInviteImmaculate;

  /// No description provided for @offeringInvitePentecost.
  ///
  /// In pt, this message translates to:
  /// **'Vinde, Espírito Santo! Quer ajudar o Rosário Vivo?'**
  String get offeringInvitePentecost;

  /// No description provided for @offeringInviteAnniversary.
  ///
  /// In pt, this message translates to:
  /// **'Faz um ano que rezamos juntos! Quer ajudar o Rosário Vivo?'**
  String get offeringInviteAnniversary;

  /// No description provided for @offeringInviteFullRosary.
  ///
  /// In pt, this message translates to:
  /// **'Rosário completo! Que bênção. O Rosário Vivo te ajudou hoje?'**
  String get offeringInviteFullRosary;

  /// No description provided for @milestoneDays7.
  ///
  /// In pt, this message translates to:
  /// **'Que bênção: 7 dias rezando o terço! 🙏'**
  String get milestoneDays7;

  /// No description provided for @milestoneDays30.
  ///
  /// In pt, this message translates to:
  /// **'Que bênção: 30 dias rezando o terço! 🙏'**
  String get milestoneDays30;

  /// No description provided for @milestoneRosaries100.
  ///
  /// In pt, this message translates to:
  /// **'Que bênção: 100 terços rezados! 🙏'**
  String get milestoneRosaries100;

  /// No description provided for @shareApp.
  ///
  /// In pt, this message translates to:
  /// **'Compartilhar o Rosário Vivo'**
  String get shareApp;

  /// No description provided for @shareText.
  ///
  /// In pt, this message translates to:
  /// **'Estou rezando o terço com o Rosário Vivo: terço com voz, liturgia do dia e novenas, grátis e sem anúncio. Baixe: {url}'**
  String shareText(String url);

  /// No description provided for @rateApp.
  ///
  /// In pt, this message translates to:
  /// **'Avaliar o app'**
  String get rateApp;

  /// No description provided for @tipThanks.
  ///
  /// In pt, this message translates to:
  /// **'Deus lhe pague pela oferta!'**
  String get tipThanks;

  /// No description provided for @reportError.
  ///
  /// In pt, this message translates to:
  /// **'Reportar um erro'**
  String get reportError;

  /// No description provided for @monthCalendarOpen.
  ///
  /// In pt, this message translates to:
  /// **'Ver o mês inteiro'**
  String get monthCalendarOpen;

  /// No description provided for @monthPrevious.
  ///
  /// In pt, this message translates to:
  /// **'Mês anterior'**
  String get monthPrevious;

  /// No description provided for @monthNext.
  ///
  /// In pt, this message translates to:
  /// **'Próximo mês'**
  String get monthNext;

  /// No description provided for @lifePlanTitle.
  ///
  /// In pt, this message translates to:
  /// **'Plano de Vida'**
  String get lifePlanTitle;

  /// No description provided for @lifePlanRosaryDays.
  ///
  /// In pt, this message translates to:
  /// **'{n, plural, =1{Neste mês: 1 dia com terço} other{Neste mês: {n} dias com terço}}'**
  String lifePlanRosaryDays(int n);

  /// No description provided for @lifePlanNovenaDays.
  ///
  /// In pt, this message translates to:
  /// **'{n, plural, =1{1 dia de novena} other{{n} dias de novena}}'**
  String lifePlanNovenaDays(int n);

  /// No description provided for @lifePlanEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Quando você rezar, os dias aparecem aqui.'**
  String get lifePlanEmpty;

  /// No description provided for @lifePlanMarkRosary.
  ///
  /// In pt, this message translates to:
  /// **'terço'**
  String get lifePlanMarkRosary;

  /// No description provided for @lifePlanMarkNovena.
  ///
  /// In pt, this message translates to:
  /// **'novena'**
  String get lifePlanMarkNovena;

  /// No description provided for @tryAgain.
  ///
  /// In pt, this message translates to:
  /// **'Tentar de novo'**
  String get tryAgain;

  /// No description provided for @contentError.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir este conteúdo. Tente de novo; se continuar, feche e abra o app.'**
  String get contentError;

  /// No description provided for @termsOfUse.
  ///
  /// In pt, this message translates to:
  /// **'Termos de uso'**
  String get termsOfUse;

  /// No description provided for @privacyPolicy.
  ///
  /// In pt, this message translates to:
  /// **'Política de privacidade'**
  String get privacyPolicy;

  /// No description provided for @reportErrorFallback.
  ///
  /// In pt, this message translates to:
  /// **'Escreva para contato@tonetisistemas.com.br'**
  String get reportErrorFallback;

  /// No description provided for @publicDomain.
  ///
  /// In pt, this message translates to:
  /// **'Domínio público'**
  String get publicDomain;

  /// No description provided for @sacredArtZoom.
  ///
  /// In pt, this message translates to:
  /// **'Ampliar a pintura'**
  String get sacredArtZoom;

  /// No description provided for @audioChannelName.
  ///
  /// In pt, this message translates to:
  /// **'Terço em áudio'**
  String get audioChannelName;

  /// No description provided for @remindersChannelName.
  ///
  /// In pt, this message translates to:
  /// **'Lembretes de oração'**
  String get remindersChannelName;

  /// No description provided for @sleepMusicLicense.
  ///
  /// In pt, this message translates to:
  /// **'Músicas para dormir'**
  String get sleepMusicLicense;

  /// No description provided for @reportSubject.
  ///
  /// In pt, this message translates to:
  /// **'Rosário Vivo – erro'**
  String get reportSubject;

  /// No description provided for @languageTitle.
  ///
  /// In pt, this message translates to:
  /// **'Idioma'**
  String get languageTitle;

  /// No description provided for @languageAuto.
  ///
  /// In pt, this message translates to:
  /// **'Automático (idioma do celular)'**
  String get languageAuto;

  /// No description provided for @languagePt.
  ///
  /// In pt, this message translates to:
  /// **'Português (Brasil)'**
  String get languagePt;

  /// No description provided for @languagePtPT.
  ///
  /// In pt, this message translates to:
  /// **'Português (Portugal)'**
  String get languagePtPT;

  /// No description provided for @languageEs.
  ///
  /// In pt, this message translates to:
  /// **'Español'**
  String get languageEs;

  /// No description provided for @languageEn.
  ///
  /// In pt, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @languageFr.
  ///
  /// In pt, this message translates to:
  /// **'Français'**
  String get languageFr;

  /// No description provided for @languageIt.
  ///
  /// In pt, this message translates to:
  /// **'Italiano'**
  String get languageIt;

  /// No description provided for @languagePl.
  ///
  /// In pt, this message translates to:
  /// **'Polski'**
  String get languagePl;

  /// No description provided for @languageDe.
  ///
  /// In pt, this message translates to:
  /// **'Deutsch'**
  String get languageDe;

  /// No description provided for @languageId.
  ///
  /// In pt, this message translates to:
  /// **'Bahasa Indonesia'**
  String get languageId;

  /// No description provided for @languageVi.
  ///
  /// In pt, this message translates to:
  /// **'Tiếng Việt'**
  String get languageVi;

  /// No description provided for @languageKo.
  ///
  /// In pt, this message translates to:
  /// **'한국어'**
  String get languageKo;

  /// No description provided for @languageHu.
  ///
  /// In pt, this message translates to:
  /// **'Magyar'**
  String get languageHu;

  /// No description provided for @languageNl.
  ///
  /// In pt, this message translates to:
  /// **'Nederlands'**
  String get languageNl;

  /// No description provided for @languageHr.
  ///
  /// In pt, this message translates to:
  /// **'Hrvatski'**
  String get languageHr;

  /// No description provided for @languageSk.
  ///
  /// In pt, this message translates to:
  /// **'Slovenčina'**
  String get languageSk;

  /// No description provided for @languageLt.
  ///
  /// In pt, this message translates to:
  /// **'Lietuvių'**
  String get languageLt;

  /// No description provided for @calendarCountryTitle.
  ///
  /// In pt, this message translates to:
  /// **'País do calendário'**
  String get calendarCountryTitle;

  /// No description provided for @calendarAuto.
  ///
  /// In pt, this message translates to:
  /// **'Automático'**
  String get calendarAuto;

  /// No description provided for @calendarBrazil.
  ///
  /// In pt, this message translates to:
  /// **'Brasil'**
  String get calendarBrazil;

  /// No description provided for @calendarRoman.
  ///
  /// In pt, this message translates to:
  /// **'Calendário Romano Geral'**
  String get calendarRoman;

  /// No description provided for @calendarCountryName.
  ///
  /// In pt, this message translates to:
  /// **'{code, select, MX{México}CO{Colômbia}AR{Argentina}ES{Espanha}PE{Peru}VE{Venezuela}EC{Equador}CL{Chile}GT{Guatemala}BO{Bolívia}PY{Paraguai}DO{República Dominicana}HN{Honduras}CR{Costa Rica}SV{El Salvador}NI{Nicarágua}PA{Panamá}UY{Uruguai}PR{Porto Rico}GQ{Guiné Equatorial}US{Estados Unidos}PT{Portugal}AO{Angola}MZ{Moçambique}CV{Cabo Verde}GW{Guiné-Bissau}ST{São Tomé e Príncipe}TL{Timor-Leste}PH{Filipinas}NG{Nigéria}IN{Índia}UG{Uganda}TZ{Tanzânia}KE{Quênia}CA{Canadá}GB{Reino Unido}IE{Irlanda}AU{Austrália}NZ{Nova Zelândia}GH{Gana}ZM{Zâmbia}MW{Malawi}ZA{África do Sul}FR{França}BE{Bélgica}CH{Suíça}LU{Luxemburgo}HT{Haiti}CD{RD Congo}CM{Camarões}CI{Costa do Marfim}MG{Madagascar}BI{Burundi}RW{Ruanda}BF{Burkina Faso}SN{Senegal}TG{Togo}BJ{Benim}GA{Gabão}CG{Congo-Brazzaville} IT{Itália}SM{San Marino}VA{Vaticano}PL{Polônia}DE{Alemanha}AT{Áustria}LI{Liechtenstein}ID{Indonésia}VN{Vietnã}KR{Coreia do Sul}HU{Hungria}NL{Países Baixos}SR{Suriname}HR{Croácia}BA{Bósnia e Herzegovina}SK{Eslováquia}LT{Lituânia}other{{code}}}'**
  String calendarCountryName(String code);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hr',
    'hu',
    'id',
    'it',
    'ko',
    'lt',
    'nl',
    'pl',
    'pt',
    'sk',
    'vi',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ko':
      return AppLocalizationsKo();
    case 'lt':
      return AppLocalizationsLt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'sk':
      return AppLocalizationsSk();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
