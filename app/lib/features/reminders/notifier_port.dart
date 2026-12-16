import 'dart:async';

import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';

/// Os avisos do aparelho. Nos testes entra uma versão falsa.
abstract class NotifierPort {
  Future<bool> requestPermission();
  Future<bool> permissionGranted();
  Future<void> cancel(int id);
  Future<void> schedule({
    required int id,
    required tz.TZDateTime at,
    required String title,
    required String body,
    required String route,
  });

  /// A rota do aviso que abriu o app, se foi um.
  Future<String?> launchRoute();

  /// Rotas dos avisos tocados com o app aberto.
  Stream<String> get taps;
}

const _channel = 'lembretes';

/// Avisos locais: silenciosos, de importância padrão e com alarme inexato.
/// No iPhone a permissão só é pedida quando a pessoa liga um lembrete.
class FlutterLocalNotifier implements NotifierPort {
  FlutterLocalNotifier({required this.channelName});

  /// Nome do canal de avisos, no idioma do app (lido na hora de usar, para
  /// acompanhar uma troca de idioma sem recriar o avisador).
  final String Function() channelName;
  String? _channelNameSet;

  final _plugin = FlutterLocalNotificationsPlugin();
  final _taps = StreamController<String>.broadcast();
  Future<void>? _ready;

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  IOSFlutterLocalNotificationsPlugin? get _ios => _plugin
      .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin
      >();

  // Se falhar, a próxima chamada tenta de novo.
  Future<void> _init() => _ready ??= _initOnce().catchError((Object e) {
    _ready = null;
    throw e;
  });

  Future<void> _initOnce() async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_stat_rv'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestSoundPermission: false,
          requestBadgePermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (r) {
        final route = r.payload;
        if (route != null && route.isNotEmpty) _taps.add(route);
      },
    );
    await _ensureChannel();
  }

  /// Cria o canal (ou renomeia, se o idioma mudou).
  Future<void> _ensureChannel() async {
    final name = channelName();
    if (name == _channelNameSet) return;
    await _android?.createNotificationChannel(
      AndroidNotificationChannel(
        _channel,
        name,
        importance: Importance.defaultImportance,
        playSound: false,
        enableVibration: false,
      ),
    );
    _channelNameSet = name;
  }

  @override
  Future<bool> requestPermission() async {
    await _init();
    final ios = _ios;
    if (ios != null) {
      return await ios.requestPermissions(alert: true, sound: true) ?? false;
    }
    return await _android?.requestNotificationsPermission() ?? false;
  }

  @override
  Future<bool> permissionGranted() async {
    await _init();
    final ios = _ios;
    if (ios != null) {
      return (await ios.checkPermissions())?.isEnabled ?? false;
    }
    return await _android?.areNotificationsEnabled() ?? false;
  }

  @override
  Future<void> cancel(int id) async {
    await _init();
    await _plugin.cancel(id: id);
  }

  @override
  Future<void> schedule({
    required int id,
    required tz.TZDateTime at,
    required String title,
    required String body,
    required String route,
  }) async {
    await _init();
    await _ensureChannel();
    await _plugin.zonedSchedule(
      id: id,
      scheduledDate: at,
      title: title,
      body: body,
      payload: route,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel,
          channelName(),
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          playSound: false,
          enableVibration: false,
          styleInformation: BigTextStyleInformation(body),
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBanner: true,
          presentList: true,
          presentSound: false,
          presentBadge: false,
        ),
      ),
    );
  }

  @override
  Future<String?> launchRoute() async {
    await _init();
    final d = await _plugin.getNotificationAppLaunchDetails();
    if (d == null || !d.didNotificationLaunchApp) return null;
    return d.notificationResponse?.payload;
  }

  @override
  Stream<String> get taps => _taps.stream;
}

final notifierProvider = Provider<NotifierPort>(
  (ref) => FlutterLocalNotifier(
    channelName: () => lookupAppLocalizations(
      Locale(ref.read(appLanguageProvider).name),
    ).remindersChannelName,
  ),
);
