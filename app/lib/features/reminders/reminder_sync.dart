import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../core/clock.dart';
import '../../core/day_key.dart';
import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import '../liturgy/dates.dart';
import '../novenas/novena_progress.dart';
import '../prayers/prayers_content.dart';
import 'notifier_port.dart';
import 'reminder_settings.dart';

/// IDs: terço 3000+i, Ângelus 3100+i, novena 3200+i, início 3300+i.
const kRosaryNotifBase = 3000;
const kAngelusNotifBase = 3100;
const kNovenaNotifBase = 3200;
const kNovenaStartNotifBase = 3300;
const _days = 7;
const _startSlots = 20;

/// Os próximos [days] horários locais [minutes] a partir de [now]; se o de
/// hoje já passou, começa amanhã. Monta cada data pelo calendário (nunca
/// somando 24 h), para o horário de verão não deslocar a hora.
List<tz.TZDateTime> nextOccurrences(
  tz.TZDateTime now,
  int minutes, {
  int days = _days,
}) {
  final h = minutes ~/ 60, m = minutes % 60;
  final first =
      tz.TZDateTime(
        now.location,
        now.year,
        now.month,
        now.day,
        h,
        m,
      ).isAfter(now)
      ? 0
      : 1;
  return [
    for (var i = first; i < first + days; i++)
      tz.TZDateTime(now.location, now.year, now.month, now.day + i, h, m),
  ];
}

/// Nome do fuso do aparelho (ex.: 'America/Sao_Paulo').
final deviceTimezoneProvider = Provider<Future<String> Function()>(
  (ref) =>
      () async => (await FlutterTimezone.getLocalTimezone()).identifier,
);

/// Põe o fuso do aparelho como o local. Devolve true se mudou.
Future<bool> applyDeviceTimezone(Future<String> Function() lookup) async {
  try {
    final name = await lookup();
    if (name == tz.local.name) return false;
    tz.setLocalLocation(tz.getLocation(name));
    return true;
  } catch (_) {
    // Sem o fuso do aparelho, usa o de Brasília em vez de ficar em UTC
    // (senão o terço das 20:00 chegaria às 17:00).
    if (tz.local.name != 'UTC') return false;
    try {
      tz.setLocalLocation(tz.getLocation('America/Sao_Paulo'));
      return true;
    } catch (_) {
      return false;
    }
  }
}

/// Agenda os lembretes dos próximos 7 dias. Uma execução por vez; pedidos
/// durante uma execução viram uma só a seguir.
class ReminderSync {
  ReminderSync(this._ref);
  final Ref _ref;

  Future<void> _last = Future.value();
  bool _pending = false;

  Future<void> run() {
    if (_pending) return _last;
    _pending = true;
    return _last = _last.then((_) async {
      _pending = false;
      try {
        await _run();
      } catch (e) {
        // Melhor-esforço: tenta de novo na próxima vez (abrir o app, virar
        // o dia, mudar um ajuste).
        debugPrint('ReminderSync: $e');
      }
    });
  }

  /// Ao voltar do segundo plano: se o fuso mudou (viagem), reagenda.
  Future<void> checkTimezone() async {
    if (await applyDeviceTimezone(_ref.read(deviceTimezoneProvider))) {
      await run();
    }
  }

  Future<void> _run() async {
    final port = _ref.read(notifierProvider);
    final s = _ref.read(reminderSettingsProvider);
    for (var i = 0; i < _days; i++) {
      await port.cancel(kRosaryNotifBase + i);
      await port.cancel(kAngelusNotifBase + i);
      await port.cancel(kNovenaNotifBase + i);
    }
    for (var i = 0; i < _startSlots; i++) {
      await port.cancel(kNovenaStartNotifBase + i);
    }
    if (!s.anyOn || !await port.permissionGranted()) return;

    final l = lookupAppLocalizations(
      Locale(_ref.read(appLanguageProvider).name),
    );
    final c = _ref.read(clockProvider).now();
    final now = tz.TZDateTime(
      tz.local,
      c.year,
      c.month,
      c.day,
      c.hour,
      c.minute,
      c.second,
    );
    final today = dayKey(c);

    if (s.rosaryOn) {
      final times = nextOccurrences(now, s.rosaryMinutes);
      for (var i = 0; i < times.length; i++) {
        await port.schedule(
          id: kRosaryNotifBase + i,
          at: times[i],
          title: l.reminderRosaryTitle,
          body: l.reminderRosaryBody,
          route: '/terco',
        );
      }
    }

    if (s.angelusOn) {
      final times = nextOccurrences(now, 12 * 60);
      for (var i = 0; i < times.length; i++) {
        final t = times[i];
        final easter =
            timeOf(DateTime.utc(t.year, t.month, t.day)).season ==
            Season.easter;
        await port.schedule(
          id: kAngelusNotifBase + i,
          at: t,
          title: easter ? l.reminderReginaTitle : l.reminderAngelusTitle,
          body: l.reminderAngelusBody,
          route: '/oracoes/oracao/${easter ? 'regina_caeli' : 'angelus'}',
        );
      }
    }

    final needNovenas = s.novenaOn || s.novenaStartOn;
    final novenas = needNovenas
        ? await _ref.read(novenasProvider.future)
        : const <Novena>[];
    final byId = {for (final n in novenas) n.id: n};

    final p = _ref.read(novenaProgressProvider);
    if (s.novenaOn && p != null && byId[p.novenaId] != null) {
      final n = byId[p.novenaId]!;
      final left = 9 - p.done;
      final times = [
        for (final t in nextOccurrences(now, s.novenaMinutes))
          if (!(p.prayedOn(today) && dayKey(t) == today)) t,
      ].take(left).toList();
      for (var i = 0; i < times.length; i++) {
        await port.schedule(
          id: kNovenaNotifBase + i,
          at: times[i],
          title: n.title,
          body: l.reminderNovenaBody,
          route: '/oracoes/novenas/${n.id}',
        );
      }
    }

    if (s.novenaStartOn) {
      var slot = 0;
      for (var d = 0; d < _days && slot < _startSlots; d++) {
        final day = DateTime.utc(c.year, c.month, c.day + d);
        final at = tz.TZDateTime(tz.local, day.year, day.month, day.day, 9);
        if (!at.isAfter(now)) continue;
        for (final n in novenas) {
          if (n.feast.startIn(day.year) != day || slot >= _startSlots) {
            continue;
          }
          await port.schedule(
            id: kNovenaStartNotifBase + slot++,
            at: at,
            title: l.reminderNovenaStartTitle,
            body: n.title,
            route: '/oracoes/novenas/${n.id}',
          );
        }
      }
    }
  }
}

final reminderSyncProvider = Provider<ReminderSync>(ReminderSync.new);
