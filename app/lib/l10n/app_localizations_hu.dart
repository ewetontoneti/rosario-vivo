// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Ma';

  @override
  String get tabRosary => 'Rózsafüzér';

  @override
  String get tabPrayers => 'Imák';

  @override
  String get tabMe => 'Én';

  @override
  String get tabOffering => 'Adomány';

  @override
  String get displayTitle => 'Betűméret';

  @override
  String get displaySample =>
      'Üdvözlégy, Mária, kegyelemmel teljes, az Úr van teveled.';

  @override
  String get decreaseFont => 'Betű kisebbítése';

  @override
  String get increaseFont => 'Betű nagyobbítása';

  @override
  String get themeTitle => 'Téma';

  @override
  String get themeLight => 'Világos';

  @override
  String get themeDark => 'Sötét';

  @override
  String get themeSepia => 'Szépia';

  @override
  String get accentTitle => 'Kiemelő szín';

  @override
  String get accentManto => 'Alapértelmezett';

  @override
  String get accentRosa => 'Rózsaszín';

  @override
  String get accentVerde => 'Zöld';

  @override
  String get accentDourado => 'Arany';

  @override
  String get rosaryOptionsTitle => 'A rózsafüzér beállításai';

  @override
  String get optOferecimento => 'Felajánlás';

  @override
  String get optAbertura => 'Hiszekegy és nyitó imák';

  @override
  String get optOMeuJesus => 'Ó Jézusom (a Dicsőség után)';

  @override
  String get optAgradecimento => 'Hálaadás';

  @override
  String get optSalveRainha => 'Salve Regina';

  @override
  String get optAppliesNext => 'A következő rózsafüzértől érvényes';

  @override
  String get rosaryToday => 'A mai rózsafüzér';

  @override
  String get rosaryPray => 'Rózsafüzér imádkozása';

  @override
  String get rosaryContinue => 'A rózsafüzér folytatása';

  @override
  String get rosaryRestart => 'Újrakezdés';

  @override
  String get rosaryOtherTitle => 'Másik rózsafüzért kezdesz?';

  @override
  String get rosaryOtherBody =>
      'Egy rózsafüzér közepén tartasz. Ha újat kezdesz, elvész az a hely, ahol abbahagytad.';

  @override
  String get rosaryOtherConfirm => 'Újat kezdek';

  @override
  String get rosaryRestartTitle => 'Elölről kezded?';

  @override
  String get rosaryRestartBody => 'A rózsafüzér visszatér a keresztvetéshez.';

  @override
  String get cancel => 'Mégse';

  @override
  String get rosaryOthers => 'Más rózsafüzérek';

  @override
  String get rosaryFull => 'Teljes rózsafüzér';

  @override
  String get rosaryMercy => 'Isteni Irgalmasság rózsafüzére';

  @override
  String get tapForNext => 'Érintsd meg a következő imához';

  @override
  String get back => 'Vissza';

  @override
  String get backOnePrayer => 'Vissza egy imát';

  @override
  String get close => 'Bezár';

  @override
  String get rosaryDone => 'A rózsafüzér véget ért';

  @override
  String get rosaryDoneText => 'Szűz Mária járjon közbe érted.';

  @override
  String get backHome => 'Vissza a kezdőlapra';

  @override
  String get prayAgain => 'Újra imádkozom';

  @override
  String get introLabel => 'Nyitó imák';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': '$n. örvendetes titok',
      'luminosos': 'A világosság $n. titka',
      'dolorosos': '$n. fájdalmas titok',
      'other': '$n. dicsőséges titok',
    });
    return '$_temp0';
  }

  @override
  String aveOrdinal(int n) {
    return '$n. Üdvözlégy';
  }

  @override
  String mercyDecade(int n) {
    return '$n. tized';
  }

  @override
  String beadOrdinal(int n) {
    return '$n. szem';
  }

  @override
  String get churchMode => 'Templom mód';

  @override
  String get audioPlay => 'Imádkozás hanggal';

  @override
  String get audioPause => 'Szünet';

  @override
  String get voiceSection => 'Hang';

  @override
  String get audioEnabled => 'Imádkozás hanggal';

  @override
  String get voiceMale => 'Férfihang (Jon)';

  @override
  String get voiceFemale => 'Női hang (Victoria)';

  @override
  String get voicePreview => 'Meghallgatom';

  @override
  String get speedTitle => 'Az imádkozás sebessége';

  @override
  String get speedHint => 'Balra lassabb, jobbra gyorsabb.';

  @override
  String get sleepMusicTitle => 'Altatózene';

  @override
  String get sleepMusicHint => 'Halkan szól a hang alatt, csak alvó módban.';

  @override
  String get sleepTrack1 => 'Gymnopédie 1. sz. — Satie';

  @override
  String get sleepTrack2 => 'C-dúr prelúdium — Bach';

  @override
  String get sleepTrack3 => 'e-moll nocturne (posztumusz) — Chopin';

  @override
  String get voicesGenerated => 'A hangokat számítógép állítja elő.';

  @override
  String get widgetToday => 'Ma';

  @override
  String get creditsVoices =>
      'A rózsafüzér hangjai: Jon és Victoria (angol nyelven), ElevenLabs segítségével előállítva.';

  @override
  String get modeMenu => 'A rózsafüzér módjai';

  @override
  String get modeNormal => 'Normál mód';

  @override
  String get modeCar => 'Autós mód';

  @override
  String get modeSleep => 'Alvó mód';

  @override
  String get rankSolemnity => 'Főünnep';

  @override
  String get rankFeast => 'Ünnep';

  @override
  String get rankMemorial => 'Emléknap';

  @override
  String get rankOptional => 'Szabadon választható emléknap';

  @override
  String get seasonAdvent => 'Advent';

  @override
  String get seasonChristmas => 'Karácsonyi idő';

  @override
  String get seasonOrdinary => 'Évközi idő';

  @override
  String get seasonLent => 'Nagyböjt';

  @override
  String get seasonTriduum => 'Szent Három Nap';

  @override
  String get seasonEaster => 'Húsvéti idő';

  @override
  String seasonWeek(int n) {
    return '$n. hét';
  }

  @override
  String sundayCycle(String c) {
    return '$c év';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return '$_temp0. év';
  }

  @override
  String get readingFirst => '1. olvasmány';

  @override
  String get readingPsalm => 'Zsoltár';

  @override
  String get readingSecond => '2. olvasmány';

  @override
  String get readingGospel => 'Evangélium';

  @override
  String readingShort(String ref) {
    return 'rövidebb forma: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Szabadon választható emléknap: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'zöld',
      'red': 'piros',
      'purple': 'lila',
      'rose': 'rózsaszín',
      'other': 'fehér',
    });
    return 'Liturgikus szín: $_temp0';
  }

  @override
  String get readOnCnbb => 'A mai olvasmányok online';

  @override
  String get linkFailed => 'Nem sikerült megnyitni az oldalt.';

  @override
  String get nextDays => 'Következő napok';

  @override
  String get liturgyToday => 'A mai liturgia';

  @override
  String get creditsCalendar =>
      'A naptár a romcal (MIT licenc) alapján készült.';

  @override
  String get creditsReadings =>
      'Az olvasmányok hivatkozásait a malbq/lectionary és a LiturgicalCalendarAPI alapján ellenőriztük.';

  @override
  String get searchPrayers => 'Ima keresése';

  @override
  String get noPrayerFound => 'Nem található ima.';

  @override
  String get favorites => 'Kedvencek';

  @override
  String get prayerNotFound => 'Az ima nem található.';

  @override
  String addFavorite(String title) {
    return '$title megjelölése kedvencként';
  }

  @override
  String removeFavorite(String title) {
    return '$title törlése a kedvencek közül';
  }

  @override
  String get novenas => 'Novénák';

  @override
  String get novenaStart => 'A novéna kezdése';

  @override
  String novenaDayOf(int n) {
    return '$n. nap a 9-ből';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'A(z) $n. napot elimádkoztam';
  }

  @override
  String get novenaPrayedToday => 'Ma elimádkoztam';

  @override
  String get novenaDone => 'A novéna véget ért. Legyen áldott az Isten!';

  @override
  String novenaStartsOn(String date) {
    return 'Kezdődik: $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'Folyamatban · $n. nap a 9-ből';
  }

  @override
  String novenaRunningNow(int n) {
    return 'Folyamatban · ma a(z) $n. nap a 9-ből';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · $n. nap a 9-ből';
  }

  @override
  String get novenaPray => 'Imádkozom';

  @override
  String get novenaSwitchTitle => 'Másik novénát kezdesz?';

  @override
  String novenaSwitchBody(String title) {
    return 'Most ezt a novénát imádkozod: $title. Ha váltasz, ez megáll azon a napon, ahol tart.';
  }

  @override
  String get novenaSwitch => 'Váltok';

  @override
  String get novenaOpening => 'Kezdésül';

  @override
  String get novenaClosingPrayer => 'Záró ima';

  @override
  String get novenaStop => 'A novéna abbahagyása';

  @override
  String get novenaStopTitle => 'Abbahagyod a novénát?';

  @override
  String get novenaStopBody => 'Az eddig elimádkozott napok haladása törlődik.';

  @override
  String get novenaStopConfirm => 'Abbahagyom';

  @override
  String get novenaNotFound => 'A novéna nem található.';

  @override
  String get saintOfDay => 'A nap szentje';

  @override
  String get readMore => 'Tovább olvasom';

  @override
  String get readLess => 'Kevesebb';

  @override
  String get reminders => 'Emlékeztetők';

  @override
  String get reminderRosary => 'Emlékeztető a rózsafüzérre minden nap';

  @override
  String reminderTime(String time) {
    return 'Időpont: $time';
  }

  @override
  String get reminderAngelus => 'Úrangyala délben';

  @override
  String get reminderAngelusHint =>
      'Húsvéti időben a Mennynek Királyné asszonya.';

  @override
  String get reminderNovena => 'Emlékeztető a folyamatban lévő novénára';

  @override
  String get reminderNovenaHint => 'Minden nap, a novéna végéig.';

  @override
  String get reminderNovenaStart => 'Értesítés novéna kezdetekor';

  @override
  String get reminderNovenaStartHint =>
      'Minden novéna első napján reggel 9-kor.';

  @override
  String get remindersOffInPhone =>
      'A Rosario Vivo értesítései ki vannak kapcsolva a telefonon, ezért az emlékeztetők nem érkeznek meg.';

  @override
  String get remindersAllow => 'Értesítések engedélyezése';

  @override
  String get remindersDenied =>
      'Az emlékeztetők fogadásához engedélyezd a Rosario Vivo értesítéseit a telefon beállításaiban.';

  @override
  String get reminderRosaryTitle => 'A rózsafüzér ideje';

  @override
  String get reminderRosaryBody => 'Imádkozzuk el a mai rózsafüzért?';

  @override
  String get reminderAngelusTitle => 'Úrangyala';

  @override
  String get reminderReginaTitle => 'Mennynek Királyné asszonya';

  @override
  String get reminderAngelusBody => 'Dél van: egy pillanat Szűz Máriával.';

  @override
  String get reminderNovenaBody => 'Ideje elimádkozni a novéna mai napját.';

  @override
  String get reminderNovenaStartTitle => 'Ma kezdődik egy novéna';

  @override
  String get notNow => 'Most nem';

  @override
  String get tipTitle => 'Adomány';

  @override
  String get tipIntro =>
      'A Rosario Vivo ingyenes, reklámmentes és regisztráció nélkül mindenki számára elérhető. Ha segít az imádkozásban, adománnyal támogathatod, ahányszor csak szeretnéd.';

  @override
  String get storeUnavailable =>
      'Jelenleg nem sikerült elérni az áruházat. Ellenőrizd az internetkapcsolatot, és próbáld újra.';

  @override
  String get offeringPending => 'A fizetés feldolgozás alatt van. Köszönjük!';

  @override
  String get offeringInviteTitle => 'Segített ma a Rosario Vivo?';

  @override
  String get offeringInviteBody =>
      'Ingyenes és reklámmentes. Egy adomány segít, hogy így maradjon.';

  @override
  String get offeringInviteOpen => 'Adományozok';

  @override
  String get offeringLink => '💛 Adományozok';

  @override
  String get offeringInviteChristmas =>
      'Áldott, szent karácsonyt! Elkísért idén a Rosario Vivo?';

  @override
  String get offeringInviteEaster =>
      'Boldog húsvétot! Segített a Rosario Vivo a nagyhéten?';

  @override
  String get offeringInviteAparecida =>
      'Ma Magyarok Nagyasszonya ünnepe van. Boldogasszony, könyörögj érettünk! Szeretnél segíteni a Rosario Vivónak?';

  @override
  String get offeringInviteNewYear =>
      'Boldog új évet Máriával! Szeretnél segíteni a Rosario Vivónak?';

  @override
  String get offeringInviteNovena =>
      'A novéna véget ért! Segített a Rosario Vivo ebben a kilenc napban?';

  @override
  String get offeringInviteRosaryDay =>
      'Ma a Rózsafüzér Királynéjának ünnepe van! Szeretnél segíteni a Rosario Vivónak?';

  @override
  String get offeringInviteRosaryMonth =>
      'Október, a rózsafüzér hónapja! Segít a Rosario Vivo az imádkozásban?';

  @override
  String get offeringInviteFatima =>
      'Fatimai Szűzanya azt kérte, hogy minden nap imádkozzuk a rózsafüzért. Szeretnél segíteni a Rosario Vivónak?';

  @override
  String get offeringInviteMothersDay =>
      'Boldog anyák napját, Isten Anyjával! Szeretnél segíteni a Rosario Vivónak?';

  @override
  String get offeringInviteMaryMonth =>
      'Május, Mária hónapja! Segít a Rosario Vivo az imádkozásban?';

  @override
  String get offeringInviteImmaculate =>
      'Szeplőtelen Fogantatás, könyörögj érettünk! Szeretnél segíteni a Rosario Vivónak?';

  @override
  String get offeringInvitePentecost =>
      'Jöjj, Szentlélek Úristen! Szeretnél segíteni a Rosario Vivónak?';

  @override
  String get offeringInviteAnniversary =>
      'Már egy éve együtt imádkozunk! Szeretnél segíteni a Rosario Vivónak?';

  @override
  String get offeringInviteFullRosary =>
      'Teljes rózsafüzér! Milyen áldás. Segített ma a Rosario Vivo?';

  @override
  String get milestoneDays7 => 'Áldás: 7 napja imádkozod a rózsafüzért! 🙏';

  @override
  String get milestoneDays30 => 'Áldás: 30 napja imádkozod a rózsafüzért! 🙏';

  @override
  String get milestoneRosaries100 => 'Áldás: 100 rózsafüzért imádkoztál el! 🙏';

  @override
  String get shareApp => 'A Rosario Vivo megosztása';

  @override
  String shareText(String url) {
    return 'A Rosario Vivóval imádkozom a rózsafüzért: hangos rózsafüzér, a nap liturgiája és novénák, ingyen és reklám nélkül. Töltsd le: $url';
  }

  @override
  String get rateApp => 'Az app értékelése';

  @override
  String get tipThanks => 'Isten fizesse meg az adományt!';

  @override
  String get reportError => 'Hiba bejelentése';

  @override
  String get monthCalendarOpen => 'A teljes hónap megtekintése';

  @override
  String get monthPrevious => 'Előző hónap';

  @override
  String get monthNext => 'Következő hónap';

  @override
  String get lifePlanTitle => 'Életterv';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ebben a hónapban: $n nap rózsafüzérrel',
      one: 'Ebben a hónapban: 1 nap rózsafüzérrel',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nap novéna',
      one: '1 nap novéna',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Ha imádkozol, a napok itt jelennek meg.';

  @override
  String get lifePlanMarkRosary => 'rózsafüzér';

  @override
  String get lifePlanMarkNovena => 'novéna';

  @override
  String get tryAgain => 'Újra';

  @override
  String get contentError =>
      'A tartalmat nem sikerült megnyitni. Próbáld újra; ha továbbra sem megy, zárd be és nyisd meg újra az appot.';

  @override
  String get termsOfUse => 'Felhasználási feltételek';

  @override
  String get privacyPolicy => 'Adatvédelmi irányelvek';

  @override
  String get reportErrorFallback => 'Írj a contato@tonetisistemas.com.br címre';

  @override
  String get publicDomain => 'Közkincs';

  @override
  String get sacredArtZoom => 'A festmény nagyítása';

  @override
  String get audioChannelName => 'Hangos rózsafüzér';

  @override
  String get remindersChannelName => 'Imaemlékeztetők';

  @override
  String get sleepMusicLicense => 'Altatózenék';

  @override
  String get reportSubject => 'Rosario Vivo – hiba';

  @override
  String get languageTitle => 'Nyelv';

  @override
  String get languageAuto => 'Automatikus (a telefon nyelve)';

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
  String get calendarCountryTitle => 'A naptár országa';

  @override
  String get calendarAuto => 'Automatikus';

  @override
  String get calendarBrazil => 'Brazília';

  @override
  String get calendarRoman => 'Általános római naptár';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Mexikó',
      'CO': 'Kolumbia',
      'AR': 'Argentína',
      'ES': 'Spanyolország',
      'PE': 'Peru',
      'VE': 'Venezuela',
      'EC': 'Ecuador',
      'CL': 'Chile',
      'GT': 'Guatemala',
      'BO': 'Bolívia',
      'PY': 'Paraguay',
      'DO': 'Dominikai Köztársaság',
      'HN': 'Honduras',
      'CR': 'Costa Rica',
      'SV': 'Salvador',
      'NI': 'Nicaragua',
      'PA': 'Panama',
      'UY': 'Uruguay',
      'PR': 'Puerto Rico',
      'GQ': 'Egyenlítői-Guinea',
      'US': 'Egyesült Államok',
      'PT': 'Portugália',
      'AO': 'Angola',
      'MZ': 'Mozambik',
      'CV': 'Zöld-foki Köztársaság',
      'GW': 'Bissau-Guinea',
      'ST': 'São Tomé és Príncipe',
      'TL': 'Kelet-Timor',
      'PH': 'Fülöp-szigetek',
      'NG': 'Nigéria',
      'IN': 'India',
      'UG': 'Uganda',
      'TZ': 'Tanzánia',
      'KE': 'Kenya',
      'CA': 'Kanada',
      'GB': 'Egyesült Királyság',
      'IE': 'Írország',
      'AU': 'Ausztrália',
      'NZ': 'Új-Zéland',
      'GH': 'Ghána',
      'ZM': 'Zambia',
      'MW': 'Malawi',
      'ZA': 'Dél-afrikai Köztársaság',
      'FR': 'Franciaország',
      'BE': 'Belgium',
      'CH': 'Svájc',
      'LU': 'Luxemburg',
      'HT': 'Haiti',
      'CD': 'Kongói Demokratikus Köztársaság',
      'CM': 'Kamerun',
      'CI': 'Elefántcsontpart',
      'MG': 'Madagaszkár',
      'BI': 'Burundi',
      'RW': 'Ruanda',
      'BF': 'Burkina Faso',
      'SN': 'Szenegál',
      'TG': 'Togo',
      'BJ': 'Benin',
      'GA': 'Gabon',
      'CG': 'Kongói Köztársaság',
      'IT': 'Olaszország',
      'SM': 'San Marino',
      'VA': 'Vatikán',
      'PL': 'Lengyelország',
      'DE': 'Németország',
      'AT': 'Ausztria',
      'LI': 'Liechtenstein',
      'ID': 'Indonézia',
      'VN': 'Vietnám',
      'KR': 'Dél-Korea',
      'HU': 'Magyarország',
      'NL': 'Hollandia',
      'SR': 'Suriname',
      'HR': 'Horvátország',
      'BA': 'Bosznia-Hercegovina',
      'SK': 'Szlovákia',
      'LT': 'Litvánia',
      'other': '$code',
    });
    return '$_temp0';
  }
}
