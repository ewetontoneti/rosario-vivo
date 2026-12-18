// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => 'Hôm nay';

  @override
  String get tabRosary => 'Kinh Mân Côi';

  @override
  String get tabPrayers => 'Kinh nguyện';

  @override
  String get tabMe => 'Tôi';

  @override
  String get tabOffering => 'Dâng góp';

  @override
  String get displayTitle => 'Cỡ chữ';

  @override
  String get displaySample =>
      'Kính mừng Maria đầy ơn phúc, Đức Chúa Trời ở cùng Bà.';

  @override
  String get decreaseFont => 'Giảm cỡ chữ';

  @override
  String get increaseFont => 'Tăng cỡ chữ';

  @override
  String get themeTitle => 'Giao diện';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get themeSepia => 'Màu giấy cũ';

  @override
  String get accentTitle => 'Màu nhấn';

  @override
  String get accentManto => 'Mặc định';

  @override
  String get accentRosa => 'Hồng';

  @override
  String get accentVerde => 'Xanh lá';

  @override
  String get accentDourado => 'Vàng đồng';

  @override
  String get rosaryOptionsTitle => 'Tùy chỉnh chuỗi Mân Côi';

  @override
  String get optOferecimento => 'Lời dâng';

  @override
  String get optAbertura => 'Kinh Tin Kính và các kinh mở đầu';

  @override
  String get optOMeuJesus => 'Lạy Chúa Giêsu (sau kinh Sáng danh)';

  @override
  String get optAgradecimento => 'Lời tạ ơn';

  @override
  String get optSalveRainha => 'Kinh Lạy Nữ Vương';

  @override
  String get optAppliesNext => 'Có hiệu lực từ chuỗi Mân Côi kế tiếp';

  @override
  String get rosaryToday => 'Chuỗi Mân Côi hôm nay';

  @override
  String get rosaryPray => 'Lần hạt';

  @override
  String get rosaryContinue => 'Tiếp tục lần hạt';

  @override
  String get rosaryRestart => 'Bắt đầu lại';

  @override
  String get rosaryOtherTitle => 'Bắt đầu chuỗi khác?';

  @override
  String get rosaryOtherBody =>
      'Bạn đang lần hạt dở dang. Nếu bắt đầu chuỗi khác, chỗ đã dừng sẽ mất.';

  @override
  String get rosaryOtherConfirm => 'Bắt đầu chuỗi khác';

  @override
  String get rosaryRestartTitle => 'Bắt đầu lại từ đầu?';

  @override
  String get rosaryRestartBody => 'Chuỗi Mân Côi sẽ quay về Dấu Thánh Giá.';

  @override
  String get cancel => 'Hủy';

  @override
  String get rosaryOthers => 'Các chuỗi khác';

  @override
  String get rosaryFull => 'Mân Côi trọn bộ';

  @override
  String get rosaryMercy => 'Chuỗi Lòng Thương Xót';

  @override
  String get tapForNext => 'Chạm để sang kinh kế tiếp';

  @override
  String get back => 'Quay lại';

  @override
  String get backOnePrayer => 'Lùi một kinh';

  @override
  String get close => 'Đóng';

  @override
  String get rosaryDone => 'Đã hoàn tất chuỗi Mân Côi';

  @override
  String get rosaryDoneText => 'Xin Đức Mẹ cầu thay nguyện giúp bạn.';

  @override
  String get backHome => 'Về trang đầu';

  @override
  String get prayAgain => 'Lần hạt lại';

  @override
  String get introLabel => 'Các kinh mở đầu';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': 'Vui',
      'luminosos': 'Sáng',
      'dolorosos': 'Thương',
      'other': 'Mừng',
    });
    String _temp1 = intl.Intl.selectLogic(n, {
      '1': 'nhất',
      '2': 'hai',
      '3': 'ba',
      '4': 'tư',
      'other': 'năm',
    });
    return 'Sự $_temp0 thứ $_temp1';
  }

  @override
  String aveOrdinal(int n) {
    return 'Kinh Kính Mừng thứ $n';
  }

  @override
  String mercyDecade(int n) {
    return 'Chục thứ $n';
  }

  @override
  String beadOrdinal(int n) {
    return 'Hạt thứ $n';
  }

  @override
  String get churchMode => 'Chế độ nhà thờ';

  @override
  String get audioPlay => 'Đọc kinh bằng giọng nói';

  @override
  String get audioPause => 'Tạm dừng';

  @override
  String get voiceSection => 'Giọng đọc';

  @override
  String get audioEnabled => 'Đọc kinh bằng giọng nói';

  @override
  String get voiceMale => 'Giọng nam (Jon)';

  @override
  String get voiceFemale => 'Giọng nữ (Victoria)';

  @override
  String get voicePreview => 'Nghe thử';

  @override
  String get speedTitle => 'Tốc độ đọc kinh';

  @override
  String get speedHint => 'Bên trái chậm hơn, bên phải nhanh hơn.';

  @override
  String get sleepMusicTitle => 'Nhạc ru ngủ';

  @override
  String get sleepMusicHint =>
      'Phát nhẹ phía dưới giọng đọc, chỉ ở chế độ ngủ.';

  @override
  String get sleepTrack1 => 'Gymnopédie số 1 — Satie';

  @override
  String get sleepTrack2 => 'Khúc dạo đầu Đô trưởng — Bach';

  @override
  String get sleepTrack3 => 'Nocturne Mi thứ (di cảo) — Chopin';

  @override
  String get voicesGenerated => 'Các giọng đọc được tạo bằng máy tính.';

  @override
  String get widgetToday => 'Hôm nay';

  @override
  String get creditsVoices =>
      'Giọng đọc kinh: Jon và Victoria (tiếng Anh), tạo bằng ElevenLabs.';

  @override
  String get modeMenu => 'Các chế độ lần hạt';

  @override
  String get modeNormal => 'Chế độ thường';

  @override
  String get modeCar => 'Chế độ lái xe';

  @override
  String get modeSleep => 'Chế độ ngủ';

  @override
  String get rankSolemnity => 'Lễ trọng';

  @override
  String get rankFeast => 'Lễ kính';

  @override
  String get rankMemorial => 'Lễ nhớ';

  @override
  String get rankOptional => 'Lễ nhớ tùy ý';

  @override
  String get seasonAdvent => 'Mùa Vọng';

  @override
  String get seasonChristmas => 'Mùa Giáng Sinh';

  @override
  String get seasonOrdinary => 'Mùa Thường Niên';

  @override
  String get seasonLent => 'Mùa Chay';

  @override
  String get seasonTriduum => 'Tam Nhật Vượt Qua';

  @override
  String get seasonEaster => 'Mùa Phục Sinh';

  @override
  String seasonWeek(int n) {
    return 'Tuần $n';
  }

  @override
  String sundayCycle(String c) {
    return 'Năm $c';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': 'I', 'other': 'II'});
    return 'Năm $_temp0';
  }

  @override
  String get readingFirst => 'Bài đọc 1';

  @override
  String get readingPsalm => 'Thánh vịnh';

  @override
  String get readingSecond => 'Bài đọc 2';

  @override
  String get readingGospel => 'Tin Mừng';

  @override
  String readingShort(String ref) {
    return 'bản vắn: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return 'Lễ nhớ tùy ý: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': 'xanh',
      'red': 'đỏ',
      'purple': 'tím',
      'rose': 'hồng',
      'other': 'trắng',
    });
    return 'Màu phụng vụ: $_temp0';
  }

  @override
  String get readOnCnbb => 'Đọc các bài đọc hôm nay trên mạng';

  @override
  String get linkFailed => 'Không mở được trang web.';

  @override
  String get nextDays => 'Những ngày tới';

  @override
  String get liturgyToday => 'Phụng vụ hôm nay';

  @override
  String get creditsCalendar =>
      'Lịch được tính dựa trên romcal (giấy phép MIT).';

  @override
  String get creditsReadings =>
      'Các tham chiếu bài đọc được đối chiếu với malbq/lectionary và LiturgicalCalendarAPI.';

  @override
  String get searchPrayers => 'Tìm kinh';

  @override
  String get noPrayerFound => 'Không tìm thấy kinh nào.';

  @override
  String get favorites => 'Yêu thích';

  @override
  String get prayerNotFound => 'Không tìm thấy kinh.';

  @override
  String addFavorite(String title) {
    return 'Đánh dấu $title là yêu thích';
  }

  @override
  String removeFavorite(String title) {
    return 'Bỏ $title khỏi mục yêu thích';
  }

  @override
  String get novenas => 'Cửu nhật';

  @override
  String get novenaStart => 'Bắt đầu cửu nhật';

  @override
  String novenaDayOf(int n) {
    return 'Ngày $n trên 9';
  }

  @override
  String novenaPrayedDay(int n) {
    return 'Tôi đã đọc ngày $n';
  }

  @override
  String get novenaPrayedToday => 'Đã đọc hôm nay';

  @override
  String get novenaDone => 'Đã hoàn tất cửu nhật. Tạ ơn Chúa!';

  @override
  String novenaStartsOn(String date) {
    return 'Bắt đầu vào $date';
  }

  @override
  String novenaInProgress(int n) {
    return 'Đang đọc · ngày $n trên 9';
  }

  @override
  String novenaRunningNow(int n) {
    return 'Đang đọc · hôm nay là ngày $n trên 9';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · ngày $n trên 9';
  }

  @override
  String get novenaPray => 'Đọc kinh';

  @override
  String get novenaSwitchTitle => 'Đổi cửu nhật?';

  @override
  String novenaSwitchBody(String title) {
    return 'Bạn đang đọc $title. Nếu đổi, cửu nhật này sẽ dừng ở ngày hiện tại.';
  }

  @override
  String get novenaSwitch => 'Đổi';

  @override
  String get novenaOpening => 'Để bắt đầu';

  @override
  String get novenaClosingPrayer => 'Kinh kết thúc';

  @override
  String get novenaStop => 'Dừng cửu nhật này';

  @override
  String get novenaStopTitle => 'Dừng cửu nhật?';

  @override
  String get novenaStopBody => 'Tiến độ các ngày đã đọc sẽ bị xóa.';

  @override
  String get novenaStopConfirm => 'Dừng';

  @override
  String get novenaNotFound => 'Không tìm thấy cửu nhật.';

  @override
  String get saintOfDay => 'Thánh trong ngày';

  @override
  String get readMore => 'Đọc thêm';

  @override
  String get readLess => 'Thu gọn';

  @override
  String get reminders => 'Nhắc nhở';

  @override
  String get reminderRosary => 'Nhắc lần hạt mỗi ngày';

  @override
  String reminderTime(String time) {
    return 'Giờ: $time';
  }

  @override
  String get reminderAngelus => 'Kinh Truyền Tin lúc giữa trưa';

  @override
  String get reminderAngelusHint =>
      'Trong Mùa Phục Sinh là kinh Lạy Nữ Vương Thiên Đàng.';

  @override
  String get reminderNovena => 'Nhắc cửu nhật đang đọc';

  @override
  String get reminderNovenaHint => 'Mỗi ngày, cho đến khi kết thúc cửu nhật.';

  @override
  String get reminderNovenaStart => 'Báo khi một cửu nhật bắt đầu';

  @override
  String get reminderNovenaStartHint =>
      'Lúc 9 giờ sáng ngày đầu tiên của mỗi cửu nhật.';

  @override
  String get remindersOffInPhone =>
      'Thông báo của Rosario Vivo đang bị tắt trên điện thoại, nên các lời nhắc sẽ không đến được.';

  @override
  String get remindersAllow => 'Cho phép thông báo';

  @override
  String get remindersDenied =>
      'Để nhận lời nhắc, hãy cho phép thông báo của Rosario Vivo trong phần cài đặt điện thoại.';

  @override
  String get reminderRosaryTitle => 'Đến giờ lần hạt';

  @override
  String get reminderRosaryBody => 'Mình cùng lần hạt hôm nay nhé?';

  @override
  String get reminderAngelusTitle => 'Kinh Truyền Tin';

  @override
  String get reminderReginaTitle => 'Lạy Nữ Vương Thiên Đàng';

  @override
  String get reminderAngelusBody => 'Giữa trưa: một phút bên Đức Mẹ.';

  @override
  String get reminderNovenaBody => 'Đến giờ đọc ngày cửu nhật của bạn.';

  @override
  String get reminderNovenaStartTitle => 'Hôm nay bắt đầu một cửu nhật';

  @override
  String get notNow => 'Để sau';

  @override
  String get tipTitle => 'Dâng góp';

  @override
  String get tipIntro =>
      'Rosario Vivo miễn phí, không quảng cáo và không cần đăng ký, dành cho mọi người. Nếu ứng dụng giúp bạn cầu nguyện, bạn có thể giúp bằng một khoản dâng góp, bao nhiêu lần tùy ý.';

  @override
  String get storeUnavailable =>
      'Hiện chưa kết nối được với cửa hàng ứng dụng. Hãy kiểm tra mạng và thử lại.';

  @override
  String get offeringPending => 'Giao dịch đang được xử lý. Xin cảm ơn!';

  @override
  String get offeringInviteTitle =>
      'Rosario Vivo có giúp ích cho bạn hôm nay không?';

  @override
  String get offeringInviteBody =>
      'Ứng dụng miễn phí và không quảng cáo. Một khoản dâng góp giúp giữ được điều đó.';

  @override
  String get offeringInviteOpen => 'Dâng góp';

  @override
  String get offeringLink => '💛 Dâng góp';

  @override
  String get offeringInviteChristmas =>
      'Chúc mừng Giáng Sinh bình an! Rosario Vivo có đồng hành với bạn trong năm qua không?';

  @override
  String get offeringInviteEaster =>
      'Chúc mừng Phục Sinh! Rosario Vivo có giúp bạn trong Tuần Thánh này không?';

  @override
  String get offeringInviteAparecida =>
      'Hôm nay mừng lễ Đức Mẹ Lên Trời. Đức Mẹ La Vang, cầu cho chúng con! Bạn có muốn giúp Rosario Vivo không?';

  @override
  String get offeringInviteNewYear =>
      'Chúc mừng năm mới bên Đức Mẹ! Bạn có muốn giúp Rosario Vivo không?';

  @override
  String get offeringInviteNovena =>
      'Đã hoàn tất cửu nhật! Rosario Vivo có giúp bạn trong chín ngày qua không?';

  @override
  String get offeringInviteRosaryDay =>
      'Hôm nay là lễ Đức Mẹ Mân Côi! Bạn có muốn giúp Rosario Vivo không?';

  @override
  String get offeringInviteRosaryMonth =>
      'Tháng Mười, tháng Mân Côi! Rosario Vivo có giúp bạn cầu nguyện không?';

  @override
  String get offeringInviteFatima =>
      'Đức Mẹ Fatima đã xin chúng ta lần hạt mỗi ngày. Bạn có muốn giúp Rosario Vivo không?';

  @override
  String get offeringInviteMothersDay =>
      'Chúc mừng Ngày của Mẹ, cùng với Mẹ Thiên Chúa! Bạn có muốn giúp Rosario Vivo không?';

  @override
  String get offeringInviteMaryMonth =>
      'Tháng Năm, tháng kính Đức Mẹ! Rosario Vivo có giúp bạn cầu nguyện không?';

  @override
  String get offeringInviteImmaculate =>
      'Đức Mẹ Vô Nhiễm Nguyên Tội, cầu cho chúng con! Bạn có muốn giúp Rosario Vivo không?';

  @override
  String get offeringInvitePentecost =>
      'Lạy Chúa Thánh Thần, xin ngự đến! Bạn có muốn giúp Rosario Vivo không?';

  @override
  String get offeringInviteAnniversary =>
      'Chúng ta đã cầu nguyện cùng nhau được một năm! Bạn có muốn giúp Rosario Vivo không?';

  @override
  String get offeringInviteFullRosary =>
      'Trọn một chuỗi Mân Côi! Thật là phúc lành. Rosario Vivo có giúp bạn hôm nay không?';

  @override
  String get milestoneDays7 => 'Thật là phúc lành: 7 ngày lần hạt! 🙏';

  @override
  String get milestoneDays30 => 'Thật là phúc lành: 30 ngày lần hạt! 🙏';

  @override
  String get milestoneRosaries100 =>
      'Thật là phúc lành: đã lần hạt 100 chuỗi! 🙏';

  @override
  String get shareApp => 'Chia sẻ Rosario Vivo';

  @override
  String shareText(String url) {
    return 'Tôi đang lần hạt Mân Côi với Rosario Vivo: lần hạt có giọng đọc, phụng vụ hằng ngày và cửu nhật, miễn phí và không quảng cáo. Tải về: $url';
  }

  @override
  String get rateApp => 'Đánh giá ứng dụng';

  @override
  String get tipThanks => 'Xin Chúa trả công bội hậu cho tấm lòng của bạn!';

  @override
  String get reportError => 'Báo lỗi';

  @override
  String get monthCalendarOpen => 'Xem cả tháng';

  @override
  String get monthPrevious => 'Tháng trước';

  @override
  String get monthNext => 'Tháng sau';

  @override
  String get lifePlanTitle => 'Kế hoạch đời sống';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tháng này: $n ngày lần hạt',
      one: 'Tháng này: 1 ngày lần hạt',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ngày cửu nhật',
      one: '1 ngày cửu nhật',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => 'Khi bạn cầu nguyện, các ngày sẽ hiện ở đây.';

  @override
  String get lifePlanMarkRosary => 'Mân Côi';

  @override
  String get lifePlanMarkNovena => 'cửu nhật';

  @override
  String get tryAgain => 'Thử lại';

  @override
  String get contentError =>
      'Không mở được nội dung này. Hãy thử lại; nếu vẫn lỗi, hãy đóng và mở lại ứng dụng.';

  @override
  String get termsOfUse => 'Điều khoản sử dụng';

  @override
  String get privacyPolicy => 'Chính sách bảo mật';

  @override
  String get reportErrorFallback =>
      'Hãy viết thư tới contato@tonetisistemas.com.br';

  @override
  String get publicDomain => 'Phạm vi công cộng';

  @override
  String get sacredArtZoom => 'Phóng to bức tranh';

  @override
  String get audioChannelName => 'Lần hạt bằng âm thanh';

  @override
  String get remindersChannelName => 'Nhắc nhở cầu nguyện';

  @override
  String get sleepMusicLicense => 'Nhạc ru ngủ';

  @override
  String get reportSubject => 'Rosario Vivo – lỗi';

  @override
  String get languageTitle => 'Ngôn ngữ';

  @override
  String get languageAuto => 'Tự động (ngôn ngữ của điện thoại)';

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
  String get calendarCountryTitle => 'Lịch của quốc gia';

  @override
  String get calendarAuto => 'Tự động';

  @override
  String get calendarBrazil => 'Brazil';

  @override
  String get calendarRoman => 'Lịch Rôma chung';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': 'Mexico',
      'CO': 'Colombia',
      'AR': 'Argentina',
      'ES': 'Tây Ban Nha',
      'PE': 'Peru',
      'VE': 'Venezuela',
      'EC': 'Ecuador',
      'CL': 'Chile',
      'GT': 'Guatemala',
      'BO': 'Bolivia',
      'PY': 'Paraguay',
      'DO': 'Cộng hòa Dominica',
      'HN': 'Honduras',
      'CR': 'Costa Rica',
      'SV': 'El Salvador',
      'NI': 'Nicaragua',
      'PA': 'Panama',
      'UY': 'Uruguay',
      'PR': 'Puerto Rico',
      'GQ': 'Guinea Xích Đạo',
      'US': 'Hoa Kỳ',
      'PT': 'Bồ Đào Nha',
      'AO': 'Angola',
      'MZ': 'Mozambique',
      'CV': 'Cabo Verde',
      'GW': 'Guinea-Bissau',
      'ST': 'São Tomé và Príncipe',
      'TL': 'Đông Timor',
      'PH': 'Philippines',
      'NG': 'Nigeria',
      'IN': 'Ấn Độ',
      'UG': 'Uganda',
      'TZ': 'Tanzania',
      'KE': 'Kenya',
      'CA': 'Canada',
      'GB': 'Vương quốc Anh',
      'IE': 'Ireland',
      'AU': 'Úc',
      'NZ': 'New Zealand',
      'GH': 'Ghana',
      'ZM': 'Zambia',
      'MW': 'Malawi',
      'ZA': 'Nam Phi',
      'FR': 'Pháp',
      'BE': 'Bỉ',
      'CH': 'Thụy Sĩ',
      'LU': 'Luxembourg',
      'HT': 'Haiti',
      'CD': 'CHDC Congo',
      'CM': 'Cameroon',
      'CI': 'Bờ Biển Ngà',
      'MG': 'Madagascar',
      'BI': 'Burundi',
      'RW': 'Rwanda',
      'BF': 'Burkina Faso',
      'SN': 'Senegal',
      'TG': 'Togo',
      'BJ': 'Benin',
      'GA': 'Gabon',
      'CG': 'Congo-Brazzaville',
      'IT': 'Ý',
      'SM': 'San Marino',
      'VA': 'Thành Vatican',
      'PL': 'Ba Lan',
      'DE': 'Đức',
      'AT': 'Áo',
      'LI': 'Liechtenstein',
      'ID': 'Indonesia',
      'VN': 'Việt Nam',
      'KR': 'Hàn Quốc',
      'HU': 'Hungary',
      'NL': 'Hà Lan',
      'SR': 'Suriname',
      'HR': 'Croatia',
      'BA': 'Bosnia và Herzegovina',
      'SK': 'Slovakia',
      'LT': 'Litva',
      'other': '$code',
    });
    return '$_temp0';
  }
}
