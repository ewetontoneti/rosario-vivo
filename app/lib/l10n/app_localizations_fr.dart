// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Aujourd’hui';

  @override
  String get tabRosary => 'Chapelet';

  @override
  String get tabPrayers => 'Prières';

  @override
  String get tabMe => 'Moi';

  @override
  String get tabOffering => 'Offrir';

  @override
  String get displayTitle => 'Taille du texte';

  @override
  String get displaySample =>
      'Je vous salue, Marie, pleine de grâce, le Seigneur est avec vous.';

  @override
  String get decreaseFont => 'Réduire le texte';

  @override
  String get increaseFont => 'Agrandir le texte';

  @override
  String get themeTitle => 'Thème';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSepia => 'Sépia';

  @override
  String get accentTitle => 'Couleur d’accent';

  @override
  String get accentManto => 'Par défaut';

  @override
  String get accentRosa => 'Rose';

  @override
  String get accentVerde => 'Vert';

  @override
  String get accentDourado => 'Doré';

  @override
  String get rosaryOptionsTitle => 'Réglages du chapelet';

  @override
  String get optOferecimento => 'Offrande du chapelet';

  @override
  String get optAbertura => 'Credo et prières d’ouverture';

  @override
  String get optOMeuJesus => 'Ô mon Jésus (après le Gloire au Père)';

  @override
  String get optAgradecimento => 'Action de grâce';

  @override
  String get optSalveRainha => 'Salve Regina';

  @override
  String get optAppliesNext => 'Valable à partir du prochain chapelet';

  @override
  String get rosaryToday => 'Chapelet du jour';

  @override
  String get rosaryPray => 'Prier le chapelet';

  @override
  String get rosaryContinue => 'Continuer le chapelet';

  @override
  String get rosaryRestart => 'Recommencer';

  @override
  String get rosaryOtherTitle => 'Commencer un autre chapelet ?';

  @override
  String get rosaryOtherBody =>
      'Vous êtes au milieu d’un chapelet. Si vous en commencez un autre, l’endroit où vous vous êtes arrêté sera perdu.';

  @override
  String get rosaryOtherConfirm => 'En commencer un autre';

  @override
  String get rosaryRestartTitle => 'Recommencer depuis le début ?';

  @override
  String get rosaryRestartBody => 'Le chapelet revient au signe de croix.';

  @override
  String get cancel => 'Annuler';

  @override
  String get rosaryOthers => 'Autres chapelets';

  @override
  String get rosaryFull => 'Rosaire complet';

  @override
  String get rosaryMercy => 'Chapelet de la Miséricorde';

  @override
  String get tapForNext => 'Touchez pour la prière suivante';

  @override
  String get back => 'Retour';

  @override
  String get backOnePrayer => 'Revenir d’une prière';

  @override
  String get close => 'Fermer';

  @override
  String get rosaryDone => 'Chapelet terminé';

  @override
  String get rosaryDoneText => 'Que Notre-Dame intercède pour vous.';

  @override
  String get backHome => 'Retour à l’accueil';

  @override
  String get prayAgain => 'Prier à nouveau';

  @override
  String get introLabel => 'Prières d’ouverture';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '1': '1er',
      '2': '2e',
      '3': '3e',
      '4': '4e',
      'other': '5e',
    });
    String _temp1 = intl.Intl.selectLogic(set, {
      'gozosos': 'joyeux',
      'luminosos': 'lumineux',
      'dolorosos': 'douloureux',
      'other': 'glorieux',
    });
    return '$_temp0 mystère $_temp1';
  }

  @override
  String aveOrdinal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '${n}e',
      one: '1re',
    );
    return '$_temp0 Je vous salue, Marie';
  }

  @override
  String mercyDecade(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '${n}e',
      one: '1re',
    );
    return '$_temp0 dizaine';
  }

  @override
  String beadOrdinal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '${n}e',
      one: '1re',
    );
    return '$_temp0 perle';
  }

  @override
  String get churchMode => 'Mode église';

  @override
  String get audioPlay => 'Prier avec la voix';

  @override
  String get audioPause => 'Pause';

  @override
  String get voiceSection => 'Voix';

  @override
  String get audioEnabled => 'Prier avec la voix';

  @override
  String get voiceMale => 'Voix masculine (Adrien)';

  @override
  String get voiceFemale => 'Voix féminine (Marie Alice)';

  @override
  String get voicePreview => 'Écouter';

  @override
  String get speedTitle => 'Vitesse de la prière';

  @override
  String get speedHint => 'À gauche, plus lentement ; à droite, plus vite.';

  @override
  String get sleepMusicTitle => 'Musique pour s’endormir';

  @override
  String get sleepMusicHint =>
      'Joue tout doucement sous la voix, seulement en mode sommeil.';

  @override
  String get sleepTrack1 => 'Gymnopédie nº 1 — Satie';

  @override
  String get sleepTrack2 => 'Prélude en do majeur — Bach';

  @override
  String get sleepTrack3 => 'Nocturne en mi mineur (posthume) — Chopin';

  @override
  String get voicesGenerated => 'Les voix sont générées par ordinateur.';

  @override
  String get widgetToday => 'Aujourd’hui';

  @override
  String get creditsVoices =>
      'Voix du chapelet : Adrien et Marie Alice, générées avec ElevenLabs.';

  @override
  String get modeMenu => 'Modes du chapelet';

  @override
  String get modeNormal => 'Mode normal';

  @override
  String get modeCar => 'Mode voiture';

  @override
  String get modeSleep => 'Mode sommeil';

  @override
  String get rankSolemnity => 'Solennité';

  @override
  String get rankFeast => 'Fête';

  @override
  String get rankMemorial => 'Mémoire';

  @override
  String get rankOptional => 'Mémoire facultative';

  @override
  String get seasonAdvent => 'Avent';

  @override
  String get seasonChristmas => 'Temps de Noël';

  @override
  String get seasonOrdinary => 'Temps ordinaire';

  @override
  String get seasonLent => 'Carême';

  @override
  String get seasonTriduum => 'Triduum pascal';

  @override
  String get seasonEaster => 'Temps pascal';

  @override
  String seasonWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '${n}e',
      one: '1re',
    );
    return '$_temp0 semaine';
  }

  @override
  String sundayCycle(String c) {
    return 'Année $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Année $_temp0';
  }

  @override
  String get readingFirst => '1re lecture';

  @override
  String get readingPsalm => 'Psaume';

  @override
  String get readingSecond => '2e lecture';

  @override
  String get readingGospel => 'Évangile';

  @override
  String readingShort(String ref) {
    return 'forme brève : $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Mémoire facultative : $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'vert',
      'red': 'rouge',
      'purple': 'violet',
      'rose': 'rose',
      'other': 'blanc',
    });
    return 'Couleur liturgique : $_temp0';
  }

  @override
  String get readOnCnbb => 'Lire les lectures du jour';

  @override
  String get linkFailed => 'Impossible d’ouvrir le site.';

  @override
  String get nextDays => 'Prochains jours';

  @override
  String get liturgyToday => 'Liturgie du jour';

  @override
  String get creditsCalendar => 'Calendrier calculé avec romcal (licence MIT).';

  @override
  String get creditsReadings =>
      'Références des lectures vérifiées avec malbq/lectionary et LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Chercher une prière';

  @override
  String get noPrayerFound => 'Aucune prière trouvée.';

  @override
  String get favorites => 'Favorites';

  @override
  String get prayerNotFound => 'Prière introuvable.';

  @override
  String addFavorite(String title) {
    return 'Ajouter $title aux favorites';
  }

  @override
  String removeFavorite(String title) {
    return 'Retirer $title des favorites';
  }

  @override
  String get novenas => 'Neuvaines';

  @override
  String get novenaStart => 'Commencer la neuvaine';

  @override
  String novenaDayOf(int n) {
    return 'Jour $n sur 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'J’ai prié le jour $n';
  }

  @override
  String get novenaPrayedToday => 'Prié aujourd’hui';

  @override
  String get novenaDone => 'Neuvaine terminée. Gloire à Dieu !';

  @override
  String novenaStartsOn(String date) {
    return 'Commence le $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'En cours · jour $n sur 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'En cours · aujourd’hui, jour $n sur 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · jour $n sur 9';
  }

  @override
  String get novenaPray => 'Prier';

  @override
  String get novenaSwitchTitle => 'Changer de neuvaine ?';

  @override
  String novenaSwitchBody(String title) {
    return 'Vous priez actuellement la neuvaine $title. Si vous changez, elle s’arrêtera au jour où vous en êtes.';
  }

  @override
  String get novenaSwitch => 'Changer';

  @override
  String get novenaOpening => 'Pour commencer';

  @override
  String get novenaClosingPrayer => 'Prière finale';

  @override
  String get novenaStop => 'Arrêter cette neuvaine';

  @override
  String get novenaStopTitle => 'Arrêter la neuvaine ?';

  @override
  String get novenaStopBody =>
      'La progression des jours déjà priés sera effacée.';

  @override
  String get novenaStopConfirm => 'Arrêter';

  @override
  String get novenaNotFound => 'Neuvaine introuvable.';

  @override
  String get saintOfDay => 'Saint du jour';

  @override
  String get readMore => 'Lire la suite';

  @override
  String get readLess => 'Lire moins';

  @override
  String get reminders => 'Rappels';

  @override
  String get reminderRosary => 'Me rappeler le chapelet chaque jour';

  @override
  String reminderTime(String time) {
    return 'Heure : $time';
  }

  @override
  String get reminderAngelus => 'Angélus à midi';

  @override
  String get reminderAngelusHint => 'Pendant le Temps pascal, le Regina Caeli.';

  @override
  String get reminderNovena => 'Me rappeler la neuvaine en cours';

  @override
  String get reminderNovenaHint =>
      'Chaque jour, jusqu’à la fin de la neuvaine.';

  @override
  String get reminderNovenaStart => 'Me prévenir quand une neuvaine commence';

  @override
  String get reminderNovenaStartHint =>
      'À 9 h le premier jour de chaque neuvaine.';

  @override
  String get remindersOffInPhone =>
      'Les notifications de Rosario Vivo sont désactivées sur votre téléphone ; les rappels ne vous parviendront donc pas.';

  @override
  String get remindersAllow => 'Autoriser les notifications';

  @override
  String get remindersDenied =>
      'Pour recevoir des rappels, autorisez les notifications de Rosario Vivo dans les réglages du téléphone.';

  @override
  String get reminderRosaryTitle => 'L’heure du chapelet';

  @override
  String get reminderRosaryBody =>
      'Si nous priions le chapelet d’aujourd’hui ?';

  @override
  String get reminderAngelusTitle => 'Angélus';

  @override
  String get reminderReginaTitle => 'Regina Caeli';

  @override
  String get reminderAngelusBody => 'Midi : un moment avec Notre-Dame.';

  @override
  String get reminderNovenaBody =>
      'C’est l’heure de prier le jour de votre neuvaine.';

  @override
  String get reminderNovenaStartTitle => 'Une neuvaine commence aujourd’hui';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get tipTitle => 'Faire une offrande';

  @override
  String get tipIntro =>
      'Rosario Vivo est gratuit, sans publicité et sans inscription, pour tous. S’il vous aide à prier, vous pouvez aider par une offrande, autant de fois que vous le souhaitez.';

  @override
  String get storeUnavailable =>
      'Impossible de joindre la boutique pour le moment. Vérifiez votre connexion et réessayez.';

  @override
  String get offeringPending => 'Paiement en cours de vérification. Merci !';

  @override
  String get offeringInviteTitle =>
      'Rosario Vivo vous a-t-il aidé aujourd’hui ?';

  @override
  String get offeringInviteBody =>
      'Il est gratuit et sans publicité. Une offrande aide à le garder ainsi.';

  @override
  String get offeringInviteOpen => 'Faire une offrande';

  @override
  String get offeringLink => '💛 Faire une offrande';

  @override
  String get offeringInviteChristmas =>
      'Joyeux et saint Noël ! Rosario Vivo vous a-t-il accompagné cette année ?';

  @override
  String get offeringInviteEaster =>
      'Joyeuses Pâques ! Rosario Vivo vous a-t-il aidé pendant cette Semaine sainte ?';

  @override
  String get offeringInviteAparecida =>
      'Notre-Dame de Lourdes, priez pour nous ! Voulez-vous aider Rosario Vivo ?';

  @override
  String get offeringInviteNewYear =>
      'Bonne année avec Marie ! Voulez-vous aider Rosario Vivo ?';

  @override
  String get offeringInviteNovena =>
      'Neuvaine terminée ! Rosario Vivo vous a-t-il aidé pendant ces neuf jours ?';

  @override
  String get offeringInviteRosaryDay =>
      'Aujourd’hui, c’est la fête de Notre-Dame du Rosaire ! Voulez-vous aider Rosario Vivo ?';

  @override
  String get offeringInviteRosaryMonth =>
      'Octobre, mois du Rosaire ! Rosario Vivo vous aide-t-il à prier ?';

  @override
  String get offeringInviteFatima =>
      'Notre-Dame de Fatima a demandé le chapelet tous les jours. Voulez-vous aider Rosario Vivo ?';

  @override
  String get offeringInviteMothersDay =>
      'Bonne fête des mères, avec la Mère de Dieu ! Voulez-vous aider Rosario Vivo ?';

  @override
  String get offeringInviteMaryMonth =>
      'Mai, mois de Marie ! Rosario Vivo vous aide-t-il à prier ?';

  @override
  String get offeringInviteImmaculate =>
      'Immaculée Conception, priez pour nous ! Voulez-vous aider Rosario Vivo ?';

  @override
  String get offeringInvitePentecost =>
      'Viens, Esprit Saint ! Voulez-vous aider Rosario Vivo ?';

  @override
  String get offeringInviteAnniversary =>
      'Cela fait un an que nous prions ensemble ! Voulez-vous aider Rosario Vivo ?';

  @override
  String get offeringInviteFullRosary =>
      'Rosaire complet ! Quelle bénédiction. Rosario Vivo vous a-t-il aidé aujourd’hui ?';

  @override
  String get milestoneDays7 => 'Quelle bénédiction : 7 jours de chapelet ! 🙏';

  @override
  String get milestoneDays30 =>
      'Quelle bénédiction : 30 jours de chapelet ! 🙏';

  @override
  String get milestoneRosaries100 =>
      'Quelle bénédiction : 100 chapelets priés ! 🙏';

  @override
  String get shareApp => 'Partager Rosario Vivo';

  @override
  String shareText(String url) {
    return 'Je prie le chapelet avec Rosario Vivo : chapelet avec voix, liturgie du jour et neuvaines, gratuit et sans publicité. Téléchargez-le : $url';
  }

  @override
  String get rateApp => 'Noter l’application';

  @override
  String get tipThanks => 'Que Dieu vous le rende pour votre offrande !';

  @override
  String get reportError => 'Signaler une erreur';

  @override
  String get monthCalendarOpen => 'Voir tout le mois';

  @override
  String get monthPrevious => 'Mois précédent';

  @override
  String get monthNext => 'Mois suivant';

  @override
  String get lifePlanTitle => 'Plan de vie';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ce mois-ci : $n jours de chapelet',
      one: 'Ce mois-ci : 1 jour de chapelet',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours de neuvaine',
      one: '1 jour de neuvaine',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Quand vous prierez, les jours apparaîtront ici.';

  @override
  String get lifePlanMarkRosary => 'chapelet';

  @override
  String get lifePlanMarkNovena => 'neuvaine';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get contentError =>
      'Impossible d’ouvrir ce contenu. Réessayez ; si le problème continue, fermez puis rouvrez l’application.';

  @override
  String get termsOfUse => 'Conditions d’utilisation';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get reportErrorFallback => 'Écrivez à contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Domaine public';

  @override
  String get sacredArtZoom => 'Agrandir le tableau';

  @override
  String get audioChannelName => 'Chapelet audio';

  @override
  String get remindersChannelName => 'Rappels de prière';

  @override
  String get sleepMusicLicense => 'Musiques pour s’endormir';

  @override
  String get reportSubject => 'Rosario Vivo – erreur';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageAuto => 'Automatique (langue du téléphone)';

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
  String get calendarCountryTitle => 'Pays du calendrier';

  @override
  String get calendarAuto => 'Automatique';

  @override
  String get calendarBrazil => 'Brésil';

  @override
  String get calendarRoman => 'Calendrier romain général';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Mexique',
      'CO': 'Colombie',
      'AR': 'Argentine',
      'ES': 'Espagne',
      'PE': 'Pérou',
      'VE': 'Venezuela',
      'EC': 'Équateur',
      'CL': 'Chili',
      'GT': 'Guatemala',
      'BO': 'Bolivie',
      'PY': 'Paraguay',
      'DO': 'République dominicaine',
      'HN': 'Honduras',
      'CR': 'Costa Rica',
      'SV': 'Salvador',
      'NI': 'Nicaragua',
      'PA': 'Panama',
      'UY': 'Uruguay',
      'PR': 'Porto Rico',
      'GQ': 'Guinée équatoriale',
      'US': 'États-Unis',
      'PT': 'Portugal',
      'AO': 'Angola',
      'MZ': 'Mozambique',
      'CV': 'Cap-Vert',
      'GW': 'Guinée-Bissau',
      'ST': 'Sao Tomé-et-Principe',
      'TL': 'Timor oriental',
      'PH': 'Philippines',
      'NG': 'Nigéria',
      'IN': 'Inde',
      'UG': 'Ouganda',
      'TZ': 'Tanzanie',
      'KE': 'Kenya',
      'CA': 'Canada',
      'GB': 'Royaume-Uni',
      'IE': 'Irlande',
      'AU': 'Australie',
      'NZ': 'Nouvelle-Zélande',
      'GH': 'Ghana',
      'ZM': 'Zambie',
      'MW': 'Malawi',
      'ZA': 'Afrique du Sud',
      'FR': 'France',
      'BE': 'Belgique',
      'CH': 'Suisse',
      'LU': 'Luxembourg',
      'HT': 'Haïti',
      'CD': 'RD Congo',
      'CM': 'Cameroun',
      'CI': 'Côte d’Ivoire',
      'MG': 'Madagascar',
      'BI': 'Burundi',
      'RW': 'Rwanda',
      'BF': 'Burkina Faso',
      'SN': 'Sénégal',
      'TG': 'Togo',
      'BJ': 'Bénin',
      'GA': 'Gabon',
      'CG': 'Congo-Brazzaville',
      'IT': 'Italie',
      'SM': 'Saint-Marin',
      'VA': 'Vatican',
      'PL': 'Pologne',
      'DE': 'Allemagne',
      'AT': 'Autriche',
      'LI': 'Liechtenstein',
      'ID': 'Indonésie',
      'VN': 'Viêt Nam',
      'KR': 'Corée du Sud',
      'HU': 'Hongrie',
      'NL': 'Pays-Bas',
      'SR': 'Suriname',
      'HR': 'Croatie',
      'BA': 'Bosnie-Herzégovine',
      'SK': 'Slovaquie',
      'LT': 'Lituanie',
      'other': '$code',
    });
    return '$_temp0';
  }
}
