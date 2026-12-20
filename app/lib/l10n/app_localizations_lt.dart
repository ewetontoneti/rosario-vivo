// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Šiandien';

  @override
  String get tabRosary => 'Rožinis';

  @override
  String get tabPrayers => 'Maldos';

  @override
  String get tabMe => 'Aš';

  @override
  String get tabOffering => 'Auka';

  @override
  String get displayTitle => 'Raidžių dydis';

  @override
  String get displaySample =>
      'Sveika, Marija, malonės pilnoji! Viešpats su tavimi.';

  @override
  String get decreaseFont => 'Sumažinti raides';

  @override
  String get increaseFont => 'Padidinti raides';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Šviesi';

  @override
  String get themeDark => 'Tamsi';

  @override
  String get themeSepia => 'Sepija';

  @override
  String get accentTitle => 'Akcento spalva';

  @override
  String get accentManto => 'Numatytoji';

  @override
  String get accentRosa => 'Rožinė';

  @override
  String get accentVerde => 'Žalia';

  @override
  String get accentDourado => 'Auksinė';

  @override
  String get rosaryOptionsTitle => 'Rožinio nustatymai';

  @override
  String get optOferecimento => 'Pradžios aukojimas';

  @override
  String get optAbertura => 'Tikėjimo išpažinimas ir pradžios maldos';

  @override
  String get optOMeuJesus => '„O mano Jėzau“ (po „Garbė Dievui“)';

  @override
  String get optAgradecimento => 'Padėka';

  @override
  String get optSalveRainha => 'Sveika, Karaliene';

  @override
  String get optAppliesNext => 'Galios nuo kito rožinio';

  @override
  String get rosaryToday => 'Šiandienos rožinis';

  @override
  String get rosaryPray => 'Melstis rožinį';

  @override
  String get rosaryContinue => 'Tęsti rožinį';

  @override
  String get rosaryRestart => 'Pradėti iš naujo';

  @override
  String get rosaryOtherTitle => 'Pradėti kitą rožinį?';

  @override
  String get rosaryOtherBody =>
      'Jūs dar nebaigėte rožinio. Pradėję kitą, prarasite vietą, kurioje sustojote.';

  @override
  String get rosaryOtherConfirm => 'Pradėti kitą';

  @override
  String get rosaryRestartTitle => 'Pradėti iš pradžių?';

  @override
  String get rosaryRestartBody => 'Rožinis grįš prie Kryžiaus ženklo.';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get rosaryOthers => 'Kiti rožiniai';

  @override
  String get rosaryFull => 'Visas rožinis';

  @override
  String get rosaryMercy => 'Dievo Gailestingumo vainikėlis';

  @override
  String get tapForNext => 'Palieskite – kita malda';

  @override
  String get back => 'Atgal';

  @override
  String get backOnePrayer => 'Grįžti viena malda atgal';

  @override
  String get close => 'Uždaryti';

  @override
  String get rosaryDone => 'Rožinis baigtas';

  @override
  String get rosaryDoneText => 'Tegul Švč. Mergelė Marija jus užtaria.';

  @override
  String get backHome => 'Grįžti į pradžią';

  @override
  String get prayAgain => 'Melstis dar kartą';

  @override
  String get introLabel => 'Pradžios maldos';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '1': 'Pirmasis',
      '2': 'Antrasis',
      '3': 'Trečiasis',
      '4': 'Ketvirtasis',
      'other': 'Penktasis',
    });
    String _temp1 = intl.Intl.selectLogic(set, {
      'gozosos': 'džiaugsmo',
      'luminosos': 'šviesos',
      'dolorosos': 'kančios',
      'other': 'garbės',
    });
    return '$_temp0 $_temp1 slėpinys';
  }

  @override
  String aveOrdinal(int n) {
    return '$n-oji „Sveika, Marija“';
  }

  @override
  String mercyDecade(int n) {
    return '$n-oji dešimtis';
  }

  @override
  String beadOrdinal(int n) {
    return '$n-asis karoliukas';
  }

  @override
  String get churchMode => 'Bažnyčios režimas';

  @override
  String get audioPlay => 'Melstis su balsu';

  @override
  String get audioPause => 'Pristabdyti';

  @override
  String get voiceSection => 'Balsas';

  @override
  String get audioEnabled => 'Melstis su balsu';

  @override
  String get voiceMale => 'Vyro balsas (Jon)';

  @override
  String get voiceFemale => 'Moters balsas (Victoria)';

  @override
  String get voicePreview => 'Pasiklausyti';

  @override
  String get speedTitle => 'Maldos greitis';

  @override
  String get speedHint => 'Į kairę – lėčiau, į dešinę – greičiau.';

  @override
  String get sleepMusicTitle => 'Muzika miegui';

  @override
  String get sleepMusicHint => 'Tyliai skamba po balsu, tik miego režimu.';

  @override
  String get sleepTrack1 => 'Gymnopédie Nr. 1 – Satie';

  @override
  String get sleepTrack2 => 'Preliudas do mažorui – J. S. Bachas';

  @override
  String get sleepTrack3 => 'Noktiurnas mi minorui (pomirtinis) – F. Šopenas';

  @override
  String get voicesGenerated => 'Balsus sukūrė kompiuteris.';

  @override
  String get widgetToday => 'Šiandien';

  @override
  String get creditsVoices =>
      'Rožinio balsai: Jon ir Victoria, sukurti su ElevenLabs.';

  @override
  String get modeMenu => 'Rožinio režimai';

  @override
  String get modeNormal => 'Įprastas režimas';

  @override
  String get modeCar => 'Automobilio režimas';

  @override
  String get modeSleep => 'Miego režimas';

  @override
  String get rankSolemnity => 'Iškilmė';

  @override
  String get rankFeast => 'Šventė';

  @override
  String get rankMemorial => 'Privalomas minėjimas';

  @override
  String get rankOptional => 'Laisvas minėjimas';

  @override
  String get seasonAdvent => 'Adventas';

  @override
  String get seasonChristmas => 'Kalėdų laikas';

  @override
  String get seasonOrdinary => 'Eilinis laikas';

  @override
  String get seasonLent => 'Gavėnia';

  @override
  String get seasonTriduum => 'Velykų tridienis';

  @override
  String get seasonEaster => 'Velykų laikas';

  @override
  String seasonWeek(int n) {
    return '$n-oji savaitė';
  }

  @override
  String sundayCycle(String c) {
    return '$c metai';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return '$_temp0 metai';
  }

  @override
  String get readingFirst => 'Pirmasis skaitinys';

  @override
  String get readingPsalm => 'Psalmė';

  @override
  String get readingSecond => 'Antrasis skaitinys';

  @override
  String get readingGospel => 'Evangelija';

  @override
  String readingShort(String ref) {
    return 'trumpoji forma: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Laisvas minėjimas: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'žalia',
      'red': 'raudona',
      'purple': 'violetinė',
      'rose': 'rožinė',
      'other': 'balta',
    });
    return 'Liturginė spalva: $_temp0';
  }

  @override
  String get readOnCnbb => 'Skaityti dienos skaitinius internete';

  @override
  String get linkFailed => 'Nepavyko atidaryti svetainės.';

  @override
  String get nextDays => 'Artimiausios dienos';

  @override
  String get liturgyToday => 'Šiandienos liturgija';

  @override
  String get creditsCalendar =>
      'Kalendorius apskaičiuotas naudojant romcal (MIT licencija).';

  @override
  String get creditsReadings =>
      'Skaitinių nuorodos patikrintos naudojant malbq/lectionary ir LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Ieškoti maldos';

  @override
  String get noPrayerFound => 'Maldų nerasta.';

  @override
  String get favorites => 'Mėgstamiausios';

  @override
  String get prayerNotFound => 'Malda nerasta.';

  @override
  String addFavorite(String title) {
    return 'Pažymėti „$title“ kaip mėgstamiausią';
  }

  @override
  String removeFavorite(String title) {
    return 'Pašalinti „$title“ iš mėgstamiausių';
  }

  @override
  String get novenas => 'Novenos';

  @override
  String get novenaStart => 'Pradėti noveną';

  @override
  String novenaDayOf(int n) {
    return '$n-oji diena iš 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'Pasimeldžiau $n-ąją dieną';
  }

  @override
  String get novenaPrayedToday => 'Šiandien pasimelsta';

  @override
  String get novenaDone => 'Novena baigta. Garbė Dievui!';

  @override
  String novenaStartsOn(String date) {
    return 'Prasideda $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'Vyksta – $n-oji diena iš 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'Vyksta – šiandien $n-oji diena iš 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title – $n-oji diena iš 9';
  }

  @override
  String get novenaPray => 'Melstis';

  @override
  String get novenaSwitchTitle => 'Pakeisti noveną?';

  @override
  String novenaSwitchBody(String title) {
    return 'Jūs meldžiatės: $title. Pakeitus, ji sustos toje dienoje, kurioje esate.';
  }

  @override
  String get novenaSwitch => 'Pakeisti';

  @override
  String get novenaOpening => 'Pradžiai';

  @override
  String get novenaClosingPrayer => 'Baigiamoji malda';

  @override
  String get novenaStop => 'Nutraukti šią noveną';

  @override
  String get novenaStopTitle => 'Nutraukti noveną?';

  @override
  String get novenaStopBody => 'Jau sumeldytų dienų pažanga bus ištrinta.';

  @override
  String get novenaStopConfirm => 'Nutraukti';

  @override
  String get novenaNotFound => 'Novena nerasta.';

  @override
  String get saintOfDay => 'Dienos šventasis';

  @override
  String get readMore => 'Skaityti daugiau';

  @override
  String get readLess => 'Skaityti mažiau';

  @override
  String get reminders => 'Priminimai';

  @override
  String get reminderRosary => 'Kasdien priminti apie rožinį';

  @override
  String reminderTime(String time) {
    return 'Laikas: $time';
  }

  @override
  String get reminderAngelus => 'Viešpaties angelas vidurdienį';

  @override
  String get reminderAngelusHint => 'Velykų laiku – Dangaus Karaliene.';

  @override
  String get reminderNovena => 'Priminti apie vykstančią noveną';

  @override
  String get reminderNovenaHint => 'Kasdien, kol novena baigsis.';

  @override
  String get reminderNovenaStart => 'Pranešti, kai prasidės novena';

  @override
  String get reminderNovenaStartHint =>
      '9 val. pirmąją kiekvienos novenos dieną.';

  @override
  String get remindersOffInPhone =>
      'Rosario Vivo pranešimai telefone išjungti, todėl priminimai nepasieks.';

  @override
  String get remindersAllow => 'Leisti pranešimus';

  @override
  String get remindersDenied =>
      'Norėdami gauti priminimus, telefono nustatymuose leiskite Rosario Vivo pranešimus.';

  @override
  String get reminderRosaryTitle => 'Rožinio valanda';

  @override
  String get reminderRosaryBody => 'Pasimelskime šiandienos rožinį?';

  @override
  String get reminderAngelusTitle => 'Viešpaties angelas';

  @override
  String get reminderReginaTitle => 'Dangaus Karaliene';

  @override
  String get reminderAngelusBody =>
      'Vidurdienis: akimirka su Švč. Mergele Marija.';

  @override
  String get reminderNovenaBody =>
      'Metas pasimelsti šios dienos novenos maldą.';

  @override
  String get reminderNovenaStartTitle => 'Šiandien prasideda novena';

  @override
  String get notNow => 'Ne dabar';

  @override
  String get tipTitle => 'Paaukoti';

  @override
  String get tipIntro =>
      'Rosario Vivo visiems nemokama, be reklamų ir be registracijos. Jei ji padeda jums melstis, galite paremti ją auka – kada tik norite.';

  @override
  String get storeUnavailable =>
      'Šiuo metu nepavyko susisiekti su parduotuve. Patikrinkite internetą ir bandykite dar kartą.';

  @override
  String get offeringPending => 'Mokėjimas tikrinamas. Ačiū!';

  @override
  String get offeringInviteTitle => 'Ar Rosario Vivo jums šiandien padėjo?';

  @override
  String get offeringInviteBody =>
      'Ji nemokama ir be reklamų. Auka padeda tokią išlaikyti.';

  @override
  String get offeringInviteOpen => 'Paaukoti';

  @override
  String get offeringLink => '💛 Paaukoti';

  @override
  String get offeringInviteChristmas =>
      'Linksmų ir šventų Kalėdų! Ar Rosario Vivo jus lydėjo šiais metais?';

  @override
  String get offeringInviteEaster =>
      'Šventų Velykų! Ar Rosario Vivo jums padėjo šią Didžiąją savaitę?';

  @override
  String get offeringInviteAparecida =>
      'Aušros Vartų Gailestingumo Motina, melsk už mus! Ar norite paremti Rosario Vivo?';

  @override
  String get offeringInviteNewYear =>
      'Laimingų Naujųjų metų su Marija! Ar norite paremti Rosario Vivo?';

  @override
  String get offeringInviteNovena =>
      'Novena baigta! Ar Rosario Vivo jums padėjo per šias devynias dienas?';

  @override
  String get offeringInviteRosaryDay =>
      'Šiandien – Rožinio Švč. Mergelės Marijos minėjimas! Ar norite paremti Rosario Vivo?';

  @override
  String get offeringInviteRosaryMonth =>
      'Spalis – Rožinio mėnuo! Ar Rosario Vivo padeda jums melstis?';

  @override
  String get offeringInviteFatima =>
      'Fatimos Dievo Motina prašė kasdien kalbėti rožinį. Ar norite paremti Rosario Vivo?';

  @override
  String get offeringInviteMothersDay =>
      'Laimingos Motinos dienos su Dievo Motina! Ar norite paremti Rosario Vivo?';

  @override
  String get offeringInviteMaryMonth =>
      'Gegužė – Marijos mėnuo! Ar Rosario Vivo padeda jums melstis?';

  @override
  String get offeringInviteImmaculate =>
      'Nekaltai pradėtoji Marija, melsk už mus! Ar norite paremti Rosario Vivo?';

  @override
  String get offeringInvitePentecost =>
      'Ateik, Šventoji Dvasia! Ar norite paremti Rosario Vivo?';

  @override
  String get offeringInviteAnniversary =>
      'Jau metai, kai meldžiamės kartu! Ar norite paremti Rosario Vivo?';

  @override
  String get offeringInviteFullRosary =>
      'Visas rožinis! Kokia palaima. Ar Rosario Vivo jums šiandien padėjo?';

  @override
  String get milestoneDays7 => 'Kokia palaima: 7 dienos meldžiantis rožinį! 🙏';

  @override
  String get milestoneDays30 =>
      'Kokia palaima: 30 dienų meldžiantis rožinį! 🙏';

  @override
  String get milestoneRosaries100 => 'Kokia palaima: 100 sumeldytų rožinių! 🙏';

  @override
  String get shareApp => 'Pasidalinti Rosario Vivo';

  @override
  String shareText(String url) {
    return 'Meldžiuosi rožinį su Rosario Vivo: rožinis su balsu, dienos liturgija ir novenos, nemokamai ir be reklamų. Atsisiųskite: $url';
  }

  @override
  String get rateApp => 'Įvertinti programėlę';

  @override
  String get tipThanks => 'Tegul Dievas jums atlygina už auką!';

  @override
  String get reportError => 'Pranešti apie klaidą';

  @override
  String get monthCalendarOpen => 'Rodyti visą mėnesį';

  @override
  String get monthPrevious => 'Ankstesnis mėnuo';

  @override
  String get monthNext => 'Kitas mėnuo';

  @override
  String get lifePlanTitle => 'Gyvenimo planas';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Šį mėnesį: $n dienų su rožiniu',
      many: 'Šį mėnesį: $n dienos su rožiniu',
      few: 'Šį mėnesį: $n dienos su rožiniu',
      one: 'Šį mėnesį: $n diena su rožiniu',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n novenos dienų',
      many: '$n novenos dienos',
      few: '$n novenos dienos',
      one: '$n novenos diena',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Kai pasimelsite, dienos atsiras čia.';

  @override
  String get lifePlanMarkRosary => 'rožinis';

  @override
  String get lifePlanMarkNovena => 'novena';

  @override
  String get tryAgain => 'Bandyti dar kartą';

  @override
  String get contentError =>
      'Nepavyko atidaryti šio turinio. Bandykite dar kartą; jei nepavyks, uždarykite ir vėl atidarykite programėlę.';

  @override
  String get termsOfUse => 'Naudojimo sąlygos';

  @override
  String get privacyPolicy => 'Privatumo politika';

  @override
  String get reportErrorFallback =>
      'Rašykite adresu contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Viešoji nuosavybė';

  @override
  String get sacredArtZoom => 'Padidinti paveikslą';

  @override
  String get audioChannelName => 'Rožinis garsu';

  @override
  String get remindersChannelName => 'Maldos priminimai';

  @override
  String get sleepMusicLicense => 'Muzika miegui';

  @override
  String get reportSubject => 'Rosario Vivo – klaida';

  @override
  String get languageTitle => 'Kalba';

  @override
  String get languageAuto => 'Automatinė (telefono kalba)';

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
  String get calendarCountryTitle => 'Kalendoriaus šalis';

  @override
  String get calendarAuto => 'Automatinis';

  @override
  String get calendarBrazil => 'Brazilija';

  @override
  String get calendarRoman => 'Bendrasis Romos kalendorius';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Meksika',
      'CO': 'Kolumbija',
      'AR': 'Argentina',
      'ES': 'Ispanija',
      'PE': 'Peru',
      'VE': 'Venesuela',
      'EC': 'Ekvadoras',
      'CL': 'Čilė',
      'GT': 'Gvatemala',
      'BO': 'Bolivija',
      'PY': 'Paragvajus',
      'DO': 'Dominikos Respublika',
      'HN': 'Hondūras',
      'CR': 'Kosta Rika',
      'SV': 'Salvadoras',
      'NI': 'Nikaragva',
      'PA': 'Panama',
      'UY': 'Urugvajus',
      'PR': 'Puerto Rikas',
      'GQ': 'Pusiaujo Gvinėja',
      'US': 'Jungtinės Valstijos',
      'PT': 'Portugalija',
      'AO': 'Angola',
      'MZ': 'Mozambikas',
      'CV': 'Žaliasis Kyšulys',
      'GW': 'Bisau Gvinėja',
      'ST': 'San Tomė ir Prinsipė',
      'TL': 'Rytų Timoras',
      'PH': 'Filipinai',
      'NG': 'Nigerija',
      'IN': 'Indija',
      'UG': 'Uganda',
      'TZ': 'Tanzanija',
      'KE': 'Kenija',
      'CA': 'Kanada',
      'GB': 'Jungtinė Karalystė',
      'IE': 'Airija',
      'AU': 'Australija',
      'NZ': 'Naujoji Zelandija',
      'GH': 'Gana',
      'ZM': 'Zambija',
      'MW': 'Malavis',
      'ZA': 'Pietų Afrika',
      'FR': 'Prancūzija',
      'BE': 'Belgija',
      'CH': 'Šveicarija',
      'LU': 'Liuksemburgas',
      'HT': 'Haitis',
      'CD': 'Kongo DR',
      'CM': 'Kamerūnas',
      'CI': 'Dramblio Kaulo Krantas',
      'MG': 'Madagaskaras',
      'BI': 'Burundis',
      'RW': 'Ruanda',
      'BF': 'Burkina Fasas',
      'SN': 'Senegalas',
      'TG': 'Togas',
      'BJ': 'Beninas',
      'GA': 'Gabonas',
      'CG': 'Kongo Respublika',
      'IT': 'Italija',
      'SM': 'San Marinas',
      'VA': 'Vatikanas',
      'PL': 'Lenkija',
      'DE': 'Vokietija',
      'AT': 'Austrija',
      'LI': 'Lichtenšteinas',
      'ID': 'Indonezija',
      'VN': 'Vietnamas',
      'KR': 'Pietų Korėja',
      'HU': 'Vengrija',
      'NL': 'Nyderlandai',
      'SR': 'Surinamas',
      'HR': 'Kroatija',
      'BA': 'Bosnija ir Hercegovina',
      'SK': 'Slovakija',
      'LT': 'Lietuva',
      'other': '$code',
    });
    return '$_temp0';
  }
}
