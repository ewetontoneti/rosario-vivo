// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Vandaag';

  @override
  String get tabRosary => 'Rozenkrans';

  @override
  String get tabPrayers => 'Gebeden';

  @override
  String get tabMe => 'Ik';

  @override
  String get tabOffering => 'Gift';

  @override
  String get displayTitle => 'Lettergrootte';

  @override
  String get displaySample =>
      'Wees gegroet, Maria, vol van genade, de Heer is met u.';

  @override
  String get decreaseFont => 'Letters kleiner maken';

  @override
  String get increaseFont => 'Letters groter maken';

  @override
  String get themeTitle => 'Thema';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get accentTitle => 'Accentkleur';

  @override
  String get accentManto => 'Standaard';

  @override
  String get accentRosa => 'Roze';

  @override
  String get accentVerde => 'Groen';

  @override
  String get accentDourado => 'Goud';

  @override
  String get rosaryOptionsTitle => 'Instellingen rozenkrans';

  @override
  String get optOferecimento => 'Opdracht';

  @override
  String get optAbertura => 'Credo en openingsgebeden';

  @override
  String get optOMeuJesus => 'O mijn Jezus (na het Eer aan de Vader)';

  @override
  String get optAgradecimento => 'Dankgebed';

  @override
  String get optSalveRainha => 'Zegegroet, Koningin';

  @override
  String get optAppliesNext => 'Geldt vanaf de volgende rozenkrans';

  @override
  String get rosaryToday => 'Rozenkrans van vandaag';

  @override
  String get rosaryPray => 'De rozenkrans bidden';

  @override
  String get rosaryContinue => 'Rozenkrans voortzetten';

  @override
  String get rosaryRestart => 'Opnieuw beginnen';

  @override
  String get rosaryOtherTitle => 'Een andere rozenkrans beginnen?';

  @override
  String get rosaryOtherBody =>
      'Je bent midden in een rozenkrans. Als je een andere begint, gaat de plek waar je gebleven was verloren.';

  @override
  String get rosaryOtherConfirm => 'Andere beginnen';

  @override
  String get rosaryRestartTitle => 'Opnieuw vanaf het begin?';

  @override
  String get rosaryRestartBody =>
      'De rozenkrans gaat terug naar het kruisteken.';

  @override
  String get cancel => 'Annuleren';

  @override
  String get rosaryOthers => 'Andere rozenkransen';

  @override
  String get rosaryFull => 'Volledige rozenkrans';

  @override
  String get rosaryMercy => 'Rozenkrans van de Goddelijke Barmhartigheid';

  @override
  String get tapForNext => 'Tik voor het volgende gebed';

  @override
  String get back => 'Terug';

  @override
  String get backOnePrayer => 'Een gebed terug';

  @override
  String get close => 'Sluiten';

  @override
  String get rosaryDone => 'Rozenkrans voltooid';

  @override
  String get rosaryDoneText => 'Moge Onze Lieve Vrouw voor je bidden.';

  @override
  String get backHome => 'Terug naar het begin';

  @override
  String get prayAgain => 'Opnieuw bidden';

  @override
  String get introLabel => 'Openingsgebeden';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'blijde geheim',
      'luminosos': 'geheim van het licht',
      'dolorosos': 'droevige geheim',
      'other': 'glorievolle geheim',
    });
    return '${n}e $_temp0';
  }

  @override
  String aveOrdinal(int n) {
    return '${n}e Wees gegroet';
  }

  @override
  String mercyDecade(int n) {
    return '${n}e tientje';
  }

  @override
  String beadOrdinal(int n) {
    return '${n}e kraal';
  }

  @override
  String get churchMode => 'Kerkmodus';

  @override
  String get audioPlay => 'Met stem bidden';

  @override
  String get audioPause => 'Pauzeren';

  @override
  String get voiceSection => 'Stem';

  @override
  String get audioEnabled => 'Met stem bidden';

  @override
  String get voiceMale => 'Mannenstem (Serge)';

  @override
  String get voiceFemale => 'Vrouwenstem (Jennifer)';

  @override
  String get voicePreview => 'Beluisteren';

  @override
  String get speedTitle => 'Tempo van het bidden';

  @override
  String get speedHint => 'Naar links langzamer, naar rechts sneller.';

  @override
  String get sleepMusicTitle => 'Muziek om te slapen';

  @override
  String get sleepMusicHint =>
      'Speelt zachtjes onder de stem, alleen in de slaapmodus.';

  @override
  String get sleepTrack1 => 'Gymnopédie nr. 1 — Satie';

  @override
  String get sleepTrack2 => 'Prelude in C-groot — Bach';

  @override
  String get sleepTrack3 => 'Nocturne in e-klein (postuum) — Chopin';

  @override
  String get voicesGenerated => 'De stemmen worden door een computer gemaakt.';

  @override
  String get widgetToday => 'Vandaag';

  @override
  String get creditsVoices =>
      'Stemmen van de rozenkrans: Serge en Jennifer, gemaakt met ElevenLabs.';

  @override
  String get modeMenu => 'Standen van de rozenkrans';

  @override
  String get modeNormal => 'Gewone stand';

  @override
  String get modeCar => 'Autostand';

  @override
  String get modeSleep => 'Slaapstand';

  @override
  String get rankSolemnity => 'Hoogfeest';

  @override
  String get rankFeast => 'Feest';

  @override
  String get rankMemorial => 'Gedachtenis';

  @override
  String get rankOptional => 'Vrije gedachtenis';

  @override
  String get seasonAdvent => 'Advent';

  @override
  String get seasonChristmas => 'Kersttijd';

  @override
  String get seasonOrdinary => 'Tijd door het jaar';

  @override
  String get seasonLent => 'Veertigdagentijd';

  @override
  String get seasonTriduum => 'Paastriduüm';

  @override
  String get seasonEaster => 'Paastijd';

  @override
  String seasonWeek(int n) {
    return 'Week $n';
  }

  @override
  String sundayCycle(String c) {
    return 'Jaar $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Jaar $_temp0';
  }

  @override
  String get readingFirst => '1e lezing';

  @override
  String get readingPsalm => 'Psalm';

  @override
  String get readingSecond => '2e lezing';

  @override
  String get readingGospel => 'Evangelie';

  @override
  String readingShort(String ref) {
    return 'korte vorm: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Vrije gedachtenis: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'groen',
      'red': 'rood',
      'purple': 'paars',
      'rose': 'roze',
      'other': 'wit',
    });
    return 'Liturgische kleur: $_temp0';
  }

  @override
  String get readOnCnbb => 'De lezingen van vandaag online lezen';

  @override
  String get linkFailed => 'De website kon niet worden geopend.';

  @override
  String get nextDays => 'Komende dagen';

  @override
  String get liturgyToday => 'Liturgie van vandaag';

  @override
  String get creditsCalendar => 'Kalender berekend met romcal (MIT-licentie).';

  @override
  String get creditsReadings =>
      'Verwijzingen naar de lezingen gecontroleerd met malbq/lectionary en LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Gebed zoeken';

  @override
  String get noPrayerFound => 'Geen gebed gevonden.';

  @override
  String get favorites => 'Favorieten';

  @override
  String get prayerNotFound => 'Gebed niet gevonden.';

  @override
  String addFavorite(String title) {
    return '$title als favoriet markeren';
  }

  @override
  String removeFavorite(String title) {
    return '$title uit de favorieten halen';
  }

  @override
  String get novenas => 'Noveens';

  @override
  String get novenaStart => 'De noveen beginnen';

  @override
  String novenaDayOf(int n) {
    return 'Dag $n van 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'Ik heb dag $n gebeden';
  }

  @override
  String get novenaPrayedToday => 'Vandaag gebeden';

  @override
  String get novenaDone => 'Noveen voltooid. God zij geloofd!';

  @override
  String novenaStartsOn(String date) {
    return 'Begint op $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'Bezig · dag $n van 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'Bezig · vandaag is dag $n van 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · dag $n van 9';
  }

  @override
  String get novenaPray => 'Bidden';

  @override
  String get novenaSwitchTitle => 'Van noveen wisselen?';

  @override
  String novenaSwitchBody(String title) {
    return 'Je bidt nu de $title. Als je wisselt, stopt die op de dag waar je bent.';
  }

  @override
  String get novenaSwitch => 'Wisselen';

  @override
  String get novenaOpening => 'Om te beginnen';

  @override
  String get novenaClosingPrayer => 'Slotgebed';

  @override
  String get novenaStop => 'Deze noveen stoppen';

  @override
  String get novenaStopTitle => 'De noveen stoppen?';

  @override
  String get novenaStopBody =>
      'De voortgang van de al gebeden dagen wordt gewist.';

  @override
  String get novenaStopConfirm => 'Stoppen';

  @override
  String get novenaNotFound => 'Noveen niet gevonden.';

  @override
  String get saintOfDay => 'Heilige van de dag';

  @override
  String get readMore => 'Meer lezen';

  @override
  String get readLess => 'Minder lezen';

  @override
  String get reminders => 'Herinneringen';

  @override
  String get reminderRosary => 'Elke dag aan de rozenkrans herinneren';

  @override
  String reminderTime(String time) {
    return 'Tijd: $time';
  }

  @override
  String get reminderAngelus => 'Angelus om twaalf uur';

  @override
  String get reminderAngelusHint => 'In de Paastijd het Regina Caeli.';

  @override
  String get reminderNovena => 'Herinneren aan de lopende noveen';

  @override
  String get reminderNovenaHint => 'Elke dag, tot de noveen voorbij is.';

  @override
  String get reminderNovenaStart => 'Waarschuwen als een noveen begint';

  @override
  String get reminderNovenaStartHint =>
      'Om 9 uur op de eerste dag van elke noveen.';

  @override
  String get remindersOffInPhone =>
      'De meldingen van Rosario Vivo staan uit op je telefoon, dus de herinneringen komen niet aan.';

  @override
  String get remindersAllow => 'Meldingen toestaan';

  @override
  String get remindersDenied =>
      'Om herinneringen te ontvangen, sta meldingen van Rosario Vivo toe in de instellingen van je telefoon.';

  @override
  String get reminderRosaryTitle => 'Tijd voor de rozenkrans';

  @override
  String get reminderRosaryBody =>
      'Zullen we de rozenkrans van vandaag bidden?';

  @override
  String get reminderAngelusTitle => 'Angelus';

  @override
  String get reminderReginaTitle => 'Regina Caeli';

  @override
  String get reminderAngelusBody =>
      'Twaalf uur: een moment met Onze Lieve Vrouw.';

  @override
  String get reminderNovenaBody => 'Tijd om de dag van je noveen te bidden.';

  @override
  String get reminderNovenaStartTitle => 'Vandaag begint een noveen';

  @override
  String get notNow => 'Nu niet';

  @override
  String get tipTitle => 'Een gift doen';

  @override
  String get tipIntro =>
      'Rosario Vivo is gratis, zonder advertenties en zonder registratie, voor iedereen. Als de app je helpt bij het bidden, kun je helpen met een gift, zo vaak je wilt.';

  @override
  String get storeUnavailable =>
      'Er kon nu geen verbinding met de winkel worden gemaakt. Controleer je internet en probeer opnieuw.';

  @override
  String get offeringPending => 'De betaling wordt gecontroleerd. Bedankt!';

  @override
  String get offeringInviteTitle => 'Heeft Rosario Vivo je vandaag geholpen?';

  @override
  String get offeringInviteBody =>
      'De app is gratis en zonder advertenties. Een gift helpt om dat zo te houden.';

  @override
  String get offeringInviteOpen => 'Een gift doen';

  @override
  String get offeringLink => '💛 Een gift doen';

  @override
  String get offeringInviteChristmas =>
      'Zalig en gezegend Kerstfeest! Heeft Rosario Vivo je dit jaar vergezeld?';

  @override
  String get offeringInviteEaster =>
      'Zalig Pasen! Heeft Rosario Vivo je geholpen in de Goede Week?';

  @override
  String get offeringInviteAparecida =>
      'Vandaag is het Maria Tenhemelopneming. Onze Lieve Vrouw ter Nood, bid voor ons! Wil je Rosario Vivo helpen?';

  @override
  String get offeringInviteNewYear =>
      'Gelukkig Nieuwjaar met Maria! Wil je Rosario Vivo helpen?';

  @override
  String get offeringInviteNovena =>
      'Noveen voltooid! Heeft Rosario Vivo je in deze negen dagen geholpen?';

  @override
  String get offeringInviteRosaryDay =>
      'Vandaag is het feest van Onze Lieve Vrouw van de Rozenkrans! Wil je Rosario Vivo helpen?';

  @override
  String get offeringInviteRosaryMonth =>
      'Oktober, rozenkransmaand! Helpt Rosario Vivo je bij het bidden?';

  @override
  String get offeringInviteFatima =>
      'Onze Lieve Vrouw van Fatima vroeg om elke dag de rozenkrans. Wil je Rosario Vivo helpen?';

  @override
  String get offeringInviteMothersDay =>
      'Fijne Moederdag, met de Moeder van God! Wil je Rosario Vivo helpen?';

  @override
  String get offeringInviteMaryMonth =>
      'Mei, Mariamaand! Helpt Rosario Vivo je bij het bidden?';

  @override
  String get offeringInviteImmaculate =>
      'Onbevlekt Ontvangen Maria, bid voor ons! Wil je Rosario Vivo helpen?';

  @override
  String get offeringInvitePentecost =>
      'Kom, Heilige Geest! Wil je Rosario Vivo helpen?';

  @override
  String get offeringInviteAnniversary =>
      'Het is een jaar geleden dat we samen bidden! Wil je Rosario Vivo helpen?';

  @override
  String get offeringInviteFullRosary =>
      'Volledige rozenkrans! Wat een zegen. Heeft Rosario Vivo je vandaag geholpen?';

  @override
  String get milestoneDays7 =>
      'Wat een zegen: 7 dagen de rozenkrans gebeden! 🙏';

  @override
  String get milestoneDays30 =>
      'Wat een zegen: 30 dagen de rozenkrans gebeden! 🙏';

  @override
  String get milestoneRosaries100 =>
      'Wat een zegen: 100 rozenkransen gebeden! 🙏';

  @override
  String get shareApp => 'Rosario Vivo delen';

  @override
  String shareText(String url) {
    return 'Ik bid de rozenkrans met Rosario Vivo: rozenkrans met stem, liturgie van de dag en noveens, gratis en zonder advertenties. Download: $url';
  }

  @override
  String get rateApp => 'De app beoordelen';

  @override
  String get tipThanks => 'God zegene je voor je gift!';

  @override
  String get reportError => 'Een fout melden';

  @override
  String get monthCalendarOpen => 'De hele maand bekijken';

  @override
  String get monthPrevious => 'Vorige maand';

  @override
  String get monthNext => 'Volgende maand';

  @override
  String get lifePlanTitle => 'Levensplan';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Deze maand: $n dagen met rozenkrans',
      one: 'Deze maand: 1 dag met rozenkrans',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen noveen',
      one: '1 dag noveen',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Als je bidt, verschijnen de dagen hier.';

  @override
  String get lifePlanMarkRosary => 'rozenkrans';

  @override
  String get lifePlanMarkNovena => 'noveen';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get contentError =>
      'Deze inhoud kon niet worden geopend. Probeer opnieuw; als het blijft mislukken, sluit de app en open hem weer.';

  @override
  String get termsOfUse => 'Gebruiksvoorwaarden';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get reportErrorFallback =>
      'Schrijf naar contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Publiek domein';

  @override
  String get sacredArtZoom => 'Het schilderij vergroten';

  @override
  String get audioChannelName => 'Rozenkrans in audio';

  @override
  String get remindersChannelName => 'Gebedsherinneringen';

  @override
  String get sleepMusicLicense => 'Muziek om te slapen';

  @override
  String get reportSubject => 'Rosario Vivo – fout';

  @override
  String get languageTitle => 'Taal';

  @override
  String get languageAuto => 'Automatisch (taal van de telefoon)';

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
  String get calendarCountryTitle => 'Land van de kalender';

  @override
  String get calendarAuto => 'Automatisch';

  @override
  String get calendarBrazil => 'Brazilië';

  @override
  String get calendarRoman => 'Algemene Romeinse kalender';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Mexico',
      'CO': 'Colombia',
      'AR': 'Argentinië',
      'ES': 'Spanje',
      'PE': 'Peru',
      'VE': 'Venezuela',
      'EC': 'Ecuador',
      'CL': 'Chili',
      'GT': 'Guatemala',
      'BO': 'Bolivia',
      'PY': 'Paraguay',
      'DO': 'Dominicaanse Republiek',
      'HN': 'Honduras',
      'CR': 'Costa Rica',
      'SV': 'El Salvador',
      'NI': 'Nicaragua',
      'PA': 'Panama',
      'UY': 'Uruguay',
      'PR': 'Puerto Rico',
      'GQ': 'Equatoriaal-Guinea',
      'US': 'Verenigde Staten',
      'PT': 'Portugal',
      'AO': 'Angola',
      'MZ': 'Mozambique',
      'CV': 'Kaapverdië',
      'GW': 'Guinee-Bissau',
      'ST': 'Sao Tomé en Principe',
      'TL': 'Oost-Timor',
      'PH': 'Filipijnen',
      'NG': 'Nigeria',
      'IN': 'India',
      'UG': 'Oeganda',
      'TZ': 'Tanzania',
      'KE': 'Kenia',
      'CA': 'Canada',
      'GB': 'Verenigd Koninkrijk',
      'IE': 'Ierland',
      'AU': 'Australië',
      'NZ': 'Nieuw-Zeeland',
      'GH': 'Ghana',
      'ZM': 'Zambia',
      'MW': 'Malawi',
      'ZA': 'Zuid-Afrika',
      'FR': 'Frankrijk',
      'BE': 'België',
      'CH': 'Zwitserland',
      'LU': 'Luxemburg',
      'HT': 'Haïti',
      'CD': 'DR Congo',
      'CM': 'Kameroen',
      'CI': 'Ivoorkust',
      'MG': 'Madagaskar',
      'BI': 'Burundi',
      'RW': 'Rwanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benin',
      'GA': 'Gabon',
      'CG': 'Congo-Brazzaville',
      'IT': 'Italië',
      'SM': 'San Marino',
      'VA': 'Vaticaanstad',
      'PL': 'Polen',
      'DE': 'Duitsland',
      'AT': 'Oostenrijk',
      'LI': 'Liechtenstein',
      'ID': 'Indonesië',
      'VN': 'Vietnam',
      'KR': 'Zuid-Korea',
      'HU': 'Hongarije',
      'NL': 'Nederland',
      'SR': 'Suriname',
      'HR': 'Kroatië',
      'BA': 'Bosnië en Herzegovina',
      'SK': 'Slowakije',
      'LT': 'Litouwen',
      'other': '$code',
    });
    return '$_temp0';
  }
}
