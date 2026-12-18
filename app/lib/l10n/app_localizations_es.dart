// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Hoy';

  @override
  String get tabRosary => 'Rosario';

  @override
  String get tabPrayers => 'Oraciones';

  @override
  String get tabMe => 'Yo';

  @override
  String get tabOffering => 'Ofrenda';

  @override
  String get displayTitle => 'Tamaño de la letra';

  @override
  String get displaySample =>
      'Dios te salve, María, llena eres de gracia, el Señor es contigo.';

  @override
  String get decreaseFont => 'Disminuir la letra';

  @override
  String get increaseFont => 'Aumentar la letra';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get accentTitle => 'Color de acento';

  @override
  String get accentManto => 'Predeterminado';

  @override
  String get accentRosa => 'Rosa';

  @override
  String get accentVerde => 'Verde';

  @override
  String get accentDourado => 'Dorado';

  @override
  String get rosaryOptionsTitle => 'Ajustes del rosario';

  @override
  String get optOferecimento => 'Ofrecimiento';

  @override
  String get optAbertura => 'Credo y oraciones iniciales';

  @override
  String get optOMeuJesus => 'Oh Jesús mío (después del Gloria)';

  @override
  String get optAgradecimento => 'Acción de gracias';

  @override
  String get optSalveRainha => 'Salve';

  @override
  String get optAppliesNext => 'Vale desde el próximo rosario';

  @override
  String get rosaryToday => 'Rosario de hoy';

  @override
  String get rosaryPray => 'Rezar el rosario';

  @override
  String get rosaryContinue => 'Continuar el rosario';

  @override
  String get rosaryRestart => 'Empezar de nuevo';

  @override
  String get rosaryOtherTitle => '¿Empezar otro rosario?';

  @override
  String get rosaryOtherBody =>
      'Estás en medio de un rosario. Si empiezas otro, se perderá el lugar donde te quedaste.';

  @override
  String get rosaryOtherConfirm => 'Empezar otro';

  @override
  String get rosaryRestartTitle => '¿Empezar desde el principio?';

  @override
  String get rosaryRestartBody => 'El rosario vuelve a la Señal de la Cruz.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get rosaryOthers => 'Otros rosarios';

  @override
  String get rosaryFull => 'Rosario completo';

  @override
  String get rosaryMercy => 'Coronilla de la Misericordia';

  @override
  String get tapForNext => 'Toca para la siguiente oración';

  @override
  String get back => 'Volver';

  @override
  String get backOnePrayer => 'Volver una oración';

  @override
  String get close => 'Cerrar';

  @override
  String get rosaryDone => 'Rosario terminado';

  @override
  String get rosaryDoneText => 'Que Nuestra Señora interceda por ti.';

  @override
  String get backHome => 'Volver al inicio';

  @override
  String get prayAgain => 'Rezar de nuevo';

  @override
  String get introLabel => 'Oraciones iniciales';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'Gozoso',
      'luminosos': 'Luminoso',
      'dolorosos': 'Doloroso',
      'other': 'Glorioso',
    });
    return '$n.º Misterio $_temp0';
  }

  @override
  String aveOrdinal(int n) {
    return '$n.ª Ave María';
  }

  @override
  String mercyDecade(int n) {
    return '$n.ª decena';
  }

  @override
  String beadOrdinal(int n) {
    return '$n.ª cuenta';
  }

  @override
  String get churchMode => 'Modo iglesia';

  @override
  String get audioPlay => 'Rezar con voz';

  @override
  String get audioPause => 'Pausar';

  @override
  String get voiceSection => 'Voz';

  @override
  String get audioEnabled => 'Rezar con voz';

  @override
  String get voiceMale => 'Voz masculina (Leo)';

  @override
  String get voiceFemale => 'Voz femenina (Elena)';

  @override
  String get voicePreview => 'Escuchar';

  @override
  String get speedTitle => 'Velocidad del rezo';

  @override
  String get speedHint =>
      'A la izquierda, más despacio; a la derecha, más rápido.';

  @override
  String get sleepMusicTitle => 'Música para dormir';

  @override
  String get sleepMusicHint =>
      'Suena bajito debajo de la voz, solo en el modo dormir.';

  @override
  String get sleepTrack1 => 'Gymnopédie n.º 1 — Satie';

  @override
  String get sleepTrack2 => 'Preludio en Do mayor — Bach';

  @override
  String get sleepTrack3 => 'Nocturno en Mi menor (póstumo) — Chopin';

  @override
  String get voicesGenerated => 'Las voces son generadas por computadora.';

  @override
  String get widgetToday => 'Hoy';

  @override
  String get creditsVoices =>
      'Voces del rosario: Martin Alvarez y Tatiana Martin, generadas con ElevenLabs.';

  @override
  String get modeMenu => 'Modos del rosario';

  @override
  String get modeNormal => 'Modo normal';

  @override
  String get modeCar => 'Modo auto';

  @override
  String get modeSleep => 'Modo dormir';

  @override
  String get rankSolemnity => 'Solemnidad';

  @override
  String get rankFeast => 'Fiesta';

  @override
  String get rankMemorial => 'Memoria';

  @override
  String get rankOptional => 'Memoria libre';

  @override
  String get seasonAdvent => 'Adviento';

  @override
  String get seasonChristmas => 'Tiempo de Navidad';

  @override
  String get seasonOrdinary => 'Tiempo Ordinario';

  @override
  String get seasonLent => 'Cuaresma';

  @override
  String get seasonTriduum => 'Triduo Pascual';

  @override
  String get seasonEaster => 'Tiempo Pascual';

  @override
  String seasonWeek(int n) {
    return '$n.ª semana';
  }

  @override
  String sundayCycle(String c) {
    return 'Ciclo $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Año $_temp0';
  }

  @override
  String get readingFirst => '1.ª lectura';

  @override
  String get readingPsalm => 'Salmo';

  @override
  String get readingSecond => '2.ª lectura';

  @override
  String get readingGospel => 'Evangelio';

  @override
  String readingShort(String ref) {
    return 'forma breve: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Memoria libre: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'verde',
      'red': 'rojo',
      'purple': 'morado',
      'rose': 'rosa',
      'other': 'blanco',
    });
    return 'Color litúrgico: $_temp0';
  }

  @override
  String get readOnCnbb => 'Leer el Evangelio del día';

  @override
  String get linkFailed => 'No se pudo abrir el sitio.';

  @override
  String get nextDays => 'Próximos días';

  @override
  String get liturgyToday => 'Liturgia de hoy';

  @override
  String get creditsCalendar =>
      'Calendario calculado con base en romcal (licencia MIT).';

  @override
  String get creditsReadings =>
      'Referencias de las lecturas verificadas con malbq/lectionary y LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Buscar oración';

  @override
  String get noPrayerFound => 'No se encontró ninguna oración.';

  @override
  String get favorites => 'Favoritas';

  @override
  String get prayerNotFound => 'Oración no encontrada.';

  @override
  String addFavorite(String title) {
    return 'Marcar $title como favorita';
  }

  @override
  String removeFavorite(String title) {
    return 'Quitar $title de las favoritas';
  }

  @override
  String get novenas => 'Novenas';

  @override
  String get novenaStart => 'Empezar la novena';

  @override
  String novenaDayOf(int n) {
    return 'Día $n de 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'Recé el día $n';
  }

  @override
  String get novenaPrayedToday => 'Rezada hoy';

  @override
  String get novenaDone => 'Novena terminada. ¡Dios sea alabado!';

  @override
  String novenaStartsOn(String date) {
    return 'Empieza el $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'En curso · día $n de 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'En curso · hoy es el día $n de 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · día $n de 9';
  }

  @override
  String get novenaPray => 'Rezar';

  @override
  String get novenaSwitchTitle => '¿Cambiar de novena?';

  @override
  String novenaSwitchBody(String title) {
    return 'Estás rezando la $title. Si cambias, la novena queda guardada en el día en que ibas.';
  }

  @override
  String get novenaSwitch => 'Cambiar';

  @override
  String get novenaOpening => 'Para empezar';

  @override
  String get novenaClosingPrayer => 'Oración final';

  @override
  String get novenaStop => 'Detener esta novena';

  @override
  String get novenaStopTitle => '¿Detener la novena?';

  @override
  String get novenaStopBody => 'Se borrará el progreso de los días ya rezados.';

  @override
  String get novenaStopConfirm => 'Detener';

  @override
  String get novenaNotFound => 'Novena no encontrada.';

  @override
  String get saintOfDay => 'Santo del día';

  @override
  String get readMore => 'Leer más';

  @override
  String get readLess => 'Leer menos';

  @override
  String get reminders => 'Recordatorios';

  @override
  String get reminderRosary => 'Recordar el rosario todos los días';

  @override
  String reminderTime(String time) {
    return 'Hora: $time';
  }

  @override
  String get reminderAngelus => 'Ángelus al mediodía';

  @override
  String get reminderAngelusHint => 'En el Tiempo Pascual, el Regina Caeli.';

  @override
  String get reminderNovena => 'Recordar la novena en curso';

  @override
  String get reminderNovenaHint => 'Todos los días, hasta terminar la novena.';

  @override
  String get reminderNovenaStart => 'Avisar cuando empiece una novena';

  @override
  String get reminderNovenaStartHint =>
      'A las 9 h del primer día de cada novena.';

  @override
  String get remindersOffInPhone =>
      'Los avisos de Rosario Vivo están desactivados en el teléfono, así que los recordatorios no van a llegar.';

  @override
  String get remindersAllow => 'Permitir avisos';

  @override
  String get remindersDenied =>
      'Para recibir recordatorios, permite las notificaciones de Rosario Vivo en los ajustes del teléfono.';

  @override
  String get reminderRosaryTitle => 'Hora del rosario';

  @override
  String get reminderRosaryBody => '¿Rezamos el rosario de hoy?';

  @override
  String get reminderAngelusTitle => 'Ángelus';

  @override
  String get reminderReginaTitle => 'Regina Caeli';

  @override
  String get reminderAngelusBody => 'Mediodía: un momento con Nuestra Señora.';

  @override
  String get reminderNovenaBody => 'Hora de rezar el día de tu novena.';

  @override
  String get reminderNovenaStartTitle => 'Hoy empieza una novena';

  @override
  String get notNow => 'Ahora no';

  @override
  String get tipTitle => 'Dar una ofrenda';

  @override
  String get tipIntro =>
      'Rosario Vivo es gratis, sin anuncios y sin registro, para todos. Si te ayuda a rezar, puedes ayudar con una ofrenda, las veces que quieras.';

  @override
  String get storeUnavailable =>
      'No se pudo hablar con la tienda ahora. Revisa tu conexión a internet e inténtalo de nuevo.';

  @override
  String get offeringPending => 'Pago en revisión. ¡Gracias!';

  @override
  String get offeringInviteTitle => '¿Rosario Vivo te ayudó hoy?';

  @override
  String get offeringInviteBody =>
      'Es gratis y sin anuncios. Una ofrenda ayuda a mantenerlo así.';

  @override
  String get offeringInviteOpen => 'Dar una ofrenda';

  @override
  String get offeringLink => '💛 Dar una ofrenda';

  @override
  String get offeringInviteChristmas =>
      '¡Feliz y santa Navidad! ¿Rosario Vivo te acompañó este año?';

  @override
  String get offeringInviteEaster =>
      '¡Feliz Pascua! ¿Rosario Vivo te ayudó en esta Semana Santa?';

  @override
  String get offeringInviteAparecida =>
      '¡Nuestra Señora Aparecida, ruega por nosotros! ¿Quieres ayudar a Rosario Vivo?';

  @override
  String get offeringInviteNewYear =>
      '¡Feliz Año Nuevo con María! ¿Quieres ayudar a Rosario Vivo?';

  @override
  String get offeringInviteNovena =>
      '¡Novena terminada! ¿Rosario Vivo te ayudó en estos nueve días?';

  @override
  String get offeringInviteRosaryDay =>
      '¡Hoy es el día de Nuestra Señora del Rosario! ¿Quieres ayudar a Rosario Vivo?';

  @override
  String get offeringInviteRosaryMonth =>
      '¡Octubre, mes del Rosario! ¿Rosario Vivo te ayuda a rezar?';

  @override
  String get offeringInviteFatima =>
      'Nuestra Señora de Fátima pidió el rosario todos los días. ¿Quieres ayudar a Rosario Vivo?';

  @override
  String get offeringInviteMothersDay =>
      '¡Feliz Día de las Madres, con la Madre de Dios! Si quieres, puedes ayudar a Rosario Vivo.';

  @override
  String get offeringInviteMaryMonth =>
      '¡Mayo, mes de María! ¿Rosario Vivo te ayuda a rezar?';

  @override
  String get offeringInviteImmaculate =>
      '¡Inmaculada Concepción, ruega por nosotros! ¿Quieres ayudar a Rosario Vivo?';

  @override
  String get offeringInvitePentecost =>
      '¡Ven, Espíritu Santo! ¿Quieres ayudar a Rosario Vivo?';

  @override
  String get offeringInviteAnniversary =>
      '¡Hace un año que rezamos juntos! ¿Quieres ayudar a Rosario Vivo?';

  @override
  String get offeringInviteFullRosary =>
      '¡Rosario completo! Qué bendición. ¿Rosario Vivo te ayudó hoy?';

  @override
  String get milestoneDays7 => 'Qué bendición: ¡7 días rezando el rosario! 🙏';

  @override
  String get milestoneDays30 =>
      'Qué bendición: ¡30 días rezando el rosario! 🙏';

  @override
  String get milestoneRosaries100 => 'Qué bendición: ¡100 rosarios rezados! 🙏';

  @override
  String get shareApp => 'Compartir Rosario Vivo';

  @override
  String shareText(String url) {
    return 'Estoy rezando el rosario con Rosario Vivo: rosario con voz, liturgia del día y novenas, gratis y sin anuncios. Descárgalo: $url';
  }

  @override
  String get rateApp => 'Calificar la app';

  @override
  String get tipThanks => '¡Que Dios te lo pague por la ofrenda!';

  @override
  String get reportError => 'Reportar un error';

  @override
  String get monthCalendarOpen => 'Ver el mes completo';

  @override
  String get monthPrevious => 'Mes anterior';

  @override
  String get monthNext => 'Mes siguiente';

  @override
  String get lifePlanTitle => 'Plan de Vida';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Este mes: $n días con rosario',
      one: 'Este mes: 1 día con rosario',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días de novena',
      one: '1 día de novena',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Cuando reces, los días aparecerán aquí.';

  @override
  String get lifePlanMarkRosary => 'rosario';

  @override
  String get lifePlanMarkNovena => 'novena';

  @override
  String get tryAgain => 'Intentar de nuevo';

  @override
  String get contentError =>
      'No se pudo abrir este contenido. Inténtalo de nuevo; si sigue igual, cierra y abre la app.';

  @override
  String get termsOfUse => 'Términos de uso';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get reportErrorFallback => 'Escribe a contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Dominio público';

  @override
  String get sacredArtZoom => 'Ampliar la pintura';

  @override
  String get audioChannelName => 'Rosario en audio';

  @override
  String get remindersChannelName => 'Recordatorios de oración';

  @override
  String get sleepMusicLicense => 'Música para dormir';

  @override
  String get reportSubject => 'Rosario Vivo – error';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageAuto => 'Automático (idioma del teléfono)';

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
  String get calendarCountryTitle => 'País del calendario';

  @override
  String get calendarAuto => 'Automático';

  @override
  String get calendarBrazil => 'Brasil';

  @override
  String get calendarRoman => 'Calendario Romano General';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'México',
      'CO': 'Colombia',
      'AR': 'Argentina',
      'ES': 'España',
      'PE': 'Perú',
      'VE': 'Venezuela',
      'EC': 'Ecuador',
      'CL': 'Chile',
      'GT': 'Guatemala',
      'BO': 'Bolivia',
      'PY': 'Paraguay',
      'DO': 'República Dominicana',
      'HN': 'Honduras',
      'CR': 'Costa Rica',
      'SV': 'El Salvador',
      'NI': 'Nicaragua',
      'PA': 'Panamá',
      'UY': 'Uruguay',
      'PR': 'Puerto Rico',
      'GQ': 'Guinea Ecuatorial',
      'US': 'Estados Unidos',
      'PT': 'Portugal',
      'AO': 'Angola',
      'MZ': 'Mozambique',
      'CV': 'Cabo Verde',
      'GW': 'Guinea-Bisáu',
      'ST': 'Santo Tomé y Príncipe',
      'TL': 'Timor Oriental',
      'PH': 'Filipinas',
      'NG': 'Nigeria',
      'IN': 'India',
      'UG': 'Uganda',
      'TZ': 'Tanzania',
      'KE': 'Kenia',
      'CA': 'Canadá',
      'GB': 'Reino Unido',
      'IE': 'Irlanda',
      'AU': 'Australia',
      'NZ': 'Nueva Zelanda',
      'GH': 'Ghana',
      'ZM': 'Zambia',
      'MW': 'Malaui',
      'ZA': 'Sudáfrica',
      'FR': 'Francia',
      'BE': 'Bélgica',
      'CH': 'Suiza',
      'LU': 'Luxemburgo',
      'HT': 'Haití',
      'CD': 'RD Congo',
      'CM': 'Camerún',
      'CI': 'Costa de Marfil',
      'MG': 'Madagascar',
      'BI': 'Burundi',
      'RW': 'Ruanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benín',
      'GA': 'Gabón',
      'CG': 'Congo-Brazzaville',
      'IT': 'Italia',
      'SM': 'San Marino',
      'VA': 'Vaticano',
      'PL': 'Polonia',
      'DE': 'Alemania',
      'AT': 'Austria',
      'LI': 'Liechtenstein',
      'ID': 'Indonesia',
      'VN': 'Vietnam',
      'KR': 'Corea del Sur',
      'HU': 'Hungría',
      'NL': 'Países Bajos',
      'SR': 'Surinam',
      'HR': 'Croacia',
      'BA': 'Bosnia y Herzegovina',
      'SK': 'Eslovaquia',
      'LT': 'Lituania',
      'other': '$code',
    });
    return '$_temp0';
  }
}
