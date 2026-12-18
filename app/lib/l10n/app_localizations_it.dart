// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Oggi';

  @override
  String get tabRosary => 'Rosario';

  @override
  String get tabPrayers => 'Preghiere';

  @override
  String get tabMe => 'Io';

  @override
  String get tabOffering => 'Offerta';

  @override
  String get displayTitle => 'Dimensione del testo';

  @override
  String get displaySample =>
      'Ave, o Maria, piena di grazia, il Signore è con te.';

  @override
  String get decreaseFont => 'Riduci il testo';

  @override
  String get increaseFont => 'Ingrandisci il testo';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeSepia => 'Seppia';

  @override
  String get accentTitle => 'Colore principale';

  @override
  String get accentManto => 'Predefinito';

  @override
  String get accentRosa => 'Rosa';

  @override
  String get accentVerde => 'Verde';

  @override
  String get accentDourado => 'Dorato';

  @override
  String get rosaryOptionsTitle => 'Impostazioni del rosario';

  @override
  String get optOferecimento => 'Offerta iniziale';

  @override
  String get optAbertura => 'Credo e preghiere iniziali';

  @override
  String get optOMeuJesus => 'O Gesù mio (dopo il Gloria)';

  @override
  String get optAgradecimento => 'Ringraziamento';

  @override
  String get optSalveRainha => 'Salve Regina';

  @override
  String get optAppliesNext => 'Vale dal prossimo rosario';

  @override
  String get rosaryToday => 'Rosario di oggi';

  @override
  String get rosaryPray => 'Recita il rosario';

  @override
  String get rosaryContinue => 'Continua il rosario';

  @override
  String get rosaryRestart => 'Ricomincia';

  @override
  String get rosaryOtherTitle => 'Iniziare un altro rosario?';

  @override
  String get rosaryOtherBody =>
      'Sei a metà di un rosario. Se ne inizi un altro, il punto in cui ti eri fermato andrà perso.';

  @override
  String get rosaryOtherConfirm => 'Inizia un altro';

  @override
  String get rosaryRestartTitle => 'Ricominciare dall\'inizio?';

  @override
  String get rosaryRestartBody => 'Il rosario torna al Segno della Croce.';

  @override
  String get cancel => 'Annulla';

  @override
  String get rosaryOthers => 'Altri rosari';

  @override
  String get rosaryFull => 'Rosario completo';

  @override
  String get rosaryMercy => 'Coroncina della Divina Misericordia';

  @override
  String get tapForNext => 'Tocca per la preghiera successiva';

  @override
  String get back => 'Indietro';

  @override
  String get backOnePrayer => 'Torna alla preghiera precedente';

  @override
  String get close => 'Chiudi';

  @override
  String get rosaryDone => 'Rosario concluso';

  @override
  String get rosaryDoneText => 'Che la Madonna interceda per te.';

  @override
  String get backHome => 'Torna all\'inizio';

  @override
  String get prayAgain => 'Prega di nuovo';

  @override
  String get introLabel => 'Preghiere iniziali';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'Gaudioso',
      'luminosos': 'Luminoso',
      'dolorosos': 'Doloroso',
      'other': 'Glorioso',
    });
    return '$nº Mistero $_temp0';
  }

  @override
  String aveOrdinal(int n) {
    return '$nª Ave Maria';
  }

  @override
  String mercyDecade(int n) {
    return '$nª decina';
  }

  @override
  String beadOrdinal(int n) {
    return '$nº grano';
  }

  @override
  String get churchMode => 'Modalità chiesa';

  @override
  String get audioPlay => 'Prega con la voce';

  @override
  String get audioPause => 'Pausa';

  @override
  String get voiceSection => 'Voce';

  @override
  String get audioEnabled => 'Prega con la voce';

  @override
  String get voiceMale => 'Voce maschile (Marco)';

  @override
  String get voiceFemale => 'Voce femminile (Samanta)';

  @override
  String get voicePreview => 'Ascolta';

  @override
  String get speedTitle => 'Velocità della preghiera';

  @override
  String get speedHint => 'A sinistra, più lenta; a destra, più veloce.';

  @override
  String get sleepMusicTitle => 'Musica per dormire';

  @override
  String get sleepMusicHint =>
      'Suona piano sotto la voce, solo nella modalità notte.';

  @override
  String get sleepTrack1 => 'Gymnopédie n. 1 – Satie';

  @override
  String get sleepTrack2 => 'Preludio in Do maggiore – Bach';

  @override
  String get sleepTrack3 => 'Notturno in Mi minore (postumo) – Chopin';

  @override
  String get voicesGenerated => 'Le voci sono generate da computer.';

  @override
  String get widgetToday => 'Oggi';

  @override
  String get creditsVoices =>
      'Voci del rosario: Marco e Samanta, generate con ElevenLabs.';

  @override
  String get modeMenu => 'Modalità del rosario';

  @override
  String get modeNormal => 'Modalità normale';

  @override
  String get modeCar => 'Modalità auto';

  @override
  String get modeSleep => 'Modalità notte';

  @override
  String get rankSolemnity => 'Solennità';

  @override
  String get rankFeast => 'Festa';

  @override
  String get rankMemorial => 'Memoria';

  @override
  String get rankOptional => 'Memoria facoltativa';

  @override
  String get seasonAdvent => 'Avvento';

  @override
  String get seasonChristmas => 'Tempo di Natale';

  @override
  String get seasonOrdinary => 'Tempo Ordinario';

  @override
  String get seasonLent => 'Quaresima';

  @override
  String get seasonTriduum => 'Triduo Pasquale';

  @override
  String get seasonEaster => 'Tempo di Pasqua';

  @override
  String seasonWeek(int n) {
    return '$nª settimana';
  }

  @override
  String sundayCycle(String c) {
    return 'Anno $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Anno $_temp0';
  }

  @override
  String get readingFirst => '1ª lettura';

  @override
  String get readingPsalm => 'Salmo';

  @override
  String get readingSecond => '2ª lettura';

  @override
  String get readingGospel => 'Vangelo';

  @override
  String readingShort(String ref) {
    return 'forma breve: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Memoria facoltativa: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'verde',
      'red': 'rosso',
      'purple': 'viola',
      'rose': 'rosa',
      'other': 'bianco',
    });
    return 'Colore liturgico: $_temp0';
  }

  @override
  String get readOnCnbb => 'Leggi sul sito dei vescovi';

  @override
  String get linkFailed => 'Non è stato possibile aprire il sito.';

  @override
  String get nextDays => 'Prossimi giorni';

  @override
  String get liturgyToday => 'Liturgia di oggi';

  @override
  String get creditsCalendar =>
      'Calendario calcolato con romcal (licenza MIT).';

  @override
  String get creditsReadings =>
      'Riferimenti delle letture verificati con malbq/lectionary e LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Cerca preghiera';

  @override
  String get noPrayerFound => 'Nessuna preghiera trovata.';

  @override
  String get favorites => 'Preferite';

  @override
  String get prayerNotFound => 'Preghiera non trovata.';

  @override
  String addFavorite(String title) {
    return 'Segna $title come preferita';
  }

  @override
  String removeFavorite(String title) {
    return 'Togli $title dalle preferite';
  }

  @override
  String get novenas => 'Novene';

  @override
  String get novenaStart => 'Inizia la novena';

  @override
  String novenaDayOf(int n) {
    return 'Giorno $n di 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'Ho pregato il giorno $n';
  }

  @override
  String get novenaPrayedToday => 'Pregato oggi';

  @override
  String get novenaDone => 'Novena conclusa. Sia lodato Dio!';

  @override
  String novenaStartsOn(String date) {
    return 'Inizia il $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'In corso – giorno $n di 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'In corso – oggi è il giorno $n di 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title – giorno $n di 9';
  }

  @override
  String get novenaPray => 'Prega';

  @override
  String get novenaSwitchTitle => 'Cambiare novena?';

  @override
  String novenaSwitchBody(String title) {
    return 'Stai pregando la $title. Se cambi, si ferma al giorno in cui si trova.';
  }

  @override
  String get novenaSwitch => 'Cambia';

  @override
  String get novenaOpening => 'Per iniziare';

  @override
  String get novenaClosingPrayer => 'Preghiera finale';

  @override
  String get novenaStop => 'Interrompi questa novena';

  @override
  String get novenaStopTitle => 'Interrompere la novena?';

  @override
  String get novenaStopBody =>
      'I progressi dei giorni già pregati verranno cancellati.';

  @override
  String get novenaStopConfirm => 'Interrompi';

  @override
  String get novenaNotFound => 'Novena non trovata.';

  @override
  String get saintOfDay => 'Santo del giorno';

  @override
  String get readMore => 'Leggi tutto';

  @override
  String get readLess => 'Leggi meno';

  @override
  String get reminders => 'Promemoria';

  @override
  String get reminderRosary => 'Ricordami il rosario ogni giorno';

  @override
  String reminderTime(String time) {
    return 'Orario: $time';
  }

  @override
  String get reminderAngelus => 'Angelus a mezzogiorno';

  @override
  String get reminderAngelusHint => 'Nel Tempo di Pasqua, il Regina Caeli.';

  @override
  String get reminderNovena => 'Ricordami la novena in corso';

  @override
  String get reminderNovenaHint => 'Ogni giorno, fino alla fine della novena.';

  @override
  String get reminderNovenaStart => 'Avvisami quando inizia una novena';

  @override
  String get reminderNovenaStartHint =>
      'Alle 9 del primo giorno di ogni novena.';

  @override
  String get remindersOffInPhone =>
      'Le notifiche di Rosario Vivo sono disattivate sul telefono, quindi i promemoria non arriveranno.';

  @override
  String get remindersAllow => 'Consenti le notifiche';

  @override
  String get remindersDenied =>
      'Per ricevere i promemoria, consenti le notifiche di Rosario Vivo nelle impostazioni del telefono.';

  @override
  String get reminderRosaryTitle => 'È l\'ora del rosario';

  @override
  String get reminderRosaryBody => 'Preghiamo il rosario di oggi?';

  @override
  String get reminderAngelusTitle => 'Angelus';

  @override
  String get reminderReginaTitle => 'Regina Caeli';

  @override
  String get reminderAngelusBody => 'Mezzogiorno: un momento con la Madonna.';

  @override
  String get reminderNovenaBody =>
      'È ora di pregare il giorno della tua novena.';

  @override
  String get reminderNovenaStartTitle => 'Oggi inizia una novena';

  @override
  String get notNow => 'Non ora';

  @override
  String get tipTitle => 'Fai un\'offerta';

  @override
  String get tipIntro =>
      'Rosario Vivo è gratuito, senza pubblicità e senza registrazione, per tutti. Se ti aiuta a pregare, puoi aiutarci con un\'offerta, tutte le volte che vuoi.';

  @override
  String get storeUnavailable =>
      'Non è stato possibile contattare lo store in questo momento. Controlla la connessione a internet e riprova.';

  @override
  String get offeringPending => 'Pagamento in verifica. Grazie!';

  @override
  String get offeringInviteTitle => 'Rosario Vivo ti ha aiutato oggi?';

  @override
  String get offeringInviteBody =>
      'È gratuito e senza pubblicità. Un\'offerta aiuta a mantenerlo così.';

  @override
  String get offeringInviteOpen => 'Fai un\'offerta';

  @override
  String get offeringLink => '💛 Fai un\'offerta';

  @override
  String get offeringInviteChristmas =>
      'Buon e Santo Natale! Rosario Vivo ti ha accompagnato quest\'anno?';

  @override
  String get offeringInviteEaster =>
      'Buona Pasqua! Rosario Vivo ti ha aiutato in questa Settimana Santa?';

  @override
  String get offeringInviteAparecida =>
      'Madonna di Loreto, prega per noi! Vuoi aiutare Rosario Vivo?';

  @override
  String get offeringInviteNewYear =>
      'Buon Anno con Maria! Vuoi aiutare Rosario Vivo?';

  @override
  String get offeringInviteNovena =>
      'Novena conclusa! Rosario Vivo ti ha aiutato in questi nove giorni?';

  @override
  String get offeringInviteRosaryDay =>
      'Oggi è la festa della Beata Vergine del Rosario! Vuoi aiutare Rosario Vivo?';

  @override
  String get offeringInviteRosaryMonth =>
      'Ottobre, mese del Rosario! Rosario Vivo ti aiuta a pregare?';

  @override
  String get offeringInviteFatima =>
      'La Madonna di Fatima ha chiesto il rosario ogni giorno. Vuoi aiutare Rosario Vivo?';

  @override
  String get offeringInviteMothersDay =>
      'Buona Festa della Mamma, con la Madre di Dio! Vuoi aiutare Rosario Vivo?';

  @override
  String get offeringInviteMaryMonth =>
      'Maggio, mese di Maria! Rosario Vivo ti aiuta a pregare?';

  @override
  String get offeringInviteImmaculate =>
      'Immacolata Concezione, prega per noi! Vuoi aiutare Rosario Vivo?';

  @override
  String get offeringInvitePentecost =>
      'Vieni, Spirito Santo! Vuoi aiutare Rosario Vivo?';

  @override
  String get offeringInviteAnniversary =>
      'È un anno che preghiamo insieme! Vuoi aiutare Rosario Vivo?';

  @override
  String get offeringInviteFullRosary =>
      'Rosario completo! Che benedizione. Rosario Vivo ti ha aiutato oggi?';

  @override
  String get milestoneDays7 => 'Che benedizione: 7 giorni di rosario! 🙏';

  @override
  String get milestoneDays30 => 'Che benedizione: 30 giorni di rosario! 🙏';

  @override
  String get milestoneRosaries100 => 'Che benedizione: 100 rosari pregati! 🙏';

  @override
  String get shareApp => 'Condividi Rosario Vivo';

  @override
  String shareText(String url) {
    return 'Sto pregando il rosario con Rosario Vivo: rosario con voce, liturgia del giorno e novene, gratis e senza pubblicità. Scaricalo: $url';
  }

  @override
  String get rateApp => 'Valuta l\'app';

  @override
  String get tipThanks => 'Dio ti ricompensi per l\'offerta!';

  @override
  String get reportError => 'Segnala un errore';

  @override
  String get monthCalendarOpen => 'Vedi tutto il mese';

  @override
  String get monthPrevious => 'Mese precedente';

  @override
  String get monthNext => 'Mese successivo';

  @override
  String get lifePlanTitle => 'Piano di Vita';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Questo mese: $n giorni con il rosario',
      one: 'Questo mese: 1 giorno con il rosario',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n giorni di novena',
      one: '1 giorno di novena',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Quando preghi, i giorni compaiono qui.';

  @override
  String get lifePlanMarkRosary => 'rosario';

  @override
  String get lifePlanMarkNovena => 'novena';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get contentError =>
      'Non è stato possibile aprire questo contenuto. Riprova; se continua, chiudi e riapri l\'app.';

  @override
  String get termsOfUse => 'Termini d\'uso';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get reportErrorFallback => 'Scrivi a contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Pubblico dominio';

  @override
  String get sacredArtZoom => 'Ingrandisci il dipinto';

  @override
  String get audioChannelName => 'Rosario in audio';

  @override
  String get remindersChannelName => 'Promemoria di preghiera';

  @override
  String get sleepMusicLicense => 'Musica per dormire';

  @override
  String get reportSubject => 'Rosario Vivo – errore';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get languageAuto => 'Automatica (lingua del telefono)';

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
  String get calendarCountryTitle => 'Paese del calendario';

  @override
  String get calendarAuto => 'Automatico';

  @override
  String get calendarBrazil => 'Brasile';

  @override
  String get calendarRoman => 'Calendario romano generale';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Messico',
      'CO': 'Colombia',
      'AR': 'Argentina',
      'ES': 'Spagna',
      'PE': 'Perù',
      'VE': 'Venezuela',
      'EC': 'Ecuador',
      'CL': 'Cile',
      'GT': 'Guatemala',
      'BO': 'Bolivia',
      'PY': 'Paraguay',
      'DO': 'Repubblica Dominicana',
      'HN': 'Honduras',
      'CR': 'Costa Rica',
      'SV': 'El Salvador',
      'NI': 'Nicaragua',
      'PA': 'Panama',
      'UY': 'Uruguay',
      'PR': 'Porto Rico',
      'GQ': 'Guinea Equatoriale',
      'US': 'Stati Uniti',
      'PT': 'Portogallo',
      'AO': 'Angola',
      'MZ': 'Mozambico',
      'CV': 'Capo Verde',
      'GW': 'Guinea-Bissau',
      'ST': 'São Tomé e Príncipe',
      'TL': 'Timor Est',
      'PH': 'Filippine',
      'NG': 'Nigeria',
      'IN': 'India',
      'UG': 'Uganda',
      'TZ': 'Tanzania',
      'KE': 'Kenya',
      'CA': 'Canada',
      'GB': 'Regno Unito',
      'IE': 'Irlanda',
      'AU': 'Australia',
      'NZ': 'Nuova Zelanda',
      'GH': 'Ghana',
      'ZM': 'Zambia',
      'MW': 'Malawi',
      'ZA': 'Sudafrica',
      'FR': 'Francia',
      'BE': 'Belgio',
      'CH': 'Svizzera',
      'LU': 'Lussemburgo',
      'HT': 'Haiti',
      'CD': 'RD Congo',
      'CM': 'Camerun',
      'CI': 'Costa d’Avorio',
      'MG': 'Madagascar',
      'BI': 'Burundi',
      'RW': 'Ruanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benin',
      'GA': 'Gabon',
      'CG': 'Congo-Brazzaville',
      'IT': 'Italia',
      'SM': 'San Marino',
      'VA': 'Vaticano',
      'PL': 'Polonia',
      'DE': 'Germania',
      'AT': 'Austria',
      'LI': 'Liechtenstein',
      'ID': 'Indonesia',
      'VN': 'Vietnam',
      'KR': 'Corea del Sud',
      'HU': 'Ungheria',
      'NL': 'Paesi Bassi',
      'SR': 'Suriname',
      'HR': 'Croazia',
      'BA': 'Bosnia ed Erzegovina',
      'SK': 'Slovacchia',
      'LT': 'Lituania',
      'other': '$code',
    });
    return '$_temp0';
  }
}
