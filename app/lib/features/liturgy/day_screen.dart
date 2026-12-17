import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/clock.dart';
import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import '../offering/special_days.dart';
import '../rosary/church_mode.dart';
import 'liturgy_card.dart';
import 'saint_card.dart';

/// Liturgia de outro dia (aberta pelos "Próximos dias").
class DayScreen extends ConsumerWidget {
  const DayScreen({super.key, required this.dayKey});

  final String dayKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final showLink =
        !ref.watch(churchModeProvider) &&
        !isSilentDay(ref.read(clockProvider).now());
    final date = DateFormat(
      longDatePattern(ref.watch(appLanguageProvider)),
      dateLocale(ref.watch(appLanguageProvider)),
    ).format(DateTime.parse(dayKey));
    return Scaffold(
      appBar: AppBar(title: Text(date[0].toUpperCase() + date.substring(1))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LiturgyCard(dayKey: dayKey),
          const SizedBox(height: 8),
          SaintCard(dayKey: dayKey),
          if (showLink) ...[
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.center,
              child: TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(96, 56)),
                onPressed: () => context.go('/ofertar'),
                child: Text(l.offeringLink),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
