// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Heute';

  @override
  String get tabRosary => 'Rosenkranz';

  @override
  String get tabPrayers => 'Gebete';

  @override
  String get tabMe => 'Ich';

  @override
  String get tabOffering => 'Spende';

  @override
  String get displayTitle => 'Schriftgröße';

  @override
  String get displaySample =>
      'Gegrüßet seist du, Maria, voll der Gnade, der Herr ist mit dir.';

  @override
  String get decreaseFont => 'Schrift verkleinern';

  @override
  String get increaseFont => 'Schrift vergrößern';

  @override
  String get themeTitle => 'Design';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get accentTitle => 'Akzentfarbe';

  @override
  String get accentManto => 'Standard';

  @override
  String get accentRosa => 'Rosa';

  @override
  String get accentVerde => 'Grün';

  @override
  String get accentDourado => 'Gold';

  @override
  String get rosaryOptionsTitle => 'Einstellungen zum Rosenkranz';

  @override
  String get optOferecimento => 'Aufopferung';

  @override
  String get optAbertura => 'Glaubensbekenntnis und Eröffnungsgebete';

  @override
  String get optOMeuJesus => 'O mein Jesus (nach dem Ehre sei dem Vater)';

  @override
  String get optAgradecimento => 'Danksagung';

  @override
  String get optSalveRainha => 'Salve Regina';

  @override
  String get optAppliesNext => 'Gilt ab dem nächsten Rosenkranz';

  @override
  String get rosaryToday => 'Rosenkranz von heute';

  @override
  String get rosaryPray => 'Rosenkranz beten';

  @override
  String get rosaryContinue => 'Rosenkranz fortsetzen';

  @override
  String get rosaryRestart => 'Neu beginnen';

  @override
  String get rosaryOtherTitle => 'Einen anderen Rosenkranz beginnen?';

  @override
  String get rosaryOtherBody =>
      'Du bist mitten in einem Rosenkranz. Wenn du einen anderen beginnst, geht die Stelle verloren, an der du aufgehört hast.';

  @override
  String get rosaryOtherConfirm => 'Anderen beginnen';

  @override
  String get rosaryRestartTitle => 'Von vorn beginnen?';

  @override
  String get rosaryRestartBody =>
      'Der Rosenkranz beginnt wieder beim Kreuzzeichen.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get rosaryOthers => 'Weitere Rosenkränze';

  @override
  String get rosaryFull => 'Ganzer Rosenkranz';

  @override
  String get rosaryMercy => 'Rosenkranz der Barmherzigkeit';

  @override
  String get tapForNext => 'Tippe für das nächste Gebet';

  @override
  String get back => 'Zurück';

  @override
  String get backOnePrayer => 'Ein Gebet zurück';

  @override
  String get close => 'Schließen';

  @override
  String get rosaryDone => 'Rosenkranz beendet';

  @override
  String get rosaryDoneText =>
      'Möge Unsere Liebe Frau für dich Fürsprache einlegen.';

  @override
  String get backHome => 'Zum Anfang';

  @override
  String get prayAgain => 'Noch einmal beten';

  @override
  String get introLabel => 'Eröffnungsgebete';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'freudenreiches',
      'luminosos': 'lichtreiches',
      'dolorosos': 'schmerzhaftes',
      'other': 'glorreiches',
    });
    return '$n. $_temp0 Geheimnis';
  }

  @override
  String aveOrdinal(int n) {
    return '$n. Ave Maria';
  }

  @override
  String mercyDecade(int n) {
    return '$n. Gesätz';
  }

  @override
  String beadOrdinal(int n) {
    return '$n. Perle';
  }

  @override
  String get churchMode => 'Kirchenmodus';

  @override
  String get audioPlay => 'Mit Stimme beten';

  @override
  String get audioPause => 'Pause';

  @override
  String get voiceSection => 'Stimme';

  @override
  String get audioEnabled => 'Mit Stimme beten';

  @override
  String get voiceMale => 'Männliche Stimme (Kian)';

  @override
  String get voiceFemale => 'Weibliche Stimme (Kerstin)';

  @override
  String get voicePreview => 'Anhören';

  @override
  String get speedTitle => 'Gebetstempo';

  @override
  String get speedHint => 'Nach links langsamer, nach rechts schneller.';

  @override
  String get sleepMusicTitle => 'Musik zum Einschlafen';

  @override
  String get sleepMusicHint =>
      'Spielt leise unter der Stimme, nur im Schlafmodus.';

  @override
  String get sleepTrack1 => 'Gymnopédie Nr. 1 — Satie';

  @override
  String get sleepTrack2 => 'Präludium in C-Dur — Bach';

  @override
  String get sleepTrack3 => 'Nocturne in e-Moll (posthum) — Chopin';

  @override
  String get voicesGenerated => 'Die Stimmen werden vom Computer erzeugt.';

  @override
  String get widgetToday => 'Heute';

  @override
  String get creditsVoices =>
      'Stimmen des Rosenkranzes: Kian und Kerstin, erzeugt mit ElevenLabs.';

  @override
  String get modeMenu => 'Modi des Rosenkranzes';

  @override
  String get modeNormal => 'Normalmodus';

  @override
  String get modeCar => 'Automodus';

  @override
  String get modeSleep => 'Schlafmodus';

  @override
  String get rankSolemnity => 'Hochfest';

  @override
  String get rankFeast => 'Fest';

  @override
  String get rankMemorial => 'Gedenktag';

  @override
  String get rankOptional => 'Nicht gebotener Gedenktag';

  @override
  String get seasonAdvent => 'Advent';

  @override
  String get seasonChristmas => 'Weihnachtszeit';

  @override
  String get seasonOrdinary => 'Zeit im Jahreskreis';

  @override
  String get seasonLent => 'Österliche Bußzeit';

  @override
  String get seasonTriduum => 'Österliches Triduum';

  @override
  String get seasonEaster => 'Osterzeit';

  @override
  String seasonWeek(int n) {
    return '$n. Woche';
  }

  @override
  String sundayCycle(String c) {
    return 'Lesejahr $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Lesejahr $_temp0';
  }

  @override
  String get readingFirst => '1. Lesung';

  @override
  String get readingPsalm => 'Antwortpsalm';

  @override
  String get readingSecond => '2. Lesung';

  @override
  String get readingGospel => 'Evangelium';

  @override
  String readingShort(String ref) {
    return 'Kurzfassung: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Nicht gebotener Gedenktag: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'grün',
      'red': 'rot',
      'purple': 'violett',
      'rose': 'rosa',
      'other': 'weiß',
    });
    return 'Liturgische Farbe: $_temp0';
  }

  @override
  String get readOnCnbb => 'Das Tagesevangelium lesen';

  @override
  String get linkFailed => 'Die Website konnte nicht geöffnet werden.';

  @override
  String get nextDays => 'Nächste Tage';

  @override
  String get liturgyToday => 'Liturgie von heute';

  @override
  String get creditsCalendar =>
      'Kalender berechnet auf Grundlage von romcal (MIT-Lizenz).';

  @override
  String get creditsReadings =>
      'Lesungsangaben abgeglichen mit malbq/lectionary und LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Gebet suchen';

  @override
  String get noPrayerFound => 'Kein Gebet gefunden.';

  @override
  String get favorites => 'Favoriten';

  @override
  String get prayerNotFound => 'Gebet nicht gefunden.';

  @override
  String addFavorite(String title) {
    return '$title als Favorit markieren';
  }

  @override
  String removeFavorite(String title) {
    return '$title aus den Favoriten entfernen';
  }

  @override
  String get novenas => 'Novenen';

  @override
  String get novenaStart => 'Novene beginnen';

  @override
  String novenaDayOf(int n) {
    return 'Tag $n von 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'Tag $n gebetet';
  }

  @override
  String get novenaPrayedToday => 'Heute gebetet';

  @override
  String get novenaDone => 'Novene abgeschlossen. Gott sei Dank!';

  @override
  String novenaStartsOn(String date) {
    return 'Beginnt am $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'Läuft · Tag $n von 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'Läuft · heute ist Tag $n von 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · Tag $n von 9';
  }

  @override
  String get novenaPray => 'Beten';

  @override
  String get novenaSwitchTitle => 'Novene wechseln?';

  @override
  String novenaSwitchBody(String title) {
    return 'Du betest gerade: $title. Wenn du wechselst, hält sie an dem Tag an, an dem sie steht.';
  }

  @override
  String get novenaSwitch => 'Wechseln';

  @override
  String get novenaOpening => 'Zum Beginn';

  @override
  String get novenaClosingPrayer => 'Schlussgebet';

  @override
  String get novenaStop => 'Diese Novene beenden';

  @override
  String get novenaStopTitle => 'Novene beenden?';

  @override
  String get novenaStopBody =>
      'Der Fortschritt der bereits gebeteten Tage wird gelöscht.';

  @override
  String get novenaStopConfirm => 'Beenden';

  @override
  String get novenaNotFound => 'Novene nicht gefunden.';

  @override
  String get saintOfDay => 'Heilige des Tages';

  @override
  String get readMore => 'Mehr lesen';

  @override
  String get readLess => 'Weniger lesen';

  @override
  String get reminders => 'Erinnerungen';

  @override
  String get reminderRosary => 'Täglich an den Rosenkranz erinnern';

  @override
  String reminderTime(String time) {
    return 'Uhrzeit: $time';
  }

  @override
  String get reminderAngelus => 'Engel des Herrn am Mittag';

  @override
  String get reminderAngelusHint => 'In der Osterzeit das Regina caeli.';

  @override
  String get reminderNovena => 'An die laufende Novene erinnern';

  @override
  String get reminderNovenaHint => 'Jeden Tag, bis die Novene beendet ist.';

  @override
  String get reminderNovenaStart => 'Benachrichtigen, wenn eine Novene beginnt';

  @override
  String get reminderNovenaStartHint => 'Um 9 Uhr am ersten Tag jeder Novene.';

  @override
  String get remindersOffInPhone =>
      'Die Benachrichtigungen von Rosario Vivo sind auf dem Handy ausgeschaltet, deshalb kommen die Erinnerungen nicht an.';

  @override
  String get remindersAllow => 'Benachrichtigungen erlauben';

  @override
  String get remindersDenied =>
      'Um Erinnerungen zu erhalten, erlaube die Benachrichtigungen von Rosario Vivo in den Einstellungen deines Handys.';

  @override
  String get reminderRosaryTitle => 'Zeit für den Rosenkranz';

  @override
  String get reminderRosaryBody => 'Wollen wir den heutigen Rosenkranz beten?';

  @override
  String get reminderAngelusTitle => 'Engel des Herrn';

  @override
  String get reminderReginaTitle => 'Regina caeli';

  @override
  String get reminderAngelusBody => 'Mittag: ein Augenblick mit Maria.';

  @override
  String get reminderNovenaBody => 'Zeit, den Tag deiner Novene zu beten.';

  @override
  String get reminderNovenaStartTitle => 'Heute beginnt eine Novene';

  @override
  String get notNow => 'Jetzt nicht';

  @override
  String get tipTitle => 'Eine Spende geben';

  @override
  String get tipIntro =>
      'Rosario Vivo ist kostenlos, ohne Werbung und ohne Anmeldung, für alle. Wenn die App dir beim Beten hilft, kannst du mit einer Spende helfen, so oft du möchtest.';

  @override
  String get storeUnavailable =>
      'Der Store ist im Moment nicht erreichbar. Prüfe deine Internetverbindung und versuche es noch einmal.';

  @override
  String get offeringPending => 'Zahlung wird geprüft. Danke!';

  @override
  String get offeringInviteTitle => 'Hat dir Rosario Vivo heute geholfen?';

  @override
  String get offeringInviteBody =>
      'Die App ist kostenlos und ohne Werbung. Eine Spende hilft, dass das so bleibt.';

  @override
  String get offeringInviteOpen => 'Eine Spende geben';

  @override
  String get offeringLink => '💛 Eine Spende geben';

  @override
  String get offeringInviteChristmas =>
      'Frohe und gesegnete Weihnachten! Hat Rosario Vivo dich in diesem Jahr begleitet?';

  @override
  String get offeringInviteEaster =>
      'Frohe Ostern! Hat Rosario Vivo dir in dieser Karwoche geholfen?';

  @override
  String get offeringInviteAparecida =>
      'Heute ist Mariä Himmelfahrt. Muttergottes von Altötting, bitte für uns! Möchtest du Rosario Vivo helfen?';

  @override
  String get offeringInviteNewYear =>
      'Ein gesegnetes neues Jahr mit Maria! Möchtest du Rosario Vivo helfen?';

  @override
  String get offeringInviteNovena =>
      'Novene abgeschlossen! Hat dir Rosario Vivo in diesen neun Tagen geholfen?';

  @override
  String get offeringInviteRosaryDay =>
      'Heute ist das Fest Unserer Lieben Frau vom Rosenkranz! Möchtest du Rosario Vivo helfen?';

  @override
  String get offeringInviteRosaryMonth =>
      'Oktober, der Rosenkranzmonat! Hilft dir Rosario Vivo beim Beten?';

  @override
  String get offeringInviteFatima =>
      'Unsere Liebe Frau von Fatima hat darum gebeten, jeden Tag den Rosenkranz zu beten. Möchtest du Rosario Vivo helfen?';

  @override
  String get offeringInviteMothersDay =>
      'Alles Gute zum Muttertag, mit der Mutter Gottes! Möchtest du Rosario Vivo helfen?';

  @override
  String get offeringInviteMaryMonth =>
      'Mai, der Marienmonat! Hilft dir Rosario Vivo beim Beten?';

  @override
  String get offeringInviteImmaculate =>
      'Maria, ohne Sünde empfangen, bitte für uns! Möchtest du Rosario Vivo helfen?';

  @override
  String get offeringInvitePentecost =>
      'Komm, Heiliger Geist! Möchtest du Rosario Vivo helfen?';

  @override
  String get offeringInviteAnniversary =>
      'Seit einem Jahr beten wir gemeinsam! Möchtest du Rosario Vivo helfen?';

  @override
  String get offeringInviteFullRosary =>
      'Ganzer Rosenkranz! Welch ein Segen. Hat dir Rosario Vivo heute geholfen?';

  @override
  String get milestoneDays7 => 'Welch ein Segen: 7 Tage Rosenkranz gebetet! 🙏';

  @override
  String get milestoneDays30 =>
      'Welch ein Segen: 30 Tage Rosenkranz gebetet! 🙏';

  @override
  String get milestoneRosaries100 =>
      'Welch ein Segen: 100 Rosenkränze gebetet! 🙏';

  @override
  String get shareApp => 'Rosario Vivo teilen';

  @override
  String shareText(String url) {
    return 'Ich bete den Rosenkranz mit Rosario Vivo: Rosenkranz mit Stimme, Liturgie des Tages und Novenen, kostenlos und ohne Werbung. Hier herunterladen: $url';
  }

  @override
  String get rateApp => 'App bewerten';

  @override
  String get tipThanks => 'Vergelt\'s Gott für deine Spende!';

  @override
  String get reportError => 'Einen Fehler melden';

  @override
  String get monthCalendarOpen => 'Ganzen Monat ansehen';

  @override
  String get monthPrevious => 'Vorheriger Monat';

  @override
  String get monthNext => 'Nächster Monat';

  @override
  String get lifePlanTitle => 'Lebensplan';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In diesem Monat: $n Tage mit Rosenkranz',
      one: 'In diesem Monat: 1 Tag mit Rosenkranz',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tage Novene',
      one: '1 Tag Novene',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Wenn du betest, erscheinen die Tage hier.';

  @override
  String get lifePlanMarkRosary => 'Rosenkranz';

  @override
  String get lifePlanMarkNovena => 'Novene';

  @override
  String get tryAgain => 'Noch einmal versuchen';

  @override
  String get contentError =>
      'Dieser Inhalt konnte nicht geöffnet werden. Versuche es noch einmal; wenn es weiter nicht klappt, schließe die App und öffne sie neu.';

  @override
  String get termsOfUse => 'Nutzungsbedingungen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get reportErrorFallback => 'Schreibe an contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Gemeinfrei';

  @override
  String get sacredArtZoom => 'Gemälde vergrößern';

  @override
  String get audioChannelName => 'Rosenkranz als Audio';

  @override
  String get remindersChannelName => 'Gebetserinnerungen';

  @override
  String get sleepMusicLicense => 'Musik zum Einschlafen';

  @override
  String get reportSubject => 'Rosario Vivo – Fehler';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageAuto => 'Automatisch (Sprache des Handys)';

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
  String get calendarCountryTitle => 'Land des Kalenders';

  @override
  String get calendarAuto => 'Automatisch';

  @override
  String get calendarBrazil => 'Brasilien';

  @override
  String get calendarRoman => 'Allgemeiner Römischer Kalender';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Mexiko',
      'CO': 'Kolumbien',
      'AR': 'Argentinien',
      'ES': 'Spanien',
      'PE': 'Peru',
      'VE': 'Venezuela',
      'EC': 'Ecuador',
      'CL': 'Chile',
      'GT': 'Guatemala',
      'BO': 'Bolivien',
      'PY': 'Paraguay',
      'DO': 'Dominikanische Republik',
      'HN': 'Honduras',
      'CR': 'Costa Rica',
      'SV': 'El Salvador',
      'NI': 'Nicaragua',
      'PA': 'Panama',
      'UY': 'Uruguay',
      'PR': 'Puerto Rico',
      'GQ': 'Äquatorialguinea',
      'US': 'Vereinigte Staaten',
      'PT': 'Portugal',
      'AO': 'Angola',
      'MZ': 'Mosambik',
      'CV': 'Kap Verde',
      'GW': 'Guinea-Bissau',
      'ST': 'São Tomé und Príncipe',
      'TL': 'Timor-Leste',
      'PH': 'Philippinen',
      'NG': 'Nigeria',
      'IN': 'Indien',
      'UG': 'Uganda',
      'TZ': 'Tansania',
      'KE': 'Kenia',
      'CA': 'Kanada',
      'GB': 'Vereinigtes Königreich',
      'IE': 'Irland',
      'AU': 'Australien',
      'NZ': 'Neuseeland',
      'GH': 'Ghana',
      'ZM': 'Sambia',
      'MW': 'Malawi',
      'ZA': 'Südafrika',
      'FR': 'Frankreich',
      'BE': 'Belgien',
      'CH': 'Schweiz',
      'LU': 'Luxemburg',
      'HT': 'Haiti',
      'CD': 'DR Kongo',
      'CM': 'Kamerun',
      'CI': 'Elfenbeinküste',
      'MG': 'Madagaskar',
      'BI': 'Burundi',
      'RW': 'Ruanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benin',
      'GA': 'Gabun',
      'CG': 'Kongo-Brazzaville',
      'IT': 'Italien',
      'SM': 'San Marino',
      'VA': 'Vatikan',
      'PL': 'Polen',
      'DE': 'Deutschland',
      'AT': 'Österreich',
      'LI': 'Liechtenstein',
      'ID': 'Indonesien',
      'VN': 'Vietnam',
      'KR': 'Südkorea',
      'HU': 'Ungarn',
      'NL': 'Niederlande',
      'SR': 'Suriname',
      'HR': 'Kroatien',
      'BA': 'Bosnien und Herzegowina',
      'SK': 'Slowakei',
      'LT': 'Litauen',
      'other': '$code',
    });
    return '$_temp0';
  }
}
