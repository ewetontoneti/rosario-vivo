// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Rosario Vivo';

  @override
  String get tabToday => '오늘';

  @override
  String get tabRosary => '묵주기도';

  @override
  String get tabPrayers => '기도문';

  @override
  String get tabMe => '나';

  @override
  String get tabOffering => '후원';

  @override
  String get displayTitle => '글자 크기';

  @override
  String get displaySample => '은총이 가득하신 마리아님, 기뻐하소서! 주님께서 함께 계시니.';

  @override
  String get decreaseFont => '글자 작게';

  @override
  String get increaseFont => '글자 크게';

  @override
  String get themeTitle => '화면 색';

  @override
  String get themeLight => '밝게';

  @override
  String get themeDark => '어둡게';

  @override
  String get themeSepia => '세피아';

  @override
  String get accentTitle => '강조 색';

  @override
  String get accentManto => '기본';

  @override
  String get accentRosa => '분홍';

  @override
  String get accentVerde => '초록';

  @override
  String get accentDourado => '금색';

  @override
  String get rosaryOptionsTitle => '묵주기도 설정';

  @override
  String get optOferecimento => '봉헌 기도';

  @override
  String get optAbertura => '사도 신경과 시작 기도';

  @override
  String get optOMeuJesus => '구원을 비는 기도 (영광송 다음)';

  @override
  String get optAgradecimento => '감사 기도';

  @override
  String get optSalveRainha => '성모 찬송';

  @override
  String get optAppliesNext => '다음 묵주기도부터 적용됩니다';

  @override
  String get rosaryToday => '오늘의 묵주기도';

  @override
  String get rosaryPray => '묵주기도 바치기';

  @override
  String get rosaryContinue => '묵주기도 이어서 하기';

  @override
  String get rosaryRestart => '처음부터 다시';

  @override
  String get rosaryOtherTitle => '다른 묵주기도를 시작할까요?';

  @override
  String get rosaryOtherBody => '지금 묵주기도를 하고 계십니다. 다른 묵주기도를 시작하면 멈춘 자리가 사라집니다.';

  @override
  String get rosaryOtherConfirm => '다른 것 시작';

  @override
  String get rosaryRestartTitle => '처음부터 다시 시작할까요?';

  @override
  String get rosaryRestartBody => '묵주기도가 성호경부터 다시 시작됩니다.';

  @override
  String get cancel => '취소';

  @override
  String get rosaryOthers => '다른 묵주기도';

  @override
  String get rosaryFull => '묵주기도 전체';

  @override
  String get rosaryMercy => '하느님 자비의 묵주기도';

  @override
  String get tapForNext => '다음 기도로 넘어가려면 화면을 누르세요';

  @override
  String get back => '뒤로';

  @override
  String get backOnePrayer => '한 기도 뒤로';

  @override
  String get close => '닫기';

  @override
  String get rosaryDone => '묵주기도를 마쳤습니다';

  @override
  String get rosaryDoneText => '성모님께서 당신을 위하여 빌어 주소서.';

  @override
  String get backHome => '처음으로';

  @override
  String get prayAgain => '다시 바치기';

  @override
  String get introLabel => '시작 기도';

  @override
  String mysteryOrdinal(String n, String set) {
    String _temp0 = intl.Intl.selectLogic(set, {
      'gozosos': '환희',
      'luminosos': '빛',
      'dolorosos': '고통',
      'other': '영광',
    });
    return '$_temp0의 신비 $n단';
  }

  @override
  String aveOrdinal(int n) {
    return '성모송 $n번째';
  }

  @override
  String mercyDecade(int n) {
    return '$n단';
  }

  @override
  String beadOrdinal(int n) {
    return '$n번째 알';
  }

  @override
  String get churchMode => '성당 모드';

  @override
  String get audioPlay => '목소리로 기도하기';

  @override
  String get audioPause => '일시 정지';

  @override
  String get voiceSection => '목소리';

  @override
  String get audioEnabled => '목소리로 기도하기';

  @override
  String get voiceMale => '남성 목소리 (Jon)';

  @override
  String get voiceFemale => '여성 목소리 (Victoria)';

  @override
  String get voicePreview => '들어 보기';

  @override
  String get speedTitle => '기도 속도';

  @override
  String get speedHint => '왼쪽은 느리게, 오른쪽은 빠르게.';

  @override
  String get sleepMusicTitle => '잠들 때 음악';

  @override
  String get sleepMusicHint => '목소리 아래에서 잔잔하게 흐르며, 잠자기 모드에서만 나옵니다.';

  @override
  String get sleepTrack1 => '짐노페디 1번 — 사티';

  @override
  String get sleepTrack2 => '전주곡 다장조 — 바흐';

  @override
  String get sleepTrack3 => '야상곡 마단조 (유작) — 쇼팽';

  @override
  String get voicesGenerated => '목소리는 컴퓨터로 만든 것입니다.';

  @override
  String get widgetToday => '오늘';

  @override
  String get creditsVoices =>
      '묵주기도 목소리: Jon과 Victoria(영어), ElevenLabs로 만들었습니다.';

  @override
  String get modeMenu => '묵주기도 모드';

  @override
  String get modeNormal => '일반 모드';

  @override
  String get modeCar => '운전 모드';

  @override
  String get modeSleep => '잠자기 모드';

  @override
  String get rankSolemnity => '대축일';

  @override
  String get rankFeast => '축일';

  @override
  String get rankMemorial => '기념일';

  @override
  String get rankOptional => '선택 기념일';

  @override
  String get seasonAdvent => '대림 시기';

  @override
  String get seasonChristmas => '성탄 시기';

  @override
  String get seasonOrdinary => '연중 시기';

  @override
  String get seasonLent => '사순 시기';

  @override
  String get seasonTriduum => '파스카 성삼일';

  @override
  String get seasonEaster => '부활 시기';

  @override
  String seasonWeek(int n) {
    return '$n주간';
  }

  @override
  String sundayCycle(String c) {
    String _temp0 = intl.Intl.selectLogic(c, {
      'A': '가',
      'B': '나',
      'C': '다',
      'other': '다',
    });
    return '$_temp0해';
  }

  @override
  String weekdayCycle(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {'1': '홀수', 'other': '짝수'});
    return '$_temp0해';
  }

  @override
  String get readingFirst => '제1독서';

  @override
  String get readingPsalm => '화답 시편';

  @override
  String get readingSecond => '제2독서';

  @override
  String get readingGospel => '복음';

  @override
  String readingShort(String ref) {
    return '짧은 형식: $ref';
  }

  @override
  String optionalMemorials(String names) {
    return '선택 기념일: $names';
  }

  @override
  String colorLabel(String color) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'green': '녹색',
      'red': '홍색',
      'purple': '보라색',
      'rose': '장미색',
      'other': '백색',
    });
    return '전례 색깔: $_temp0';
  }

  @override
  String get readOnCnbb => '매일미사에서 독서 읽기';

  @override
  String get linkFailed => '사이트를 열 수 없습니다.';

  @override
  String get nextDays => '다음 날들';

  @override
  String get liturgyToday => '오늘의 전례';

  @override
  String get creditsCalendar => '전례력은 romcal(MIT 라이선스)을 바탕으로 계산했습니다.';

  @override
  String get creditsReadings =>
      '독서 구절은 malbq/lectionary와 LiturgicalCalendarAPI로 대조했습니다.';

  @override
  String get searchPrayers => '기도문 찾기';

  @override
  String get noPrayerFound => '찾는 기도문이 없습니다.';

  @override
  String get favorites => '즐겨찾기';

  @override
  String get prayerNotFound => '기도문을 찾을 수 없습니다.';

  @override
  String addFavorite(String title) {
    return '$title을(를) 즐겨찾기에 추가';
  }

  @override
  String removeFavorite(String title) {
    return '$title을(를) 즐겨찾기에서 빼기';
  }

  @override
  String get novenas => '구일기도';

  @override
  String get novenaStart => '구일기도 시작하기';

  @override
  String novenaDayOf(int n) {
    return '$n일째 (9일 중)';
  }

  @override
  String novenaPrayedDay(int n) {
    return '$n일째 기도를 바쳤습니다';
  }

  @override
  String get novenaPrayedToday => '오늘 바쳤습니다';

  @override
  String get novenaDone => '구일기도를 마쳤습니다. 하느님, 찬미받으소서!';

  @override
  String novenaStartsOn(String date) {
    return '$date에 시작합니다';
  }

  @override
  String novenaInProgress(int n) {
    return '진행 중 · 9일 중 $n일째';
  }

  @override
  String novenaRunningNow(int n) {
    return '진행 중 · 오늘은 9일 중 $n일째';
  }

  @override
  String novenaCard(String title, int n) {
    return '$title · 9일 중 $n일째';
  }

  @override
  String get novenaPray => '기도하기';

  @override
  String get novenaSwitchTitle => '다른 구일기도로 바꿀까요?';

  @override
  String novenaSwitchBody(String title) {
    return '지금 $title을(를) 바치고 있습니다. 바꾸면 지금 날짜에서 멈춥니다.';
  }

  @override
  String get novenaSwitch => '바꾸기';

  @override
  String get novenaOpening => '시작 기도';

  @override
  String get novenaClosingPrayer => '마침 기도';

  @override
  String get novenaStop => '이 구일기도 그만두기';

  @override
  String get novenaStopTitle => '구일기도를 그만둘까요?';

  @override
  String get novenaStopBody => '이미 바친 날의 기록이 지워집니다.';

  @override
  String get novenaStopConfirm => '그만두기';

  @override
  String get novenaNotFound => '구일기도를 찾을 수 없습니다.';

  @override
  String get saintOfDay => '오늘의 성인';

  @override
  String get readMore => '더 보기';

  @override
  String get readLess => '접기';

  @override
  String get reminders => '알림';

  @override
  String get reminderRosary => '날마다 묵주기도 알림';

  @override
  String reminderTime(String time) {
    return '시간: $time';
  }

  @override
  String get reminderAngelus => '정오 삼종 기도';

  @override
  String get reminderAngelusHint => '부활 시기에는 하늘의 모후 기도를 바칩니다.';

  @override
  String get reminderNovena => '진행 중인 구일기도 알림';

  @override
  String get reminderNovenaHint => '구일기도가 끝날 때까지 날마다 알려 드립니다.';

  @override
  String get reminderNovenaStart => '구일기도 시작 알림';

  @override
  String get reminderNovenaStartHint => '구일기도 첫날 오전 9시에 알려 드립니다.';

  @override
  String get remindersOffInPhone =>
      '휴대전화에서 Rosario Vivo의 알림이 꺼져 있어 알림이 도착하지 않습니다.';

  @override
  String get remindersAllow => '알림 허용';

  @override
  String get remindersDenied => '알림을 받으려면 휴대전화 설정에서 Rosario Vivo의 알림을 허용해 주세요.';

  @override
  String get reminderRosaryTitle => '묵주기도 시간';

  @override
  String get reminderRosaryBody => '오늘의 묵주기도를 바칠까요?';

  @override
  String get reminderAngelusTitle => '삼종 기도';

  @override
  String get reminderReginaTitle => '하늘의 모후';

  @override
  String get reminderAngelusBody => '정오입니다. 성모님과 함께하는 잠깐의 시간.';

  @override
  String get reminderNovenaBody => '구일기도를 바칠 시간입니다.';

  @override
  String get reminderNovenaStartTitle => '오늘 구일기도가 시작됩니다';

  @override
  String get notNow => '나중에';

  @override
  String get tipTitle => '후원하기';

  @override
  String get tipIntro =>
      'Rosario Vivo는 광고도 가입도 없이 모두에게 무료입니다. 기도에 도움이 되셨다면 원하실 때마다 후원으로 함께해 주세요.';

  @override
  String get storeUnavailable => '지금은 스토어에 연결할 수 없습니다. 인터넷을 확인하고 다시 시도해 주세요.';

  @override
  String get offeringPending => '결제를 확인하고 있습니다. 감사합니다!';

  @override
  String get offeringInviteTitle => '오늘 Rosario Vivo가 도움이 되셨나요?';

  @override
  String get offeringInviteBody => '무료이고 광고도 없습니다. 후원이 이를 이어 가게 합니다.';

  @override
  String get offeringInviteOpen => '후원하기';

  @override
  String get offeringLink => '💛 후원하기';

  @override
  String get offeringInviteChristmas => '즐거운 성탄 되세요! 올해 Rosario Vivo가 함께했나요?';

  @override
  String get offeringInviteEaster =>
      '주님 부활 축하드립니다! 이번 성주간에 Rosario Vivo가 도움이 되셨나요?';

  @override
  String get offeringInviteAparecida =>
      '오늘은 한국 교회의 수호자, 원죄 없이 잉태되신 성모 마리아 대축일입니다. 저희를 위하여 빌어 주소서! Rosario Vivo를 후원해 주시겠어요?';

  @override
  String get offeringInviteNewYear =>
      '마리아와 함께하는 새해 되세요! Rosario Vivo를 후원해 주시겠어요?';

  @override
  String get offeringInviteNovena =>
      '구일기도를 마쳤습니다! 9일 동안 Rosario Vivo가 도움이 되셨나요?';

  @override
  String get offeringInviteRosaryDay =>
      '오늘은 묵주기도의 성모 마리아 기념일입니다! Rosario Vivo를 후원해 주시겠어요?';

  @override
  String get offeringInviteRosaryMonth =>
      '10월, 묵주기도 성월입니다! Rosario Vivo가 기도에 도움이 되나요?';

  @override
  String get offeringInviteFatima =>
      '파티마의 성모님은 날마다 묵주기도를 바치라고 하셨습니다. Rosario Vivo를 후원해 주시겠어요?';

  @override
  String get offeringInviteMothersDay =>
      '어버이날, 하느님의 어머니와 함께하세요! Rosario Vivo를 후원해 주시겠어요?';

  @override
  String get offeringInviteMaryMonth =>
      '5월, 성모 성월입니다! Rosario Vivo가 기도에 도움이 되나요?';

  @override
  String get offeringInviteImmaculate =>
      '원죄 없이 잉태되신 마리아님, 저희를 위하여 빌어 주소서! Rosario Vivo를 후원해 주시겠어요?';

  @override
  String get offeringInvitePentecost => '오소서, 성령님! Rosario Vivo를 후원해 주시겠어요?';

  @override
  String get offeringInviteAnniversary =>
      '함께 기도한 지 어느새 한 해입니다! Rosario Vivo를 후원해 주시겠어요?';

  @override
  String get offeringInviteFullRosary =>
      '묵주기도 전체를 바치셨습니다! 큰 축복입니다. 오늘 Rosario Vivo가 도움이 되셨나요?';

  @override
  String get milestoneDays7 => '큰 축복입니다. 7일 동안 묵주기도를 바치셨습니다! 🙏';

  @override
  String get milestoneDays30 => '큰 축복입니다. 30일 동안 묵주기도를 바치셨습니다! 🙏';

  @override
  String get milestoneRosaries100 => '큰 축복입니다. 묵주기도를 100번 바치셨습니다! 🙏';

  @override
  String get shareApp => 'Rosario Vivo 공유하기';

  @override
  String shareText(String url) {
    return '저는 Rosario Vivo로 묵주기도를 바치고 있어요. 목소리 묵주기도, 오늘의 전례, 구일기도까지 무료에 광고도 없습니다. 내려받기: $url';
  }

  @override
  String get rateApp => '앱 평가하기';

  @override
  String get tipThanks => '후원해 주셔서 감사합니다. 하느님께서 갚아 주시기를 빕니다!';

  @override
  String get reportError => '오류 신고하기';

  @override
  String get monthCalendarOpen => '한 달 전체 보기';

  @override
  String get monthPrevious => '지난달';

  @override
  String get monthNext => '다음 달';

  @override
  String get lifePlanTitle => '기도 생활 기록';

  @override
  String lifePlanRosaryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '이번 달: 묵주기도 $n일',
      one: '이번 달: 묵주기도 1일',
    );
    return '$_temp0';
  }

  @override
  String lifePlanNovenaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '구일기도 $n일',
      one: '구일기도 1일',
    );
    return '$_temp0';
  }

  @override
  String get lifePlanEmpty => '기도를 바치면 날짜가 여기에 나타납니다.';

  @override
  String get lifePlanMarkRosary => '묵주기도';

  @override
  String get lifePlanMarkNovena => '구일기도';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get contentError => '내용을 열 수 없습니다. 다시 시도하고, 계속되면 앱을 닫았다가 다시 열어 주세요.';

  @override
  String get termsOfUse => '이용 약관';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get reportErrorFallback => 'contato@tonetisistemas.com.br로 메일을 보내 주세요';

  @override
  String get publicDomain => '퍼블릭 도메인';

  @override
  String get sacredArtZoom => '그림 확대';

  @override
  String get audioChannelName => '오디오 묵주기도';

  @override
  String get remindersChannelName => '기도 알림';

  @override
  String get sleepMusicLicense => '잠들 때 음악';

  @override
  String get reportSubject => 'Rosario Vivo – 오류 신고';

  @override
  String get languageTitle => '언어';

  @override
  String get languageAuto => '자동 (휴대전화 언어)';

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
  String get calendarCountryTitle => '전례력 국가';

  @override
  String get calendarAuto => '자동';

  @override
  String get calendarBrazil => '브라질';

  @override
  String get calendarRoman => '로마 보편 전례력';

  @override
  String calendarCountryName(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'MX': '멕시코',
      'CO': '콜롬비아',
      'AR': '아르헨티나',
      'ES': '스페인',
      'PE': '페루',
      'VE': '베네수엘라',
      'EC': '에콰도르',
      'CL': '칠레',
      'GT': '과테말라',
      'BO': '볼리비아',
      'PY': '파라과이',
      'DO': '도미니카 공화국',
      'HN': '온두라스',
      'CR': '코스타리카',
      'SV': '엘살바도르',
      'NI': '니카라과',
      'PA': '파나마',
      'UY': '우루과이',
      'PR': '푸에르토리코',
      'GQ': '적도 기니',
      'US': '미국',
      'PT': '포르투갈',
      'AO': '앙골라',
      'MZ': '모잠비크',
      'CV': '카보베르데',
      'GW': '기니비사우',
      'ST': '상투메 프린시페',
      'TL': '동티모르',
      'PH': '필리핀',
      'NG': '나이지리아',
      'IN': '인도',
      'UG': '우간다',
      'TZ': '탄자니아',
      'KE': '케냐',
      'CA': '캐나다',
      'GB': '영국',
      'IE': '아일랜드',
      'AU': '오스트레일리아',
      'NZ': '뉴질랜드',
      'GH': '가나',
      'ZM': '잠비아',
      'MW': '말라위',
      'ZA': '남아프리카 공화국',
      'FR': '프랑스',
      'BE': '벨기에',
      'CH': '스위스',
      'LU': '룩셈부르크',
      'HT': '아이티',
      'CD': '콩고 민주 공화국',
      'CM': '카메룬',
      'CI': '코트디부아르',
      'MG': '마다가스카르',
      'BI': '부룬디',
      'RW': '르완다',
      'BF': '부르키나파소',
      'SN': '세네갈',
      'TG': '토고',
      'BJ': '베냉',
      'GA': '가봉',
      'CG': '콩고 공화국',
      'IT': '이탈리아',
      'SM': '산마리노',
      'VA': '바티칸',
      'PL': '폴란드',
      'DE': '독일',
      'AT': '오스트리아',
      'LI': '리히텐슈타인',
      'ID': '인도네시아',
      'VN': '베트남',
      'KR': '대한민국',
      'HU': '헝가리',
      'NL': '네덜란드',
      'SR': '수리남',
      'HR': '크로아티아',
      'BA': '보스니아 헤르체고비나',
      'SK': '슬로바키아',
      'LT': '리투아니아',
      'other': '$code',
    });
    return '$_temp0';
  }
}
