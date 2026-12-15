import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import 'supporter_providers.dart';

/// Os extras do Apoiador. O [Enum.name] vai no `?extra=` da rota.
enum SupporterExtra { monthCalendar, colorThemes, lifePlan }

SupporterExtra? supporterExtraFromName(String? name) =>
    SupporterExtra.values.where((e) => e.name == name).firstOrNull;

/// Título e descrição de cada extra.
(String, String) extraTexts(AppLocalizations l, SupporterExtra e) =>
    switch (e) {
      SupporterExtra.monthCalendar => (
        l.extraMonthCalendar,
        l.extraMonthCalendarHint,
      ),
      SupporterExtra.colorThemes => (
        l.extraColorThemes,
        l.extraColorThemesHint,
      ),
      SupporterExtra.lifePlan => (l.extraLifePlan, l.extraLifePlanHint),
    };

IconData extraIcon(SupporterExtra e) => switch (e) {
  SupporterExtra.monthCalendar => Icons.calendar_month,
  SupporterExtra.colorThemes => Icons.palette,
  SupporterExtra.lifePlan => Icons.event_available,
};

/// Portão dos extras: true se já apoia; senão abre a tela do Apoiador e
/// devolve true só se a pessoa voltou de lá apoiando.
Future<bool> ensureSupporter(
  BuildContext context,
  WidgetRef ref,
  SupporterExtra extra,
) async {
  if (ref.read(isSupporterProvider)) return true;
  await context.push('/eu/apoiador?extra=${extra.name}');
  return ref.read(isSupporterProvider);
}

/// Cadeado pequeno ao lado de um extra, para quem ainda não apoia.
class SupporterLock extends ConsumerWidget {
  const SupporterLock({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(isSupporterProvider)) return const SizedBox.shrink();
    return Icon(
      Icons.lock_outline,
      size: 20,
      semanticLabel: AppLocalizations.of(context).supporterOnly,
    );
  }
}
