import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';
import '../life_plan/prayer_log.dart';

const _key = 'novena.andamento';

/// A novena em andamento: quantos dias já foram rezados e o último dia
/// rezado ('AAAA-MM-DD'). Uma novena por vez; nunca "perde" dias.
class NovenaProgress {
  const NovenaProgress(this.novenaId, this.done, this.lastDay);
  final String novenaId;
  final int done;
  final String? lastDay;

  /// O próximo dia a rezar (1 a 9).
  int get nextDay => done + 1;

  bool prayedOn(String day) => lastDay == day;

  /// O dia mostrado em [today]: o já rezado hoje, ou o próximo.
  int shownDay(String today) => prayedOn(today) ? done : nextDay;

  String encode() => '$novenaId|$done|${lastDay ?? ''}';

  static NovenaProgress? decode(String? s) {
    final p = s?.split('|');
    if (p == null || p.length != 3) return null;
    final done = int.tryParse(p[1]);
    if (done == null || done < 0 || done > 8) return null;
    return NovenaProgress(p[0], done, p[2].isEmpty ? null : p[2]);
  }
}

class NovenaProgressNotifier extends Notifier<NovenaProgress?> {
  @override
  NovenaProgress? build() => NovenaProgress.decode(
    ref.watch(sharedPreferencesProvider).getString(_key),
  );

  void start(String id) => _save(NovenaProgress(id, 0, null));

  /// Marca o próximo dia como rezado em [today]. Devolve true se a novena
  /// acabou (aí não fica nenhuma em andamento).
  bool markDone(String today) {
    final p = state;
    if (p == null || p.prayedOn(today)) return false;
    ref.read(prayerLogProvider.notifier).log(today, PrayerKind.novena);
    if (p.done + 1 >= 9) {
      stop();
      return true;
    }
    _save(NovenaProgress(p.novenaId, p.done + 1, today));
    return false;
  }

  void stop() {
    state = null;
    ref.read(sharedPreferencesProvider).remove(_key);
  }

  void _save(NovenaProgress p) {
    state = p;
    ref.read(sharedPreferencesProvider).setString(_key, p.encode());
  }
}

final novenaProgressProvider =
    NotifierProvider<NovenaProgressNotifier, NovenaProgress?>(
      NovenaProgressNotifier.new,
    );

/// Próxima data de início (hoje ou depois) de uma novena.
DateTime nextStart(DateTime today, DateTime Function(int year) startIn) {
  final t = DateTime.utc(today.year, today.month, today.day);
  final s = startIn(t.year);
  return s.isBefore(t) ? startIn(t.year + 1) : s;
}

/// Se a novena está acontecendo no calendário em [today], o dia dela (1 a 9);
/// senão null. Olha também o ano anterior (novena que vira o ano).
int? calendarDay(DateTime today, DateTime Function(int year) startIn) {
  final t = DateTime.utc(today.year, today.month, today.day);
  for (final y in [t.year, t.year - 1]) {
    final d = t.difference(startIn(y)).inDays;
    if (d >= 0 && d < 9) return d + 1;
  }
  return null;
}
