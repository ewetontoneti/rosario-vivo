// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Dnes';

  @override
  String get tabRosary => 'Ruženec';

  @override
  String get tabPrayers => 'Modlitby';

  @override
  String get tabMe => 'Ja';

  @override
  String get tabOffering => 'Dar';

  @override
  String get displayTitle => 'Veľkosť písma';

  @override
  String get displaySample => 'Zdravas, Mária, milosti plná, Pán s tebou.';

  @override
  String get decreaseFont => 'Zmenšiť písmo';

  @override
  String get increaseFont => 'Zväčšiť písmo';

  @override
  String get themeTitle => 'Vzhľad';

  @override
  String get themeLight => 'Svetlý';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get themeSepia => 'Sépia';

  @override
  String get accentTitle => 'Farba zvýraznenia';

  @override
  String get accentManto => 'Predvolená';

  @override
  String get accentRosa => 'Ružová';

  @override
  String get accentVerde => 'Zelená';

  @override
  String get accentDourado => 'Zlatá';

  @override
  String get rosaryOptionsTitle => 'Nastavenia ruženca';

  @override
  String get optOferecimento => 'Obetovanie';

  @override
  String get optAbertura => 'Verím v Boha a úvodné modlitby';

  @override
  String get optOMeuJesus => 'Ó, môj Ježiši (po Sláva Otcu)';

  @override
  String get optAgradecimento => 'Poďakovanie';

  @override
  String get optSalveRainha => 'Zdravas, Kráľovná';

  @override
  String get optAppliesNext => 'Platí od nasledujúceho ruženca';

  @override
  String get rosaryToday => 'Dnešný ruženec';

  @override
  String get rosaryPray => 'Modliť sa ruženec';

  @override
  String get rosaryContinue => 'Pokračovať v ruženci';

  @override
  String get rosaryRestart => 'Začať odznova';

  @override
  String get rosaryOtherTitle => 'Začať iný ruženec?';

  @override
  String get rosaryOtherBody =>
      'Práve sa modlíš ruženec. Ak začneš iný, miesto, kde si teraz, sa stratí.';

  @override
  String get rosaryOtherConfirm => 'Začať iný';

  @override
  String get rosaryRestartTitle => 'Začať od začiatku?';

  @override
  String get rosaryRestartBody => 'Ruženec sa vráti na znamenie kríža.';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get rosaryOthers => 'Ďalšie ružence';

  @override
  String get rosaryFull => 'Celý ruženec';

  @override
  String get rosaryMercy => 'Korunka Božieho milosrdenstva';

  @override
  String get tapForNext => 'Ťukni pre ďalšiu modlitbu';

  @override
  String get back => 'Späť';

  @override
  String get backOnePrayer => 'O jednu modlitbu späť';

  @override
  String get close => 'Zavrieť';

  @override
  String get rosaryDone => 'Ruženec dokončený';

  @override
  String get rosaryDoneText => 'Nech sa za teba prihovára Panna Mária.';

  @override
  String get backHome => 'Späť na začiatok';

  @override
  String get prayAgain => 'Modliť sa znova';

  @override
  String get introLabel => 'Úvodné modlitby';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'radostné tajomstvo',
      'luminosos': 'tajomstvo svetla',
      'dolorosos': 'bolestné tajomstvo',
      'other': 'slávnostné tajomstvo',
    });
    return '$n. $_temp0';
  }

  @override
  String aveOrdinal(int n) {
    return '$n. Zdravas, Mária';
  }

  @override
  String mercyDecade(int n) {
    return '$n. desiatok';
  }

  @override
  String beadOrdinal(int n) {
    return '$n. zrnko';
  }

  @override
  String get churchMode => 'Režim v kostole';

  @override
  String get audioPlay => 'Modliť sa s hlasom';

  @override
  String get audioPause => 'Pozastaviť';

  @override
  String get voiceSection => 'Hlas';

  @override
  String get audioEnabled => 'Modliť sa s hlasom';

  @override
  String get voiceMale => 'Mužský hlas (Dušan)';

  @override
  String get voiceFemale => 'Ženský hlas (Jolana)';

  @override
  String get voicePreview => 'Vypočuť';

  @override
  String get speedTitle => 'Rýchlosť modlitby';

  @override
  String get speedHint => 'Vľavo pomalšie, vpravo rýchlejšie.';

  @override
  String get sleepMusicTitle => 'Hudba na spanie';

  @override
  String get sleepMusicHint => 'Hrá potichu pod hlasom, iba v režime spánku.';

  @override
  String get sleepTrack1 => 'Gymnopédie č. 1 — Satie';

  @override
  String get sleepTrack2 => 'Prelúdium C dur — Bach';

  @override
  String get sleepTrack3 => 'Nokturno e mol (posmrtné) — Chopin';

  @override
  String get voicesGenerated => 'Hlasy sú vytvorené počítačom.';

  @override
  String get widgetToday => 'Dnes';

  @override
  String get creditsVoices =>
      'Hlasy ruženca: Dušan a Jolana, vytvorené pomocou ElevenLabs.';

  @override
  String get modeMenu => 'Režimy ruženca';

  @override
  String get modeNormal => 'Bežný režim';

  @override
  String get modeCar => 'Režim v aute';

  @override
  String get modeSleep => 'Režim spánku';

  @override
  String get rankSolemnity => 'Slávnosť';

  @override
  String get rankFeast => 'Sviatok';

  @override
  String get rankMemorial => 'Spomienka';

  @override
  String get rankOptional => 'Ľubovoľná spomienka';

  @override
  String get seasonAdvent => 'Advent';

  @override
  String get seasonChristmas => 'Vianočné obdobie';

  @override
  String get seasonOrdinary => 'Cezročné obdobie';

  @override
  String get seasonLent => 'Pôstne obdobie';

  @override
  String get seasonTriduum => 'Veľkonočné trojdnie';

  @override
  String get seasonEaster => 'Veľkonočné obdobie';

  @override
  String seasonWeek(int n) {
    return '$n. týždeň';
  }

  @override
  String sundayCycle(String c) {
    return 'Cyklus $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Rok $_temp0';
  }

  @override
  String get readingFirst => '1. čítanie';

  @override
  String get readingPsalm => 'Žalm';

  @override
  String get readingSecond => '2. čítanie';

  @override
  String get readingGospel => 'Evanjelium';

  @override
  String readingShort(String ref) {
    return 'kratšia forma: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Ľubovoľné spomienky: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'zelená',
      'red': 'červená',
      'purple': 'fialová',
      'rose': 'ružová',
      'other': 'biela',
    });
    return 'Liturgická farba: $_temp0';
  }

  @override
  String get readOnCnbb => 'Čítania dňa na webe KBS';

  @override
  String get linkFailed => 'Webovú stránku sa nepodarilo otvoriť.';

  @override
  String get nextDays => 'Nasledujúce dni';

  @override
  String get liturgyToday => 'Dnešná liturgia';

  @override
  String get creditsCalendar =>
      'Kalendár vypočítaný pomocou romcal (licencia MIT).';

  @override
  String get creditsReadings =>
      'Odkazy na čítania overené podľa malbq/lectionary a LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Hľadať modlitbu';

  @override
  String get noPrayerFound => 'Nenašla sa žiadna modlitba.';

  @override
  String get favorites => 'Obľúbené';

  @override
  String get prayerNotFound => 'Modlitba sa nenašla.';

  @override
  String addFavorite(String title) {
    return 'Označiť $title ako obľúbenú';
  }

  @override
  String removeFavorite(String title) {
    return 'Odstrániť $title z obľúbených';
  }

  @override
  String get novenas => 'Novény';

  @override
  String get novenaStart => 'Začať novénu';

  @override
  String novenaDayOf(int n) {
    return '$n. deň z 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return '$n. deň pomodlený';
  }

  @override
  String get novenaPrayedToday => 'Dnes pomodlené';

  @override
  String get novenaDone => 'Novéna je dokončená. Chvála Bohu!';

  @override
  String novenaStartsOn(String date) {
    return 'Začína $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'Prebieha · $n. deň z 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'Prebieha · dnes je $n. deň z 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · $n. deň z 9';
  }

  @override
  String get novenaPray => 'Modliť sa';

  @override
  String get novenaSwitchTitle => 'Zmeniť novénu?';

  @override
  String novenaSwitchBody(String title) {
    return 'Práve sa modlíš: $title. Ak ju zmeníš, zostane na dni, na ktorom si.';
  }

  @override
  String get novenaSwitch => 'Zmeniť';

  @override
  String get novenaOpening => 'Na začiatok';

  @override
  String get novenaClosingPrayer => 'Záverečná modlitba';

  @override
  String get novenaStop => 'Zastaviť túto novénu';

  @override
  String get novenaStopTitle => 'Zastaviť novénu?';

  @override
  String get novenaStopBody => 'Postup už pomodlených dní sa vymaže.';

  @override
  String get novenaStopConfirm => 'Zastaviť';

  @override
  String get novenaNotFound => 'Novéna sa nenašla.';

  @override
  String get saintOfDay => 'Svätý dňa';

  @override
  String get readMore => 'Čítať viac';

  @override
  String get readLess => 'Čítať menej';

  @override
  String get reminders => 'Pripomienky';

  @override
  String get reminderRosary => 'Pripomínať ruženec každý deň';

  @override
  String reminderTime(String time) {
    return 'Čas: $time';
  }

  @override
  String get reminderAngelus => 'Anjel Pána napoludnie';

  @override
  String get reminderAngelusHint =>
      'Vo veľkonočnom období Raduj sa, nebies Kráľovná.';

  @override
  String get reminderNovena => 'Pripomínať prebiehajúcu novénu';

  @override
  String get reminderNovenaHint => 'Každý deň, kým novénu nedokončíš.';

  @override
  String get reminderNovenaStart => 'Upozorniť, keď sa začne novéna';

  @override
  String get reminderNovenaStartHint => 'O 9:00 v prvý deň každej novény.';

  @override
  String get remindersOffInPhone =>
      'Upozornenia Rosario Vivo sú v telefóne vypnuté, preto pripomienky nebudú chodiť.';

  @override
  String get remindersAllow => 'Povoliť upozornenia';

  @override
  String get remindersDenied =>
      'Ak chceš dostávať pripomienky, povoľ upozornenia Rosario Vivo v nastaveniach telefónu.';

  @override
  String get reminderRosaryTitle => 'Čas na ruženec';

  @override
  String get reminderRosaryBody => 'Pomodlíme sa dnešný ruženec?';

  @override
  String get reminderAngelusTitle => 'Anjel Pána';

  @override
  String get reminderReginaTitle => 'Raduj sa, nebies Kráľovná';

  @override
  String get reminderAngelusBody => 'Poludnie: chvíľa s Pannou Máriou.';

  @override
  String get reminderNovenaBody => 'Čas pomodliť sa deň tvojej novény.';

  @override
  String get reminderNovenaStartTitle => 'Dnes sa začína novéna';

  @override
  String get notNow => 'Teraz nie';

  @override
  String get tipTitle => 'Dať dar';

  @override
  String get tipIntro =>
      'Rosario Vivo je zadarmo, bez reklamy a bez registrácie, pre všetkých. Ak ti pomáha modliť sa, môžeš prispieť darom, koľkokrát chceš.';

  @override
  String get storeUnavailable =>
      'Teraz sa nepodarilo spojiť s obchodom. Skontroluj internet a skús znova.';

  @override
  String get offeringPending => 'Platba sa overuje. Ďakujeme!';

  @override
  String get offeringInviteTitle => 'Pomohol ti dnes Rosario Vivo?';

  @override
  String get offeringInviteBody =>
      'Je zadarmo a bez reklamy. Dar pomáha, aby to tak zostalo.';

  @override
  String get offeringInviteOpen => 'Dať dar';

  @override
  String get offeringLink => '💛 Dať dar';

  @override
  String get offeringInviteChristmas =>
      'Požehnané Vianoce! Sprevádzal ťa Rosario Vivo tento rok?';

  @override
  String get offeringInviteEaster =>
      'Požehnané Veľkonočné sviatky! Pomohol ti Rosario Vivo počas Veľkého týždňa?';

  @override
  String get offeringInviteAparecida =>
      'Dnes je sviatok Sedembolestnej Panny Márie, patrónky Slovenska. Oroduj za nás! Chceš podporiť Rosario Vivo?';

  @override
  String get offeringInviteNewYear =>
      'Šťastný nový rok s Máriou! Chceš podporiť Rosario Vivo?';

  @override
  String get offeringInviteNovena =>
      'Novéna je dokončená! Pomohol ti Rosario Vivo počas týchto deviatich dní?';

  @override
  String get offeringInviteRosaryDay =>
      'Dnes je sviatok Panny Márie Ružencovej! Chceš podporiť Rosario Vivo?';

  @override
  String get offeringInviteRosaryMonth =>
      'Október, mesiac ruženca! Pomáha ti Rosario Vivo modliť sa?';

  @override
  String get offeringInviteFatima =>
      'Panna Mária Fatimská prosila o ruženec každý deň. Chceš podporiť Rosario Vivo?';

  @override
  String get offeringInviteMothersDay =>
      'Šťastný Deň matiek s Božou Matkou! Chceš podporiť Rosario Vivo?';

  @override
  String get offeringInviteMaryMonth =>
      'Máj, mesiac Márie! Pomáha ti Rosario Vivo modliť sa?';

  @override
  String get offeringInviteImmaculate =>
      'Nepoškvrnené počatie, oroduj za nás! Chceš podporiť Rosario Vivo?';

  @override
  String get offeringInvitePentecost =>
      'Príď, Duchu Svätý! Chceš podporiť Rosario Vivo?';

  @override
  String get offeringInviteAnniversary =>
      'Už rok sa spolu modlíme! Chceš podporiť Rosario Vivo?';

  @override
  String get offeringInviteFullRosary =>
      'Celý ruženec! Aké požehnanie. Pomohol ti dnes Rosario Vivo?';

  @override
  String get milestoneDays7 => 'Aké požehnanie: 7 dní modlitby ruženca! 🙏';

  @override
  String get milestoneDays30 => 'Aké požehnanie: 30 dní modlitby ruženca! 🙏';

  @override
  String get milestoneRosaries100 =>
      'Aké požehnanie: 100 pomodlených ružencov! 🙏';

  @override
  String get shareApp => 'Zdieľať Rosario Vivo';

  @override
  String shareText(String url) {
    return 'Modlím sa ruženec s aplikáciou Rosario Vivo: ruženec s hlasom, liturgia dňa a novény, zadarmo a bez reklamy. Stiahni si ju: $url';
  }

  @override
  String get rateApp => 'Ohodnotiť aplikáciu';

  @override
  String get tipThanks => 'Pán Boh zaplať za dar!';

  @override
  String get reportError => 'Nahlásiť chybu';

  @override
  String get monthCalendarOpen => 'Zobraziť celý mesiac';

  @override
  String get monthPrevious => 'Predchádzajúci mesiac';

  @override
  String get monthNext => 'Nasledujúci mesiac';

  @override
  String get lifePlanTitle => 'Plán života';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tento mesiac: $n dní s ružencom',
      many: 'Tento mesiac: $n dňa s ružencom',
      few: 'Tento mesiac: $n dni s ružencom',
      one: 'Tento mesiac: 1 deň s ružencom',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dní novény',
      many: '$n dňa novény',
      few: '$n dni novény',
      one: '1 deň novény',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Keď sa pomodlíš, dni sa zobrazia tu.';

  @override
  String get lifePlanMarkRosary => 'ruženec';

  @override
  String get lifePlanMarkNovena => 'novéna';

  @override
  String get tryAgain => 'Skúsiť znova';

  @override
  String get contentError =>
      'Tento obsah sa nepodarilo otvoriť. Skús znova; ak problém pretrváva, zavri a znova otvor aplikáciu.';

  @override
  String get termsOfUse => 'Podmienky používania';

  @override
  String get privacyPolicy => 'Zásady ochrany osobných údajov';

  @override
  String get reportErrorFallback => 'Napíš na contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Verejná doména';

  @override
  String get sacredArtZoom => 'Zväčšiť obraz';

  @override
  String get audioChannelName => 'Ruženec ako zvuk';

  @override
  String get remindersChannelName => 'Pripomienky modlitby';

  @override
  String get sleepMusicLicense => 'Hudba na spanie';

  @override
  String get reportSubject => 'Rosario Vivo – chyba';

  @override
  String get languageTitle => 'Jazyk';

  @override
  String get languageAuto => 'Automaticky (jazyk telefónu)';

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
  String get calendarCountryTitle => 'Krajina kalendára';

  @override
  String get calendarAuto => 'Automaticky';

  @override
  String get calendarBrazil => 'Brazília';

  @override
  String get calendarRoman => 'Všeobecný rímsky kalendár';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Mexiko',
      'CO': 'Kolumbia',
      'AR': 'Argentína',
      'ES': 'Španielsko',
      'PE': 'Peru',
      'VE': 'Venezuela',
      'EC': 'Ekvádor',
      'CL': 'Čile',
      'GT': 'Guatemala',
      'BO': 'Bolívia',
      'PY': 'Paraguaj',
      'DO': 'Dominikánska republika',
      'HN': 'Honduras',
      'CR': 'Kostarika',
      'SV': 'Salvádor',
      'NI': 'Nikaragua',
      'PA': 'Panama',
      'UY': 'Uruguaj',
      'PR': 'Portoriko',
      'GQ': 'Rovníková Guinea',
      'US': 'Spojené štáty',
      'PT': 'Portugalsko',
      'AO': 'Angola',
      'MZ': 'Mozambik',
      'CV': 'Kapverdy',
      'GW': 'Guinea-Bissau',
      'ST': 'Svätý Tomáš a Princov ostrov',
      'TL': 'Východný Timor',
      'PH': 'Filipíny',
      'NG': 'Nigéria',
      'IN': 'India',
      'UG': 'Uganda',
      'TZ': 'Tanzánia',
      'KE': 'Keňa',
      'CA': 'Kanada',
      'GB': 'Spojené kráľovstvo',
      'IE': 'Írsko',
      'AU': 'Austrália',
      'NZ': 'Nový Zéland',
      'GH': 'Ghana',
      'ZM': 'Zambia',
      'MW': 'Malawi',
      'ZA': 'Južná Afrika',
      'FR': 'Francúzsko',
      'BE': 'Belgicko',
      'CH': 'Švajčiarsko',
      'LU': 'Luxembursko',
      'HT': 'Haiti',
      'CD': 'DR Kongo',
      'CM': 'Kamerun',
      'CI': 'Pobrežie Slonoviny',
      'MG': 'Madagaskar',
      'BI': 'Burundi',
      'RW': 'Rwanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benin',
      'GA': 'Gabon',
      'CG': 'Kongo-Brazzaville',
      'IT': 'Taliansko',
      'SM': 'San Maríno',
      'VA': 'Vatikán',
      'PL': 'Poľsko',
      'DE': 'Nemecko',
      'AT': 'Rakúsko',
      'LI': 'Lichtenštajnsko',
      'ID': 'Indonézia',
      'VN': 'Vietnam',
      'KR': 'Južná Kórea',
      'HU': 'Maďarsko',
      'NL': 'Holandsko',
      'SR': 'Surinam',
      'HR': 'Chorvátsko',
      'BA': 'Bosna a Hercegovina',
      'SK': 'Slovensko',
      'LT': 'Litva',
      'other': '$code',
    });
    return '$_temp0';
  }
}
