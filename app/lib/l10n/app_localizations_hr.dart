// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Danas';

  @override
  String get tabRosary => 'Krunica';

  @override
  String get tabPrayers => 'Molitve';

  @override
  String get tabMe => 'Ja';

  @override
  String get tabOffering => 'Dar';

  @override
  String get displayTitle => 'Veličina slova';

  @override
  String get displaySample => 'Zdravo, Marijo, milosti puna, Gospodin s tobom.';

  @override
  String get decreaseFont => 'Smanji slova';

  @override
  String get increaseFont => 'Povećaj slova';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Svijetla';

  @override
  String get themeDark => 'Tamna';

  @override
  String get themeSepia => 'Sepija';

  @override
  String get accentTitle => 'Boja isticanja';

  @override
  String get accentManto => 'Zadano';

  @override
  String get accentRosa => 'Ružičasta';

  @override
  String get accentVerde => 'Zelena';

  @override
  String get accentDourado => 'Zlatna';

  @override
  String get rosaryOptionsTitle => 'Postavke krunice';

  @override
  String get optOferecimento => 'Prinos';

  @override
  String get optAbertura => 'Vjerovanje i uvodne molitve';

  @override
  String get optOMeuJesus => 'O moj Isuse (nakon Slava Ocu)';

  @override
  String get optAgradecimento => 'Zahvala';

  @override
  String get optSalveRainha => 'Zdravo, Kraljice';

  @override
  String get optAppliesNext => 'Vrijedi od sljedeće krunice';

  @override
  String get rosaryToday => 'Današnja krunica';

  @override
  String get rosaryPray => 'Moli krunicu';

  @override
  String get rosaryContinue => 'Nastavi krunicu';

  @override
  String get rosaryRestart => 'Počni ispočetka';

  @override
  String get rosaryOtherTitle => 'Započeti drugu krunicu?';

  @override
  String get rosaryOtherBody =>
      'Usred si krunice. Ako počneš drugu, trenutačno mjesto bit će izgubljeno.';

  @override
  String get rosaryOtherConfirm => 'Počni drugu';

  @override
  String get rosaryRestartTitle => 'Početi ispočetka?';

  @override
  String get rosaryRestartBody => 'Krunica se vraća na znak križa.';

  @override
  String get cancel => 'Odustani';

  @override
  String get rosaryOthers => 'Druge krunice';

  @override
  String get rosaryFull => 'Cijela krunica';

  @override
  String get rosaryMercy => 'Krunica Božjeg milosrđa';

  @override
  String get tapForNext => 'Dodirni za sljedeću molitvu';

  @override
  String get back => 'Natrag';

  @override
  String get backOnePrayer => 'Natrag jednu molitvu';

  @override
  String get close => 'Zatvori';

  @override
  String get rosaryDone => 'Krunica završena';

  @override
  String get rosaryDoneText => 'Neka te Majka Božja prati svojim zagovorom.';

  @override
  String get backHome => 'Natrag na početak';

  @override
  String get prayAgain => 'Moli ponovno';

  @override
  String get introLabel => 'Uvodne molitve';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'radosno',
      'luminosos': 'svjetlosno',
      'dolorosos': 'žalosno',
      'other': 'slavno',
    });
    return '$n. $_temp0 otajstvo';
  }

  @override
  String aveOrdinal(int n) {
    return '$n. Zdravo, Marijo';
  }

  @override
  String mercyDecade(int n) {
    return '$n. desetica';
  }

  @override
  String beadOrdinal(int n) {
    return '$n. zrno';
  }

  @override
  String get churchMode => 'Način za crkvu';

  @override
  String get audioPlay => 'Moli s glasom';

  @override
  String get audioPause => 'Pauziraj';

  @override
  String get voiceSection => 'Glas';

  @override
  String get audioEnabled => 'Moli s glasom';

  @override
  String get voiceMale => 'Muški glas (Jon)';

  @override
  String get voiceFemale => 'Ženski glas (Victoria)';

  @override
  String get voicePreview => 'Poslušaj';

  @override
  String get speedTitle => 'Brzina molitve';

  @override
  String get speedHint => 'Ulijevo sporije, udesno brže.';

  @override
  String get sleepMusicTitle => 'Glazba za spavanje';

  @override
  String get sleepMusicHint =>
      'Svira tiho ispod glasa, samo u načinu za spavanje.';

  @override
  String get sleepTrack1 => 'Gymnopédie br. 1 — Satie';

  @override
  String get sleepTrack2 => 'Preludij u C-duru — Bach';

  @override
  String get sleepTrack3 => 'Nokturno u e-molu (posthumni) — Chopin';

  @override
  String get voicesGenerated => 'Glasove je generiralo računalo.';

  @override
  String get widgetToday => 'Danas';

  @override
  String get creditsVoices =>
      'Glasovi krunice: Jon i Victoria, generirani pomoću ElevenLabs.';

  @override
  String get modeMenu => 'Načini krunice';

  @override
  String get modeNormal => 'Uobičajeni način';

  @override
  String get modeCar => 'Način za auto';

  @override
  String get modeSleep => 'Način za spavanje';

  @override
  String get rankSolemnity => 'Svetkovina';

  @override
  String get rankFeast => 'Blagdan';

  @override
  String get rankMemorial => 'Spomendan';

  @override
  String get rankOptional => 'Neobvezni spomendan';

  @override
  String get seasonAdvent => 'Došašće';

  @override
  String get seasonChristmas => 'Božićno vrijeme';

  @override
  String get seasonOrdinary => 'Kroz godinu';

  @override
  String get seasonLent => 'Korizma';

  @override
  String get seasonTriduum => 'Vazmeno trodnevlje';

  @override
  String get seasonEaster => 'Vazmeno vrijeme';

  @override
  String seasonWeek(int n) {
    return '$n. tjedan';
  }

  @override
  String sundayCycle(String c) {
    return 'Godina $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Godina $_temp0';
  }

  @override
  String get readingFirst => '1. čitanje';

  @override
  String get readingPsalm => 'Psalam';

  @override
  String get readingSecond => '2. čitanje';

  @override
  String get readingGospel => 'Evanđelje';

  @override
  String readingShort(String ref) {
    return 'kraća verzija: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Neobvezni spomendan: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'zelena',
      'red': 'crvena',
      'purple': 'ljubičasta',
      'rose': 'ružičasta',
      'other': 'bijela',
    });
    return 'Liturgijska boja: $_temp0';
  }

  @override
  String get readOnCnbb => 'Čitanja dana na internetu';

  @override
  String get linkFailed => 'Nije moguće otvoriti stranicu.';

  @override
  String get nextDays => 'Sljedeći dani';

  @override
  String get liturgyToday => 'Današnja liturgija';

  @override
  String get creditsCalendar =>
      'Kalendar izračunan na temelju romcala (licenca MIT).';

  @override
  String get creditsReadings =>
      'Navodi čitanja provjereni prema malbq/lectionary i LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Traži molitvu';

  @override
  String get noPrayerFound => 'Nije pronađena nijedna molitva.';

  @override
  String get favorites => 'Omiljene';

  @override
  String get prayerNotFound => 'Molitva nije pronađena.';

  @override
  String addFavorite(String title) {
    return 'Označi $title kao omiljenu';
  }

  @override
  String removeFavorite(String title) {
    return 'Ukloni $title iz omiljenih';
  }

  @override
  String get novenas => 'Devetnice';

  @override
  String get novenaStart => 'Započni devetnicu';

  @override
  String novenaDayOf(int n) {
    return '$n. dan od 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return '$n. dan pomoljen';
  }

  @override
  String get novenaPrayedToday => 'Danas pomoljeno';

  @override
  String get novenaDone => 'Devetnica završena. Hvala Bogu!';

  @override
  String novenaStartsOn(String date) {
    return 'Počinje $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'U tijeku · $n. dan od 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'U tijeku · danas je $n. dan od 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · $n. dan od 9';
  }

  @override
  String get novenaPray => 'Moli';

  @override
  String get novenaSwitchTitle => 'Promijeniti devetnicu?';

  @override
  String novenaSwitchBody(String title) {
    return 'Moliš: $title. Ako je promijeniš, ona ostaje na danu do kojeg je stigla.';
  }

  @override
  String get novenaSwitch => 'Promijeni';

  @override
  String get novenaOpening => 'Za početak';

  @override
  String get novenaClosingPrayer => 'Završna molitva';

  @override
  String get novenaStop => 'Prekini ovu devetnicu';

  @override
  String get novenaStopTitle => 'Prekinuti devetnicu?';

  @override
  String get novenaStopBody => 'Zabilježeni pomoljeni dani bit će izbrisani.';

  @override
  String get novenaStopConfirm => 'Prekini';

  @override
  String get novenaNotFound => 'Devetnica nije pronađena.';

  @override
  String get saintOfDay => 'Svetac dana';

  @override
  String get readMore => 'Pročitaj više';

  @override
  String get readLess => 'Prikaži manje';

  @override
  String get reminders => 'Podsjetnici';

  @override
  String get reminderRosary => 'Podsjeti me na krunicu svaki dan';

  @override
  String reminderTime(String time) {
    return 'Vrijeme: $time';
  }

  @override
  String get reminderAngelus => 'Anđeo Gospodnji u podne';

  @override
  String get reminderAngelusHint =>
      'U vazmeno vrijeme, Raduj se, Kraljice neba.';

  @override
  String get reminderNovena => 'Podsjeti me na devetnicu u tijeku';

  @override
  String get reminderNovenaHint => 'Svaki dan, dok devetnica ne završi.';

  @override
  String get reminderNovenaStart => 'Obavijesti me kad počne devetnica';

  @override
  String get reminderNovenaStartHint =>
      'U 9 sati, prvoga dana svake devetnice.';

  @override
  String get remindersOffInPhone =>
      'Obavijesti aplikacije Rosario Vivo isključene su na telefonu pa podsjetnici neće stizati.';

  @override
  String get remindersAllow => 'Dopusti obavijesti';

  @override
  String get remindersDenied =>
      'Za podsjetnike dopusti obavijesti aplikacije Rosario Vivo u postavkama telefona.';

  @override
  String get reminderRosaryTitle => 'Vrijeme za krunicu';

  @override
  String get reminderRosaryBody => 'Hoćemo li moliti današnju krunicu?';

  @override
  String get reminderAngelusTitle => 'Anđeo Gospodnji';

  @override
  String get reminderReginaTitle => 'Raduj se, Kraljice neba';

  @override
  String get reminderAngelusBody => 'Podne: trenutak s Majkom Božjom.';

  @override
  String get reminderNovenaBody =>
      'Vrijeme je za molitvu dana tvoje devetnice.';

  @override
  String get reminderNovenaStartTitle => 'Danas počinje devetnica';

  @override
  String get notNow => 'Ne sada';

  @override
  String get tipTitle => 'Dati dar';

  @override
  String get tipIntro =>
      'Rosario Vivo besplatna je aplikacija za sve, bez oglasa i bez registracije. Ako ti pomaže u molitvi, možeš pomoći darom, koliko god puta želiš.';

  @override
  String get storeUnavailable =>
      'Trenutno se ne možemo povezati s trgovinom. Provjeri internet i pokušaj ponovno.';

  @override
  String get offeringPending => 'Plaćanje se provjerava. Hvala ti!';

  @override
  String get offeringInviteTitle =>
      'Je li ti Rosario Vivo danas pomogao u molitvi?';

  @override
  String get offeringInviteBody =>
      'Aplikacija je besplatna i bez oglasa. Tvoj dar pomaže da tako i ostane.';

  @override
  String get offeringInviteOpen => 'Dati dar';

  @override
  String get offeringLink => '💛 Dati dar';

  @override
  String get offeringInviteChristmas =>
      'Sretan i blagoslovljen Božić! Je li te Rosario Vivo pratio ove godine?';

  @override
  String get offeringInviteEaster =>
      'Sretan Uskrs! Je li ti Rosario Vivo pomogao u Velikom tjednu?';

  @override
  String get offeringInviteAparecida =>
      'Danas je spomendan Majke Božje Bistričke. Kraljice Hrvata, moli za nas! Želiš li pomoći aplikaciji Rosario Vivo?';

  @override
  String get offeringInviteNewYear =>
      'Sretna Nova godina s Marijom! Želiš li pomoći aplikaciji Rosario Vivo?';

  @override
  String get offeringInviteNovena =>
      'Devetnica je završena! Je li ti Rosario Vivo pomogao ovih devet dana?';

  @override
  String get offeringInviteRosaryDay =>
      'Danas je spomendan Blažene Djevice Marije od Krunice! Želiš li pomoći aplikaciji Rosario Vivo?';

  @override
  String get offeringInviteRosaryMonth =>
      'Listopad, mjesec krunice! Pomaže li ti Rosario Vivo u molitvi?';

  @override
  String get offeringInviteFatima =>
      'Gospa Fatimska tražila je da se krunica moli svaki dan. Želiš li pomoći aplikaciji Rosario Vivo?';

  @override
  String get offeringInviteMothersDay =>
      'Sretan Majčin dan, s Majkom Božjom! Želiš li pomoći aplikaciji Rosario Vivo?';

  @override
  String get offeringInviteMaryMonth =>
      'Svibanj, Marijin mjesec! Pomaže li ti Rosario Vivo u molitvi?';

  @override
  String get offeringInviteImmaculate =>
      'Bezgrješno začeta, moli za nas! Želiš li pomoći aplikaciji Rosario Vivo?';

  @override
  String get offeringInvitePentecost =>
      'Dođi, Duše Sveti! Želiš li pomoći aplikaciji Rosario Vivo?';

  @override
  String get offeringInviteAnniversary =>
      'Već godinu dana molimo zajedno! Želiš li pomoći aplikaciji Rosario Vivo?';

  @override
  String get offeringInviteFullRosary =>
      'Cijela krunica! Kakav blagoslov. Je li ti Rosario Vivo danas pomogao?';

  @override
  String get milestoneDays7 => 'Kakav blagoslov: 7 dana molitve krunice! 🙏';

  @override
  String get milestoneDays30 => 'Kakav blagoslov: 30 dana molitve krunice! 🙏';

  @override
  String get milestoneRosaries100 =>
      'Kakav blagoslov: 100 izmoljenih krunica! 🙏';

  @override
  String get shareApp => 'Podijeli aplikaciju Rosario Vivo';

  @override
  String shareText(String url) {
    return 'Molim krunicu s aplikacijom Rosario Vivo: krunica s glasom, liturgija dana i devetnice, besplatno i bez oglasa. Preuzmi je: $url';
  }

  @override
  String get rateApp => 'Ocijeni aplikaciju';

  @override
  String get tipThanks => 'Bog ti platio za dar!';

  @override
  String get reportError => 'Prijavi grešku';

  @override
  String get monthCalendarOpen => 'Prikaži cijeli mjesec';

  @override
  String get monthPrevious => 'Prethodni mjesec';

  @override
  String get monthNext => 'Sljedeći mjesec';

  @override
  String get lifePlanTitle => 'Plan života';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ovaj mjesec: $n dana s krunicom',
      few: 'Ovaj mjesec: $n dana s krunicom',
      one: 'Ovaj mjesec: $n dan s krunicom',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dana devetnice',
      few: '$n dana devetnice',
      one: '$n dan devetnice',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Kad počneš moliti, dani će se pojaviti ovdje.';

  @override
  String get lifePlanMarkRosary => 'krunica';

  @override
  String get lifePlanMarkNovena => 'devetnica';

  @override
  String get tryAgain => 'Pokušaj ponovno';

  @override
  String get contentError =>
      'Ovaj se sadržaj ne može otvoriti. Pokušaj ponovno; ako se ponovi, zatvori i ponovno otvori aplikaciju.';

  @override
  String get termsOfUse => 'Uvjeti korištenja';

  @override
  String get privacyPolicy => 'Pravila privatnosti';

  @override
  String get reportErrorFallback => 'Piši na contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Javno dobro';

  @override
  String get sacredArtZoom => 'Povećaj sliku';

  @override
  String get audioChannelName => 'Krunica u zvuku';

  @override
  String get remindersChannelName => 'Podsjetnici za molitvu';

  @override
  String get sleepMusicLicense => 'Glazba za spavanje';

  @override
  String get reportSubject => 'Rosario Vivo – greška';

  @override
  String get languageTitle => 'Jezik';

  @override
  String get languageAuto => 'Automatski (jezik telefona)';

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
  String get calendarCountryTitle => 'Zemlja kalendara';

  @override
  String get calendarAuto => 'Automatski';

  @override
  String get calendarBrazil => 'Brazil';

  @override
  String get calendarRoman => 'Opći rimski kalendar';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Meksiko',
      'CO': 'Kolumbija',
      'AR': 'Argentina',
      'ES': 'Španjolska',
      'PE': 'Peru',
      'VE': 'Venezuela',
      'EC': 'Ekvador',
      'CL': 'Čile',
      'GT': 'Gvatemala',
      'BO': 'Bolivija',
      'PY': 'Paragvaj',
      'DO': 'Dominikanska Republika',
      'HN': 'Honduras',
      'CR': 'Kostarika',
      'SV': 'Salvador',
      'NI': 'Nikaragva',
      'PA': 'Panama',
      'UY': 'Urugvaj',
      'PR': 'Portoriko',
      'GQ': 'Ekvatorska Gvineja',
      'US': 'Sjedinjene Američke Države',
      'PT': 'Portugal',
      'AO': 'Angola',
      'MZ': 'Mozambik',
      'CV': 'Zelenortska Republika',
      'GW': 'Gvineja Bisau',
      'ST': 'Sveti Toma i Princip',
      'TL': 'Istočni Timor',
      'PH': 'Filipini',
      'NG': 'Nigerija',
      'IN': 'Indija',
      'UG': 'Uganda',
      'TZ': 'Tanzanija',
      'KE': 'Kenija',
      'CA': 'Kanada',
      'GB': 'Ujedinjeno Kraljevstvo',
      'IE': 'Irska',
      'AU': 'Australija',
      'NZ': 'Novi Zeland',
      'GH': 'Gana',
      'ZM': 'Zambija',
      'MW': 'Malavi',
      'ZA': 'Južnoafrička Republika',
      'FR': 'Francuska',
      'BE': 'Belgija',
      'CH': 'Švicarska',
      'LU': 'Luksemburg',
      'HT': 'Haiti',
      'CD': 'DR Kongo',
      'CM': 'Kamerun',
      'CI': 'Obala Bjelokosti',
      'MG': 'Madagaskar',
      'BI': 'Burundi',
      'RW': 'Ruanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benin',
      'GA': 'Gabon',
      'CG': 'Kongo-Brazzaville',
      'IT': 'Italija',
      'SM': 'San Marino',
      'VA': 'Vatikan',
      'PL': 'Poljska',
      'DE': 'Njemačka',
      'AT': 'Austrija',
      'LI': 'Lihtenštajn',
      'ID': 'Indonezija',
      'VN': 'Vijetnam',
      'KR': 'Južna Koreja',
      'HU': 'Mađarska',
      'NL': 'Nizozemska',
      'SR': 'Surinam',
      'HR': 'Hrvatska',
      'BA': 'Bosna i Hercegovina',
      'SK': 'Slovačka',
      'LT': 'Litva',
      'other': '$code',
    });
    return '$_temp0';
  }
}
