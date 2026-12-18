// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Hari Ini';

  @override
  String get tabRosary => 'Rosario';

  @override
  String get tabPrayers => 'Doa';

  @override
  String get tabMe => 'Saya';

  @override
  String get tabOffering => 'Persembahan';

  @override
  String get displayTitle => 'Ukuran huruf';

  @override
  String get displaySample => 'Salam Maria, penuh rahmat, Tuhan sertamu.';

  @override
  String get decreaseFont => 'Perkecil huruf';

  @override
  String get increaseFont => 'Perbesar huruf';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get accentTitle => 'Warna aksen';

  @override
  String get accentManto => 'Standar';

  @override
  String get accentRosa => 'Merah muda';

  @override
  String get accentVerde => 'Hijau';

  @override
  String get accentDourado => 'Emas';

  @override
  String get rosaryOptionsTitle => 'Pengaturan rosario';

  @override
  String get optOferecimento => 'Doa persembahan';

  @override
  String get optAbertura => 'Aku Percaya dan doa pembuka';

  @override
  String get optOMeuJesus => 'Ya Yesus yang baik (setelah Kemuliaan)';

  @override
  String get optAgradecimento => 'Doa syukur';

  @override
  String get optSalveRainha => 'Salam Ya Ratu';

  @override
  String get optAppliesNext => 'Berlaku mulai rosario berikutnya';

  @override
  String get rosaryToday => 'Rosario hari ini';

  @override
  String get rosaryPray => 'Berdoa rosario';

  @override
  String get rosaryContinue => 'Lanjutkan rosario';

  @override
  String get rosaryRestart => 'Mulai dari awal';

  @override
  String get rosaryOtherTitle => 'Mulai rosario lain?';

  @override
  String get rosaryOtherBody =>
      'Anda sedang di tengah rosario. Jika memulai yang lain, tempat Anda berhenti akan hilang.';

  @override
  String get rosaryOtherConfirm => 'Mulai yang lain';

  @override
  String get rosaryRestartTitle => 'Mulai dari awal?';

  @override
  String get rosaryRestartBody => 'Rosario kembali ke Tanda Salib.';

  @override
  String get cancel => 'Batal';

  @override
  String get rosaryOthers => 'Rosario lainnya';

  @override
  String get rosaryFull => 'Rosario lengkap';

  @override
  String get rosaryMercy => 'Koronka Kerahiman Ilahi';

  @override
  String get tapForNext => 'Ketuk untuk doa berikutnya';

  @override
  String get back => 'Kembali';

  @override
  String get backOnePrayer => 'Kembali satu doa';

  @override
  String get close => 'Tutup';

  @override
  String get rosaryDone => 'Rosario selesai';

  @override
  String get rosaryDoneText => 'Semoga Bunda Maria mendoakan Anda.';

  @override
  String get backHome => 'Kembali ke awal';

  @override
  String get prayAgain => 'Berdoa lagi';

  @override
  String get introLabel => 'Doa pembuka';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'Gembira',
      'luminosos': 'Terang',
      'dolorosos': 'Sedih',
      'other': 'Mulia',
    });
    String _temp1 = intl.Intl.selectLogic(n, {
      '1': 'Pertama',
      '2': 'Kedua',
      '3': 'Ketiga',
      '4': 'Keempat',
      'other': 'Kelima',
    });
    return 'Peristiwa $_temp0 $_temp1';
  }

  @override
  String aveOrdinal(int n) {
    return 'Salam Maria ke-$n';
  }

  @override
  String mercyDecade(int n) {
    return 'Puluhan ke-$n';
  }

  @override
  String beadOrdinal(int n) {
    return 'Manik ke-$n';
  }

  @override
  String get churchMode => 'Mode gereja';

  @override
  String get audioPlay => 'Berdoa dengan suara';

  @override
  String get audioPause => 'Jeda';

  @override
  String get voiceSection => 'Suara';

  @override
  String get audioEnabled => 'Berdoa dengan suara';

  @override
  String get voiceMale => 'Suara pria (Jon)';

  @override
  String get voiceFemale => 'Suara wanita (Victoria)';

  @override
  String get voicePreview => 'Dengarkan';

  @override
  String get speedTitle => 'Kecepatan doa';

  @override
  String get speedHint => 'Ke kiri lebih lambat, ke kanan lebih cepat.';

  @override
  String get sleepMusicTitle => 'Musik pengantar tidur';

  @override
  String get sleepMusicHint =>
      'Dimainkan pelan di bawah suara doa, hanya pada mode tidur.';

  @override
  String get sleepTrack1 => 'Gymnopédie No. 1 — Satie';

  @override
  String get sleepTrack2 => 'Prelude dalam C mayor — Bach';

  @override
  String get sleepTrack3 => 'Nocturne dalam E minor (anumerta) — Chopin';

  @override
  String get voicesGenerated => 'Suara dihasilkan oleh komputer.';

  @override
  String get widgetToday => 'Hari Ini';

  @override
  String get creditsVoices =>
      'Suara rosario: Jon dan Victoria, dihasilkan dengan ElevenLabs.';

  @override
  String get modeMenu => 'Mode rosario';

  @override
  String get modeNormal => 'Mode biasa';

  @override
  String get modeCar => 'Mode mobil';

  @override
  String get modeSleep => 'Mode tidur';

  @override
  String get rankSolemnity => 'Hari Raya';

  @override
  String get rankFeast => 'Pesta';

  @override
  String get rankMemorial => 'Peringatan Wajib';

  @override
  String get rankOptional => 'Peringatan Fakultatif';

  @override
  String get seasonAdvent => 'Masa Adven';

  @override
  String get seasonChristmas => 'Masa Natal';

  @override
  String get seasonOrdinary => 'Masa Biasa';

  @override
  String get seasonLent => 'Masa Prapaskah';

  @override
  String get seasonTriduum => 'Trihari Suci Paskah';

  @override
  String get seasonEaster => 'Masa Paskah';

  @override
  String seasonWeek(int n) {
    return 'Pekan ke-$n';
  }

  @override
  String sundayCycle(String c) {
    return 'Tahun $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Tahun $_temp0';
  }

  @override
  String get readingFirst => 'Bacaan pertama';

  @override
  String get readingPsalm => 'Mazmur';

  @override
  String get readingSecond => 'Bacaan kedua';

  @override
  String get readingGospel => 'Injil';

  @override
  String readingShort(String ref) {
    return 'bentuk singkat: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Peringatan fakultatif: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'hijau',
      'red': 'merah',
      'purple': 'ungu',
      'rose': 'merah muda',
      'other': 'putih',
    });
    return 'Warna liturgi: $_temp0';
  }

  @override
  String get readOnCnbb => 'Lihat bacaan hari ini di internet';

  @override
  String get linkFailed => 'Situs tidak dapat dibuka.';

  @override
  String get nextDays => 'Hari-hari berikutnya';

  @override
  String get liturgyToday => 'Liturgi hari ini';

  @override
  String get creditsCalendar =>
      'Kalender dihitung berdasarkan romcal (lisensi MIT).';

  @override
  String get creditsReadings =>
      'Rujukan bacaan dicocokkan dengan malbq/lectionary dan LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Cari doa';

  @override
  String get noPrayerFound => 'Tidak ada doa yang ditemukan.';

  @override
  String get favorites => 'Favorit';

  @override
  String get prayerNotFound => 'Doa tidak ditemukan.';

  @override
  String addFavorite(String title) {
    return 'Tandai $title sebagai favorit';
  }

  @override
  String removeFavorite(String title) {
    return 'Hapus $title dari favorit';
  }

  @override
  String get novenas => 'Novena';

  @override
  String get novenaStart => 'Mulai novena';

  @override
  String novenaDayOf(int n) {
    return 'Hari ke-$n dari 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'Saya sudah berdoa hari ke-$n';
  }

  @override
  String get novenaPrayedToday => 'Sudah didoakan hari ini';

  @override
  String get novenaDone => 'Novena selesai. Terpujilah Allah!';

  @override
  String novenaStartsOn(String date) {
    return 'Mulai $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'Sedang berjalan · hari ke-$n dari 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'Sedang berjalan · hari ini hari ke-$n dari 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · hari ke-$n dari 9';
  }

  @override
  String get novenaPray => 'Berdoa';

  @override
  String get novenaSwitchTitle => 'Ganti novena?';

  @override
  String novenaSwitchBody(String title) {
    return 'Anda sedang berdoa $title. Jika diganti, novena itu berhenti di hari yang sudah Anda capai.';
  }

  @override
  String get novenaSwitch => 'Ganti';

  @override
  String get novenaOpening => 'Untuk memulai';

  @override
  String get novenaClosingPrayer => 'Doa penutup';

  @override
  String get novenaStop => 'Hentikan novena ini';

  @override
  String get novenaStopTitle => 'Hentikan novena?';

  @override
  String get novenaStopBody =>
      'Kemajuan hari-hari yang sudah didoakan akan dihapus.';

  @override
  String get novenaStopConfirm => 'Hentikan';

  @override
  String get novenaNotFound => 'Novena tidak ditemukan.';

  @override
  String get saintOfDay => 'Orang kudus hari ini';

  @override
  String get readMore => 'Baca selengkapnya';

  @override
  String get readLess => 'Baca lebih sedikit';

  @override
  String get reminders => 'Pengingat';

  @override
  String get reminderRosary => 'Ingatkan rosario setiap hari';

  @override
  String reminderTime(String time) {
    return 'Waktu: $time';
  }

  @override
  String get reminderAngelus => 'Malaikat Tuhan pada tengah hari';

  @override
  String get reminderAngelusHint => 'Pada Masa Paskah, Ratu Surga.';

  @override
  String get reminderNovena => 'Ingatkan novena yang sedang berjalan';

  @override
  String get reminderNovenaHint => 'Setiap hari, sampai novena selesai.';

  @override
  String get reminderNovenaStart => 'Beri tahu saat novena dimulai';

  @override
  String get reminderNovenaStartHint =>
      'Pukul 9 pagi pada hari pertama setiap novena.';

  @override
  String get remindersOffInPhone =>
      'Pemberitahuan Rosario Vivo dimatikan di ponsel, sehingga pengingat tidak akan sampai.';

  @override
  String get remindersAllow => 'Izinkan pemberitahuan';

  @override
  String get remindersDenied =>
      'Untuk menerima pengingat, izinkan notifikasi Rosario Vivo di pengaturan ponsel.';

  @override
  String get reminderRosaryTitle => 'Waktunya rosario';

  @override
  String get reminderRosaryBody => 'Mari berdoa rosario hari ini?';

  @override
  String get reminderAngelusTitle => 'Malaikat Tuhan';

  @override
  String get reminderReginaTitle => 'Ratu Surga';

  @override
  String get reminderAngelusBody => 'Tengah hari: sejenak bersama Bunda Maria.';

  @override
  String get reminderNovenaBody => 'Saatnya berdoa hari novena Anda.';

  @override
  String get reminderNovenaStartTitle => 'Hari ini novena dimulai';

  @override
  String get notNow => 'Nanti saja';

  @override
  String get tipTitle => 'Memberi persembahan';

  @override
  String get tipIntro =>
      'Rosario Vivo gratis, tanpa iklan, dan tanpa pendaftaran, untuk semua orang. Jika aplikasi ini membantu Anda berdoa, Anda dapat membantu dengan persembahan, sebanyak yang Anda mau.';

  @override
  String get storeUnavailable =>
      'Tidak dapat terhubung ke toko saat ini. Periksa internet dan coba lagi.';

  @override
  String get offeringPending => 'Pembayaran sedang diproses. Terima kasih!';

  @override
  String get offeringInviteTitle =>
      'Apakah Rosario Vivo membantu Anda hari ini?';

  @override
  String get offeringInviteBody =>
      'Aplikasi ini gratis dan tanpa iklan. Sebuah persembahan membantu menjaganya tetap begitu.';

  @override
  String get offeringInviteOpen => 'Memberi persembahan';

  @override
  String get offeringLink => '💛 Memberi persembahan';

  @override
  String get offeringInviteChristmas =>
      'Selamat Natal yang kudus! Apakah Rosario Vivo menemani Anda tahun ini?';

  @override
  String get offeringInviteEaster =>
      'Selamat Paskah! Apakah Rosario Vivo membantu Anda di Pekan Suci ini?';

  @override
  String get offeringInviteAparecida =>
      'Santa Maria yang diangkat ke surga, doakanlah kami! Mau membantu Rosario Vivo?';

  @override
  String get offeringInviteNewYear =>
      'Selamat Tahun Baru bersama Maria! Mau membantu Rosario Vivo?';

  @override
  String get offeringInviteNovena =>
      'Novena selesai! Apakah Rosario Vivo membantu Anda selama sembilan hari ini?';

  @override
  String get offeringInviteRosaryDay =>
      'Hari ini pesta Santa Perawan Maria Ratu Rosario! Mau membantu Rosario Vivo?';

  @override
  String get offeringInviteRosaryMonth =>
      'Oktober, bulan Rosario! Apakah Rosario Vivo membantu Anda berdoa?';

  @override
  String get offeringInviteFatima =>
      'Bunda Maria dari Fatima meminta rosario setiap hari. Mau membantu Rosario Vivo?';

  @override
  String get offeringInviteMothersDay =>
      'Selamat Hari Ibu, bersama Bunda Allah! Mau membantu Rosario Vivo?';

  @override
  String get offeringInviteMaryMonth =>
      'Mei, bulan Maria! Apakah Rosario Vivo membantu Anda berdoa?';

  @override
  String get offeringInviteImmaculate =>
      'Maria Dikandung Tanpa Noda, doakanlah kami! Mau membantu Rosario Vivo?';

  @override
  String get offeringInvitePentecost =>
      'Datanglah, Roh Kudus! Mau membantu Rosario Vivo?';

  @override
  String get offeringInviteAnniversary =>
      'Sudah setahun kita berdoa bersama! Mau membantu Rosario Vivo?';

  @override
  String get offeringInviteFullRosary =>
      'Rosario lengkap! Sungguh berkat. Apakah Rosario Vivo membantu Anda hari ini?';

  @override
  String get milestoneDays7 => 'Sungguh berkat: 7 hari berdoa rosario! 🙏';

  @override
  String get milestoneDays30 => 'Sungguh berkat: 30 hari berdoa rosario! 🙏';

  @override
  String get milestoneRosaries100 =>
      'Sungguh berkat: 100 rosario telah didoakan! 🙏';

  @override
  String get shareApp => 'Bagikan Rosario Vivo';

  @override
  String shareText(String url) {
    return 'Saya berdoa rosario dengan Rosario Vivo: rosario dengan suara, liturgi hari ini, dan novena, gratis dan tanpa iklan. Unduh: $url';
  }

  @override
  String get rateApp => 'Beri nilai aplikasi';

  @override
  String get tipThanks => 'Tuhan memberkati Anda atas persembahan ini!';

  @override
  String get reportError => 'Laporkan kesalahan';

  @override
  String get monthCalendarOpen => 'Lihat sebulan penuh';

  @override
  String get monthPrevious => 'Bulan sebelumnya';

  @override
  String get monthNext => 'Bulan berikutnya';

  @override
  String get lifePlanTitle => 'Rencana Hidup Rohani';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bulan ini: $n hari berdoa rosario',
      one: 'Bulan ini: 1 hari berdoa rosario',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hari novena',
      one: '1 hari novena',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty =>
      'Saat Anda berdoa, hari-harinya akan muncul di sini.';

  @override
  String get lifePlanMarkRosary => 'rosario';

  @override
  String get lifePlanMarkNovena => 'novena';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get contentError =>
      'Isi ini tidak dapat dibuka. Coba lagi; jika terus terjadi, tutup dan buka kembali aplikasi.';

  @override
  String get termsOfUse => 'Ketentuan penggunaan';

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get reportErrorFallback => 'Tulis ke contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Domain publik';

  @override
  String get sacredArtZoom => 'Perbesar lukisan';

  @override
  String get audioChannelName => 'Rosario audio';

  @override
  String get remindersChannelName => 'Pengingat doa';

  @override
  String get sleepMusicLicense => 'Musik pengantar tidur';

  @override
  String get reportSubject => 'Rosario Vivo – kesalahan';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageAuto => 'Otomatis (bahasa ponsel)';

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
  String get calendarCountryTitle => 'Kalender negara';

  @override
  String get calendarAuto => 'Otomatis';

  @override
  String get calendarBrazil => 'Brasil';

  @override
  String get calendarRoman => 'Kalender Romawi Umum';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Meksiko',
      'CO': 'Kolombia',
      'AR': 'Argentina',
      'ES': 'Spanyol',
      'PE': 'Peru',
      'VE': 'Venezuela',
      'EC': 'Ekuador',
      'CL': 'Chili',
      'GT': 'Guatemala',
      'BO': 'Bolivia',
      'PY': 'Paraguay',
      'DO': 'Republik Dominika',
      'HN': 'Honduras',
      'CR': 'Kosta Rika',
      'SV': 'El Salvador',
      'NI': 'Nikaragua',
      'PA': 'Panama',
      'UY': 'Uruguay',
      'PR': 'Puerto Riko',
      'GQ': 'Guinea Khatulistiwa',
      'US': 'Amerika Serikat',
      'PT': 'Portugal',
      'AO': 'Angola',
      'MZ': 'Mozambik',
      'CV': 'Tanjung Verde',
      'GW': 'Guinea-Bissau',
      'ST': 'Sao Tome dan Principe',
      'TL': 'Timor Leste',
      'PH': 'Filipina',
      'NG': 'Nigeria',
      'IN': 'India',
      'UG': 'Uganda',
      'TZ': 'Tanzania',
      'KE': 'Kenya',
      'CA': 'Kanada',
      'GB': 'Britania Raya',
      'IE': 'Irlandia',
      'AU': 'Australia',
      'NZ': 'Selandia Baru',
      'GH': 'Ghana',
      'ZM': 'Zambia',
      'MW': 'Malawi',
      'ZA': 'Afrika Selatan',
      'FR': 'Prancis',
      'BE': 'Belgia',
      'CH': 'Swiss',
      'LU': 'Luksemburg',
      'HT': 'Haiti',
      'CD': 'RD Kongo',
      'CM': 'Kamerun',
      'CI': 'Pantai Gading',
      'MG': 'Madagaskar',
      'BI': 'Burundi',
      'RW': 'Rwanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benin',
      'GA': 'Gabon',
      'CG': 'Kongo-Brazzaville',
      'IT': 'Italia',
      'SM': 'San Marino',
      'VA': 'Vatikan',
      'PL': 'Polandia',
      'DE': 'Jerman',
      'AT': 'Austria',
      'LI': 'Liechtenstein',
      'ID': 'Indonesia',
      'VN': 'Vietnam',
      'KR': 'Korea Selatan',
      'HU': 'Hungaria',
      'NL': 'Belanda',
      'SR': 'Suriname',
      'HR': 'Kroasia',
      'BA': 'Bosnia dan Herzegovina',
      'SK': 'Slowakia',
      'LT': 'Lituania',
      'other': '$code',
    });
    return '$_temp0';
  }
}
