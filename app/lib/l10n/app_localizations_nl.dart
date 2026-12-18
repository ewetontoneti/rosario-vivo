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
  String get tabToday => 'Today';

  @override
  String get tabRosary => 'Rosary';

  @override
  String get tabPrayers => 'Prayers';

  @override
  String get tabMe => 'Me';

  @override
  String get tabOffering => 'Give';

  @override
  String get displayTitle => 'Text size';

  @override
  String get displaySample =>
      'Hail Mary, full of grace, the Lord is with thee.';

  @override
  String get decreaseFont => 'Make text smaller';

  @override
  String get increaseFont => 'Make text larger';

  @override
  String get themeTitle => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get accentTitle => 'Accent color';

  @override
  String get accentManto => 'Default';

  @override
  String get accentRosa => 'Rose';

  @override
  String get accentVerde => 'Green';

  @override
  String get accentDourado => 'Gold';

  @override
  String get rosaryOptionsTitle => 'Rosary settings';

  @override
  String get optOferecimento => 'Offering';

  @override
  String get optAbertura => 'Creed and opening prayers';

  @override
  String get optOMeuJesus => 'O my Jesus (after the Glory Be)';

  @override
  String get optAgradecimento => 'Thanksgiving';

  @override
  String get optSalveRainha => 'Hail, Holy Queen';

  @override
  String get optAppliesNext => 'Takes effect from your next rosary';

  @override
  String get rosaryToday => 'Today\'s rosary';

  @override
  String get rosaryPray => 'Pray the rosary';

  @override
  String get rosaryContinue => 'Continue the rosary';

  @override
  String get rosaryRestart => 'Start over';

  @override
  String get rosaryOtherTitle => 'Start another rosary?';

  @override
  String get rosaryOtherBody =>
      'You are in the middle of a rosary. If you start another, you will lose your place.';

  @override
  String get rosaryOtherConfirm => 'Start another';

  @override
  String get rosaryRestartTitle => 'Start from the beginning?';

  @override
  String get rosaryRestartBody =>
      'The rosary goes back to the Sign of the Cross.';

  @override
  String get cancel => 'Cancel';

  @override
  String get rosaryOthers => 'Other rosaries';

  @override
  String get rosaryFull => 'Full Rosary';

  @override
  String get rosaryMercy => 'Chaplet of Divine Mercy';

  @override
  String get tapForNext => 'Tap for the next prayer';

  @override
  String get back => 'Back';

  @override
  String get backOnePrayer => 'Back one prayer';

  @override
  String get close => 'Close';

  @override
  String get rosaryDone => 'Rosary complete';

  @override
  String get rosaryDoneText => 'May Our Lady intercede for you.';

  @override
  String get backHome => 'Back to start';

  @override
  String get prayAgain => 'Pray again';

  @override
  String get introLabel => 'Opening prayers';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '1': 'First',
      '2': 'Second',
      '3': 'Third',
      '4': 'Fourth',
      'other': 'Fifth',
    });
    String _temp1 = intl.Intl.selectLogic(set, {
      'gozosos': 'Joyful',
      'luminosos': 'Luminous',
      'dolorosos': 'Sorrowful',
      'other': 'Glorious',
    });
    return '$_temp0 $_temp1 Mystery';
  }

  @override
  String aveOrdinal(int n) {
    return 'Hail Mary $n';
  }

  @override
  String mercyDecade(int n) {
    return 'Decade $n';
  }

  @override
  String beadOrdinal(int n) {
    return 'Bead $n';
  }

  @override
  String get churchMode => 'Church mode';

  @override
  String get audioPlay => 'Pray with voice';

  @override
  String get audioPause => 'Pause';

  @override
  String get voiceSection => 'Voice';

  @override
  String get audioEnabled => 'Pray with voice';

  @override
  String get voiceMale => 'Male voice (Jon)';

  @override
  String get voiceFemale => 'Female voice (Victoria)';

  @override
  String get voicePreview => 'Listen';

  @override
  String get speedTitle => 'Prayer speed';

  @override
  String get speedHint => 'Left is slower; right is faster.';

  @override
  String get sleepMusicTitle => 'Music for sleep';

  @override
  String get sleepMusicHint =>
      'Plays softly beneath the voice, in sleep mode only.';

  @override
  String get sleepTrack1 => 'Gymnopédie No. 1 – Satie';

  @override
  String get sleepTrack2 => 'Prelude in C major – Bach';

  @override
  String get sleepTrack3 => 'Nocturne in E minor (posthumous) – Chopin';

  @override
  String get voicesGenerated => 'The voices are computer-generated.';

  @override
  String get widgetToday => 'Today';

  @override
  String get creditsVoices =>
      'Rosary voices: Jon and Victoria, generated with ElevenLabs.';

  @override
  String get modeMenu => 'Rosary modes';

  @override
  String get modeNormal => 'Normal mode';

  @override
  String get modeCar => 'Car mode';

  @override
  String get modeSleep => 'Sleep mode';

  @override
  String get rankSolemnity => 'Solemnity';

  @override
  String get rankFeast => 'Feast';

  @override
  String get rankMemorial => 'Memorial';

  @override
  String get rankOptional => 'Optional Memorial';

  @override
  String get seasonAdvent => 'Advent';

  @override
  String get seasonChristmas => 'Christmas Time';

  @override
  String get seasonOrdinary => 'Ordinary Time';

  @override
  String get seasonLent => 'Lent';

  @override
  String get seasonTriduum => 'Paschal Triduum';

  @override
  String get seasonEaster => 'Easter Time';

  @override
  String seasonWeek(int n) {
    return 'Week $n';
  }

  @override
  String sundayCycle(String c) {
    return 'Year $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Year $_temp0';
  }

  @override
  String get readingFirst => 'First Reading';

  @override
  String get readingPsalm => 'Psalm';

  @override
  String get readingSecond => 'Second Reading';

  @override
  String get readingGospel => 'Gospel';

  @override
  String readingShort(String ref) {
    return 'short form: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Optional Memorial: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'green',
      'red': 'red',
      'purple': 'purple',
      'rose': 'rose',
      'other': 'white',
    });
    return 'Liturgical color: $_temp0';
  }

  @override
  String get readOnCnbb => 'Read the day\'s readings online';

  @override
  String get linkFailed => 'The website could not be opened.';

  @override
  String get nextDays => 'Coming days';

  @override
  String get liturgyToday => 'Today\'s liturgy';

  @override
  String get creditsCalendar =>
      'Calendar calculated with romcal (MIT license).';

  @override
  String get creditsReadings =>
      'Reading references checked against malbq/lectionary and LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Search prayers';

  @override
  String get noPrayerFound => 'No prayers found.';

  @override
  String get favorites => 'Favorites';

  @override
  String get prayerNotFound => 'Prayer not found.';

  @override
  String addFavorite(String title) {
    return 'Mark $title as a favorite';
  }

  @override
  String removeFavorite(String title) {
    return 'Remove $title from favorites';
  }

  @override
  String get novenas => 'Novenas';

  @override
  String get novenaStart => 'Start the novena';

  @override
  String novenaDayOf(int n) {
    return 'Day $n of 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'I prayed day $n';
  }

  @override
  String get novenaPrayedToday => 'Prayed today';

  @override
  String get novenaDone => 'Novena complete. God be praised!';

  @override
  String novenaStartsOn(String date) {
    return 'Starts on $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'In progress – day $n of 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'In progress – today is day $n of 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title – day $n of 9';
  }

  @override
  String get novenaPray => 'Pray';

  @override
  String get novenaSwitchTitle => 'Switch novenas?';

  @override
  String novenaSwitchBody(String title) {
    return 'You are praying the $title. If you switch, it stops at the day you have reached.';
  }

  @override
  String get novenaSwitch => 'Switch';

  @override
  String get novenaOpening => 'To begin';

  @override
  String get novenaClosingPrayer => 'Closing prayer';

  @override
  String get novenaStop => 'Stop this novena';

  @override
  String get novenaStopTitle => 'Stop the novena?';

  @override
  String get novenaStopBody =>
      'Your progress on the days already prayed will be erased.';

  @override
  String get novenaStopConfirm => 'Stop';

  @override
  String get novenaNotFound => 'Novena not found.';

  @override
  String get saintOfDay => 'Saint of the day';

  @override
  String get readMore => 'Read more';

  @override
  String get readLess => 'Read less';

  @override
  String get reminders => 'Reminders';

  @override
  String get reminderRosary => 'Remind me to pray the rosary every day';

  @override
  String reminderTime(String time) {
    return 'Time: $time';
  }

  @override
  String get reminderAngelus => 'Angelus at noon';

  @override
  String get reminderAngelusHint => 'In Easter Time, the Regina Caeli.';

  @override
  String get reminderNovena => 'Remind me of the novena in progress';

  @override
  String get reminderNovenaHint => 'Every day, until the novena ends.';

  @override
  String get reminderNovenaStart => 'Tell me when a novena begins';

  @override
  String get reminderNovenaStartHint =>
      'At 9 a.m. on the first day of each novena.';

  @override
  String get remindersOffInPhone =>
      'Rosario Vivo notifications are turned off on your phone, so reminders will not arrive.';

  @override
  String get remindersAllow => 'Allow notifications';

  @override
  String get remindersDenied =>
      'To receive reminders, allow Rosario Vivo notifications in your phone settings.';

  @override
  String get reminderRosaryTitle => 'Time for the rosary';

  @override
  String get reminderRosaryBody => 'Shall we pray today\'s rosary?';

  @override
  String get reminderAngelusTitle => 'Angelus';

  @override
  String get reminderReginaTitle => 'Regina Caeli';

  @override
  String get reminderAngelusBody => 'Noon: a moment with Our Lady.';

  @override
  String get reminderNovenaBody => 'Time to pray today\'s day of your novena.';

  @override
  String get reminderNovenaStartTitle => 'A novena begins today';

  @override
  String get notNow => 'Not now';

  @override
  String get tipTitle => 'Give an offering';

  @override
  String get tipIntro =>
      'Rosario Vivo is free for everyone, with no ads and no sign-up. If it helps you pray, you can help with an offering, as often as you like.';

  @override
  String get storeUnavailable =>
      'We could not reach the store right now. Check your internet connection and try again.';

  @override
  String get offeringPending => 'Payment under review. Thank you!';

  @override
  String get offeringInviteTitle => 'Did Rosario Vivo help you today?';

  @override
  String get offeringInviteBody =>
      'It is free and ad-free. An offering helps keep it that way.';

  @override
  String get offeringInviteOpen => 'Give an offering';

  @override
  String get offeringLink => '💛 Give an offering';

  @override
  String get offeringInviteChristmas =>
      'Merry and blessed Christmas! Has Rosario Vivo been with you this year?';

  @override
  String get offeringInviteEaster =>
      'Happy Easter! Did Rosario Vivo help you this Holy Week?';

  @override
  String get offeringInviteAparecida =>
      'Our Lady of Aparecida, pray for us! Would you like to help Rosario Vivo?';

  @override
  String get offeringInviteNewYear =>
      'Happy New Year with Mary! Would you like to help Rosario Vivo?';

  @override
  String get offeringInviteNovena =>
      'Novena complete! Did Rosario Vivo help you through these nine days?';

  @override
  String get offeringInviteRosaryDay =>
      'Today is the feast of Our Lady of the Rosary! Would you like to help Rosario Vivo?';

  @override
  String get offeringInviteRosaryMonth =>
      'October, the month of the Rosary! Does Rosario Vivo help you pray?';

  @override
  String get offeringInviteFatima =>
      'Our Lady of Fatima asked for the rosary every day. Would you like to help Rosario Vivo?';

  @override
  String get offeringInviteMothersDay =>
      'Happy Mother\'s Day, with the Mother of God! Would you like to help Rosario Vivo?';

  @override
  String get offeringInviteMaryMonth =>
      'May, the month of Mary! Does Rosario Vivo help you pray?';

  @override
  String get offeringInviteImmaculate =>
      'Immaculate Conception, pray for us! Would you like to help Rosario Vivo?';

  @override
  String get offeringInvitePentecost =>
      'Come, Holy Spirit! Would you like to help Rosario Vivo?';

  @override
  String get offeringInviteAnniversary =>
      'We have been praying together for a year! Would you like to help Rosario Vivo?';

  @override
  String get offeringInviteFullRosary =>
      'Full rosary! What a blessing. Did Rosario Vivo help you today?';

  @override
  String get milestoneDays7 =>
      'What a blessing: 7 days of praying the rosary! 🙏';

  @override
  String get milestoneDays30 =>
      'What a blessing: 30 days of praying the rosary! 🙏';

  @override
  String get milestoneRosaries100 => 'What a blessing: 100 rosaries prayed! 🙏';

  @override
  String get shareApp => 'Share Rosario Vivo';

  @override
  String shareText(String url) {
    return 'I\'m praying the rosary with Rosario Vivo: rosary with voice, daily liturgy and novenas, free and ad-free. Download it: $url';
  }

  @override
  String get rateApp => 'Rate the app';

  @override
  String get tipThanks => 'God bless you for your offering!';

  @override
  String get reportError => 'Report a problem';

  @override
  String get monthCalendarOpen => 'See the whole month';

  @override
  String get monthPrevious => 'Previous month';

  @override
  String get monthNext => 'Next month';

  @override
  String get lifePlanTitle => 'Life Plan';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'This month: $n days with the rosary',
      one: 'This month: 1 day with the rosary',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days of novena',
      one: '1 day of novena',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'When you pray, the days will appear here.';

  @override
  String get lifePlanMarkRosary => 'rosary';

  @override
  String get lifePlanMarkNovena => 'novena';

  @override
  String get tryAgain => 'Try again';

  @override
  String get contentError =>
      'This content could not be opened. Try again; if it keeps happening, close and reopen the app.';

  @override
  String get termsOfUse => 'Terms of use';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get reportErrorFallback => 'Write to contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Public domain';

  @override
  String get sacredArtZoom => 'Enlarge the painting';

  @override
  String get audioChannelName => 'Audio rosary';

  @override
  String get remindersChannelName => 'Prayer reminders';

  @override
  String get sleepMusicLicense => 'Music for sleep';

  @override
  String get reportSubject => 'Rosario Vivo – problem';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageAuto => 'Automatic (phone language)';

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
  String get calendarCountryTitle => 'Calendar country';

  @override
  String get calendarAuto => 'Automatic';

  @override
  String get calendarBrazil => 'Brazil';

  @override
  String get calendarRoman => 'General Roman Calendar';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Mexico',
      'CO': 'Colombia',
      'AR': 'Argentina',
      'ES': 'Spain',
      'PE': 'Peru',
      'VE': 'Venezuela',
      'EC': 'Ecuador',
      'CL': 'Chile',
      'GT': 'Guatemala',
      'BO': 'Bolivia',
      'PY': 'Paraguay',
      'DO': 'Dominican Republic',
      'HN': 'Honduras',
      'CR': 'Costa Rica',
      'SV': 'El Salvador',
      'NI': 'Nicaragua',
      'PA': 'Panama',
      'UY': 'Uruguay',
      'PR': 'Puerto Rico',
      'GQ': 'Equatorial Guinea',
      'US': 'United States',
      'PT': 'Portugal',
      'AO': 'Angola',
      'MZ': 'Mozambique',
      'CV': 'Cape Verde',
      'GW': 'Guinea-Bissau',
      'ST': 'São Tomé and Príncipe',
      'TL': 'Timor-Leste',
      'PH': 'Philippines',
      'NG': 'Nigeria',
      'IN': 'India',
      'UG': 'Uganda',
      'TZ': 'Tanzania',
      'KE': 'Kenya',
      'CA': 'Canada',
      'GB': 'United Kingdom',
      'IE': 'Ireland',
      'AU': 'Australia',
      'NZ': 'New Zealand',
      'GH': 'Ghana',
      'ZM': 'Zambia',
      'MW': 'Malawi',
      'ZA': 'South Africa',
      'FR': 'France',
      'BE': 'Belgium',
      'CH': 'Switzerland',
      'LU': 'Luxembourg',
      'HT': 'Haiti',
      'CD': 'DR Congo',
      'CM': 'Cameroon',
      'CI': 'Ivory Coast',
      'MG': 'Madagascar',
      'BI': 'Burundi',
      'RW': 'Rwanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benin',
      'GA': 'Gabon',
      'CG': 'Congo-Brazzaville',
      'IT': 'Italy',
      'SM': 'San Marino',
      'VA': 'Vatican City',
      'PL': 'Poland',
      'DE': 'Germany',
      'AT': 'Austria',
      'LI': 'Liechtenstein',
      'ID': 'Indonesia',
      'VN': 'Vietnam',
      'KR': 'South Korea',
      'HU': 'Hungary',
      'NL': 'Netherlands',
      'SR': 'Suriname',
      'HR': 'Croatia',
      'BA': 'Bosnia and Herzegovina',
      'SK': 'Slovakia',
      'LT': 'Lithuania',
      'other': '$code',
    });
    return '$_temp0';
  }
}
