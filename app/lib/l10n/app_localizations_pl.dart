// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Dziś';

  @override
  String get tabRosary => 'Różaniec';

  @override
  String get tabPrayers => 'Modlitwy';

  @override
  String get tabMe => 'Ja';

  @override
  String get tabOffering => 'Ofiara';

  @override
  String get displayTitle => 'Wielkość liter';

  @override
  String get displaySample => 'Zdrowaś Maryjo, łaski pełna, Pan z Tobą.';

  @override
  String get decreaseFont => 'Zmniejsz litery';

  @override
  String get increaseFont => 'Powiększ litery';

  @override
  String get themeTitle => 'Motyw';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get accentTitle => 'Kolor wyróżnienia';

  @override
  String get accentManto => 'Domyślny';

  @override
  String get accentRosa => 'Różowy';

  @override
  String get accentVerde => 'Zielony';

  @override
  String get accentDourado => 'Złoty';

  @override
  String get rosaryOptionsTitle => 'Ustawienia różańca';

  @override
  String get optOferecimento => 'Ofiarowanie';

  @override
  String get optAbertura => 'Wierzę w Boga i modlitwy początkowe';

  @override
  String get optOMeuJesus => 'O mój Jezu (po Chwała Ojcu)';

  @override
  String get optAgradecimento => 'Podziękowanie';

  @override
  String get optSalveRainha => 'Witaj, Święta Królowo';

  @override
  String get optAppliesNext => 'Obowiązuje od następnego różańca';

  @override
  String get rosaryToday => 'Dzisiejszy różaniec';

  @override
  String get rosaryPray => 'Odmów różaniec';

  @override
  String get rosaryContinue => 'Kontynuuj różaniec';

  @override
  String get rosaryRestart => 'Zacznij od nowa';

  @override
  String get rosaryOtherTitle => 'Zacząć inny różaniec?';

  @override
  String get rosaryOtherBody =>
      'Jesteś w trakcie różańca. Jeśli zaczniesz inny, miejsce, w którym przerwano, zostanie utracone.';

  @override
  String get rosaryOtherConfirm => 'Zacznij inny';

  @override
  String get rosaryRestartTitle => 'Zacząć od początku?';

  @override
  String get rosaryRestartBody => 'Różaniec wraca do Znaku Krzyża.';

  @override
  String get cancel => 'Anuluj';

  @override
  String get rosaryOthers => 'Inne różańce';

  @override
  String get rosaryFull => 'Pełny różaniec';

  @override
  String get rosaryMercy => 'Koronka do Miłosierdzia Bożego';

  @override
  String get tapForNext => 'Dotknij, aby przejść do następnej modlitwy';

  @override
  String get back => 'Wstecz';

  @override
  String get backOnePrayer => 'Wróć o jedną modlitwę';

  @override
  String get close => 'Zamknij';

  @override
  String get rosaryDone => 'Różaniec zakończony';

  @override
  String get rosaryDoneText => 'Niech Matka Boża wstawia się za Tobą.';

  @override
  String get backHome => 'Wróć na początek';

  @override
  String get prayAgain => 'Pomódl się jeszcze raz';

  @override
  String get introLabel => 'Modlitwy początkowe';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'Radosna',
      'luminosos': 'Światła',
      'dolorosos': 'Bolesna',
      'other': 'Chwalebna',
    });
    return '$n. Tajemnica $_temp0';
  }

  @override
  String aveOrdinal(int n) {
    return '$n. Zdrowaś Maryjo';
  }

  @override
  String mercyDecade(int n) {
    return '$n. dziesiątka';
  }

  @override
  String beadOrdinal(int n) {
    return '$n. paciorek';
  }

  @override
  String get churchMode => 'Tryb kościelny';

  @override
  String get audioPlay => 'Módl się z głosem';

  @override
  String get audioPause => 'Wstrzymaj';

  @override
  String get voiceSection => 'Głos';

  @override
  String get audioEnabled => 'Módl się z głosem';

  @override
  String get voiceMale => 'Głos męski (Tomasz)';

  @override
  String get voiceFemale => 'Głos żeński (Anna)';

  @override
  String get voicePreview => 'Posłuchaj';

  @override
  String get speedTitle => 'Tempo modlitwy';

  @override
  String get speedHint => 'W lewo wolniej, w prawo szybciej.';

  @override
  String get sleepMusicTitle => 'Muzyka do snu';

  @override
  String get sleepMusicHint => 'Gra cichutko pod głosem, tylko w trybie snu.';

  @override
  String get sleepTrack1 => 'Gymnopédie nr 1 — Satie';

  @override
  String get sleepTrack2 => 'Preludium C-dur — Bach';

  @override
  String get sleepTrack3 => 'Nokturn e-moll (pośmiertny) — Chopin';

  @override
  String get voicesGenerated => 'Głosy są generowane komputerowo.';

  @override
  String get widgetToday => 'Dziś';

  @override
  String get creditsVoices =>
      'Głosy różańca: Tomasz i Anna, wygenerowane w ElevenLabs.';

  @override
  String get modeMenu => 'Tryby różańca';

  @override
  String get modeNormal => 'Tryb zwykły';

  @override
  String get modeCar => 'Tryb samochodowy';

  @override
  String get modeSleep => 'Tryb snu';

  @override
  String get rankSolemnity => 'Uroczystość';

  @override
  String get rankFeast => 'Święto';

  @override
  String get rankMemorial => 'Wspomnienie obowiązkowe';

  @override
  String get rankOptional => 'Wspomnienie dowolne';

  @override
  String get seasonAdvent => 'Adwent';

  @override
  String get seasonChristmas => 'Okres Bożego Narodzenia';

  @override
  String get seasonOrdinary => 'Okres zwykły';

  @override
  String get seasonLent => 'Wielki Post';

  @override
  String get seasonTriduum => 'Triduum Paschalne';

  @override
  String get seasonEaster => 'Okres Wielkanocny';

  @override
  String seasonWeek(int n) {
    return '$n. tydzień';
  }

  @override
  String sundayCycle(String c) {
    return 'Rok $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Rok $_temp0';
  }

  @override
  String get readingFirst => '1. czytanie';

  @override
  String get readingPsalm => 'Psalm';

  @override
  String get readingSecond => '2. czytanie';

  @override
  String get readingGospel => 'Ewangelia';

  @override
  String readingShort(String ref) {
    return 'forma krótsza: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Wspomnienie dowolne: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'zielony',
      'red': 'czerwony',
      'purple': 'fioletowy',
      'rose': 'różowy',
      'other': 'biały',
    });
    return 'Kolor liturgiczny: $_temp0';
  }

  @override
  String get readOnCnbb => 'Czytaj na stronie episkopatu';

  @override
  String get linkFailed => 'Nie udało się otworzyć strony.';

  @override
  String get nextDays => 'Najbliższe dni';

  @override
  String get liturgyToday => 'Liturgia na dziś';

  @override
  String get creditsCalendar =>
      'Kalendarz obliczany na podstawie romcal (licencja MIT).';

  @override
  String get creditsReadings =>
      'Odnośniki do czytań sprawdzone z malbq/lectionary i LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Szukaj modlitwy';

  @override
  String get noPrayerFound => 'Nie znaleziono modlitwy.';

  @override
  String get favorites => 'Ulubione';

  @override
  String get prayerNotFound => 'Nie znaleziono modlitwy.';

  @override
  String addFavorite(String title) {
    return 'Dodaj $title do ulubionych';
  }

  @override
  String removeFavorite(String title) {
    return 'Usuń $title z ulubionych';
  }

  @override
  String get novenas => 'Nowenny';

  @override
  String get novenaStart => 'Rozpocznij nowennę';

  @override
  String novenaDayOf(int n) {
    return 'Dzień $n z 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'Dzień $n odmówiony';
  }

  @override
  String get novenaPrayedToday => 'Odmówiona dzisiaj';

  @override
  String get novenaDone => 'Nowenna zakończona. Bogu niech będą dzięki!';

  @override
  String novenaStartsOn(String date) {
    return 'Zaczyna się $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'W toku · dzień $n z 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'W toku · dziś jest dzień $n z 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · dzień $n z 9';
  }

  @override
  String get novenaPray => 'Odmów';

  @override
  String get novenaSwitchTitle => 'Zmienić nowennę?';

  @override
  String novenaSwitchBody(String title) {
    return 'Odmawiasz teraz nowennę: $title. Jeśli ją zmienisz, zatrzyma się na dniu, na którym jesteś.';
  }

  @override
  String get novenaSwitch => 'Zmień';

  @override
  String get novenaOpening => 'Na początek';

  @override
  String get novenaClosingPrayer => 'Modlitwa na zakończenie';

  @override
  String get novenaStop => 'Zatrzymaj tę nowennę';

  @override
  String get novenaStopTitle => 'Zatrzymać nowennę?';

  @override
  String get novenaStopBody => 'Postęp odmówionych dni zostanie usunięty.';

  @override
  String get novenaStopConfirm => 'Zatrzymaj';

  @override
  String get novenaNotFound => 'Nie znaleziono nowenny.';

  @override
  String get saintOfDay => 'Święty dnia';

  @override
  String get readMore => 'Czytaj więcej';

  @override
  String get readLess => 'Czytaj mniej';

  @override
  String get reminders => 'Przypomnienia';

  @override
  String get reminderRosary => 'Przypominaj o różańcu codziennie';

  @override
  String reminderTime(String time) {
    return 'Godzina: $time';
  }

  @override
  String get reminderAngelus => 'Anioł Pański w południe';

  @override
  String get reminderAngelusHint => 'W okresie wielkanocnym Regina caeli.';

  @override
  String get reminderNovena => 'Przypominaj o trwającej nowennie';

  @override
  String get reminderNovenaHint => 'Codziennie, aż do końca nowenny.';

  @override
  String get reminderNovenaStart => 'Powiadom, gdy zacznie się nowenna';

  @override
  String get reminderNovenaStartHint =>
      'O 9:00 w pierwszym dniu każdej nowenny.';

  @override
  String get remindersOffInPhone =>
      'Powiadomienia Rosario Vivo są wyłączone w telefonie, więc przypomnienia nie dotrą.';

  @override
  String get remindersAllow => 'Zezwól na powiadomienia';

  @override
  String get remindersDenied =>
      'Aby otrzymywać przypomnienia, zezwól na powiadomienia Rosario Vivo w ustawieniach telefonu.';

  @override
  String get reminderRosaryTitle => 'Czas na różaniec';

  @override
  String get reminderRosaryBody => 'Odmówimy dziś różaniec?';

  @override
  String get reminderAngelusTitle => 'Anioł Pański';

  @override
  String get reminderReginaTitle => 'Regina caeli';

  @override
  String get reminderAngelusBody => 'Południe: chwila z Matką Bożą.';

  @override
  String get reminderNovenaBody => 'Czas na dzień Twojej nowenny.';

  @override
  String get reminderNovenaStartTitle => 'Dziś zaczyna się nowenna';

  @override
  String get notNow => 'Nie teraz';

  @override
  String get tipTitle => 'Złóż ofiarę';

  @override
  String get tipIntro =>
      'Rosario Vivo jest bezpłatny, bez reklam i bez rejestracji, dla wszystkich. Jeśli pomaga Ci się modlić, możesz wesprzeć go ofiarą, tyle razy, ile zechcesz.';

  @override
  String get storeUnavailable =>
      'Nie udało się teraz połączyć ze sklepem. Sprawdź internet i spróbuj ponownie.';

  @override
  String get offeringPending => 'Płatność jest sprawdzana. Dziękujemy!';

  @override
  String get offeringInviteTitle => 'Czy Rosario Vivo pomógł Ci dzisiaj?';

  @override
  String get offeringInviteBody =>
      'Jest bezpłatny i bez reklam. Ofiara pomaga go takim zachować.';

  @override
  String get offeringInviteOpen => 'Złóż ofiarę';

  @override
  String get offeringLink => '💛 Złóż ofiarę';

  @override
  String get offeringInviteChristmas =>
      'Błogosławionych Świąt Bożego Narodzenia! Czy Rosario Vivo towarzyszył Ci w tym roku?';

  @override
  String get offeringInviteEaster =>
      'Wesołego Alleluja! Czy Rosario Vivo pomógł Ci w tym Wielkim Tygodniu?';

  @override
  String get offeringInviteAparecida =>
      'Matko Boża Częstochowska, módl się za nami! Chcesz wesprzeć Rosario Vivo?';

  @override
  String get offeringInviteNewYear =>
      'Szczęśliwego Nowego Roku z Maryją! Chcesz wesprzeć Rosario Vivo?';

  @override
  String get offeringInviteNovena =>
      'Nowenna zakończona! Czy Rosario Vivo pomógł Ci przez te dziewięć dni?';

  @override
  String get offeringInviteRosaryDay =>
      'Dziś święto Matki Bożej Różańcowej! Chcesz wesprzeć Rosario Vivo?';

  @override
  String get offeringInviteRosaryMonth =>
      'Październik, miesiąc różańca! Czy Rosario Vivo pomaga Ci się modlić?';

  @override
  String get offeringInviteFatima =>
      'Matka Boża Fatimska prosiła o różaniec każdego dnia. Chcesz wesprzeć Rosario Vivo?';

  @override
  String get offeringInviteMothersDay =>
      'Z Maryją, Matką Bożą i naszą Matką! Chcesz wesprzeć Rosario Vivo?';

  @override
  String get offeringInviteMaryMonth =>
      'Maj, miesiąc Maryi! Czy Rosario Vivo pomaga Ci się modlić?';

  @override
  String get offeringInviteImmaculate =>
      'Niepokalane Poczęcie, módl się za nami! Chcesz wesprzeć Rosario Vivo?';

  @override
  String get offeringInvitePentecost =>
      'Przyjdź, Duchu Święty! Chcesz wesprzeć Rosario Vivo?';

  @override
  String get offeringInviteAnniversary =>
      'Modlimy się razem już od roku! Chcesz wesprzeć Rosario Vivo?';

  @override
  String get offeringInviteFullRosary =>
      'Pełny różaniec! Cóż za błogosławieństwo. Czy Rosario Vivo pomógł Ci dzisiaj?';

  @override
  String get milestoneDays7 => 'Cóż za błogosławieństwo: 7 dni z różańcem! 🙏';

  @override
  String get milestoneDays30 =>
      'Cóż za błogosławieństwo: 30 dni z różańcem! 🙏';

  @override
  String get milestoneRosaries100 =>
      'Cóż za błogosławieństwo: 100 odmówionych różańców! 🙏';

  @override
  String get shareApp => 'Poleć Rosario Vivo';

  @override
  String shareText(String url) {
    return 'Modlę się na różańcu z Rosario Vivo: różaniec z głosem, liturgia dnia i nowenny, bezpłatnie i bez reklam. Pobierz: $url';
  }

  @override
  String get rateApp => 'Oceń aplikację';

  @override
  String get tipThanks => 'Bóg zapłać za ofiarę!';

  @override
  String get reportError => 'Zgłoś błąd';

  @override
  String get monthCalendarOpen => 'Zobacz cały miesiąc';

  @override
  String get monthPrevious => 'Poprzedni miesiąc';

  @override
  String get monthNext => 'Następny miesiąc';

  @override
  String get lifePlanTitle => 'Plan życia';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'W tym miesiącu: $n dnia z różańcem',
      many: 'W tym miesiącu: $n dni z różańcem',
      few: 'W tym miesiącu: $n dni z różańcem',
      one: 'W tym miesiącu: 1 dzień z różańcem',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dnia nowenny',
      many: '$n dni nowenny',
      few: '$n dni nowenny',
      one: '1 dzień nowenny',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Gdy się pomodlisz, dni pojawią się tutaj.';

  @override
  String get lifePlanMarkRosary => 'różaniec';

  @override
  String get lifePlanMarkNovena => 'nowenna';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get contentError =>
      'Nie udało się otworzyć tej treści. Spróbuj ponownie; jeśli to się powtarza, zamknij i otwórz aplikację.';

  @override
  String get termsOfUse => 'Regulamin';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get reportErrorFallback => 'Napisz na contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Domena publiczna';

  @override
  String get sacredArtZoom => 'Powiększ obraz';

  @override
  String get audioChannelName => 'Różaniec audio';

  @override
  String get remindersChannelName => 'Przypomnienia o modlitwie';

  @override
  String get sleepMusicLicense => 'Muzyka do snu';

  @override
  String get reportSubject => 'Rosario Vivo – błąd';

  @override
  String get languageTitle => 'Język';

  @override
  String get languageAuto => 'Automatycznie (język telefonu)';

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
  String get calendarCountryTitle => 'Kraj kalendarza';

  @override
  String get calendarAuto => 'Automatycznie';

  @override
  String get calendarBrazil => 'Brazylia';

  @override
  String get calendarRoman => 'Powszechny kalendarz rzymski';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Meksyk',
      'CO': 'Kolumbia',
      'AR': 'Argentyna',
      'ES': 'Hiszpania',
      'PE': 'Peru',
      'VE': 'Wenezuela',
      'EC': 'Ekwador',
      'CL': 'Chile',
      'GT': 'Gwatemala',
      'BO': 'Boliwia',
      'PY': 'Paragwaj',
      'DO': 'Dominikana',
      'HN': 'Honduras',
      'CR': 'Kostaryka',
      'SV': 'Salwador',
      'NI': 'Nikaragua',
      'PA': 'Panama',
      'UY': 'Urugwaj',
      'PR': 'Portoryko',
      'GQ': 'Gwinea Równikowa',
      'US': 'Stany Zjednoczone',
      'PT': 'Portugalia',
      'AO': 'Angola',
      'MZ': 'Mozambik',
      'CV': 'Republika Zielonego Przylądka',
      'GW': 'Gwinea Bissau',
      'ST': 'Wyspy Świętego Tomasza i Książęca',
      'TL': 'Timor Wschodni',
      'PH': 'Filipiny',
      'NG': 'Nigeria',
      'IN': 'Indie',
      'UG': 'Uganda',
      'TZ': 'Tanzania',
      'KE': 'Kenia',
      'CA': 'Kanada',
      'GB': 'Wielka Brytania',
      'IE': 'Irlandia',
      'AU': 'Australia',
      'NZ': 'Nowa Zelandia',
      'GH': 'Ghana',
      'ZM': 'Zambia',
      'MW': 'Malawi',
      'ZA': 'Republika Południowej Afryki',
      'FR': 'Francja',
      'BE': 'Belgia',
      'CH': 'Szwajcaria',
      'LU': 'Luksemburg',
      'HT': 'Haiti',
      'CD': 'Demokratyczna Republika Konga',
      'CM': 'Kamerun',
      'CI': 'Wybrzeże Kości Słoniowej',
      'MG': 'Madagaskar',
      'BI': 'Burundi',
      'RW': 'Rwanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benin',
      'GA': 'Gabon',
      'CG': 'Kongo',
      'IT': 'Włochy',
      'SM': 'San Marino',
      'VA': 'Watykan',
      'PL': 'Polska',
      'DE': 'Niemcy',
      'AT': 'Austria',
      'LI': 'Liechtenstein',
      'ID': 'Indonezja',
      'VN': 'Wietnam',
      'KR': 'Korea Południowa',
      'HU': 'Węgry',
      'NL': 'Holandia',
      'SR': 'Surinam',
      'HR': 'Chorwacja',
      'BA': 'Bośnia i Hercegowina',
      'SK': 'Słowacja',
      'LT': 'Litwa',
      'other': '$code',
    });
    return '$_temp0';
  }
}
