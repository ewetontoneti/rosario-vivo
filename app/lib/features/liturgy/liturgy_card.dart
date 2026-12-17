import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/link_port.dart';
import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import 'liturgy_providers.dart';

/// Cor de cada cor litúrgica na tela (a faixa ao lado do cartão).
Color litColor(LitColor c) => switch (c) {
  LitColor.green => const Color(0xFF2E7D32),
  LitColor.red => const Color(0xFFB71C1C),
  LitColor.purple => const Color(0xFF5E35B1),
  LitColor.rose => const Color(0xFFD9839B),
  LitColor.white => const Color(0xFFE6D8A8),
};

/// Grau escrito no cartão. Finados é "Comemoração": sem rótulo de grau.
String? rankLabelFor(AppLocalizations l, Celebration c) =>
    c.id == 'commemoration_of_all_the_faithful_departed'
    ? null
    : rankLabel(l, c.rank);

String? rankLabel(AppLocalizations l, Rank r) => switch (r) {
  Rank.solemnity => l.rankSolemnity,
  Rank.feast => l.rankFeast,
  Rank.memorial => l.rankMemorial,
  Rank.optionalMemorial => l.rankOptional,
  Rank.sunday || Rank.weekday => null,
};

/// "Tempo Comum · 15ª semana · Ano I"
String seasonLine(AppLocalizations l, LiturgicalTime t) {
  final parts = <String>[
    switch (t.season) {
      Season.advent => l.seasonAdvent,
      Season.christmas => l.seasonChristmas,
      Season.ordinary => l.seasonOrdinary,
      Season.lent => l.seasonLent,
      Season.triduum => l.seasonTriduum,
      Season.easter => l.seasonEaster,
    },
  ];
  if (t.week > 0 &&
      t.season != Season.christmas &&
      t.season != Season.triduum) {
    parts.add(l.seasonWeek(t.week));
  }
  if (t.weekday == 1) {
    parts.add(l.sundayCycle(t.sundayCycle.toUpperCase()));
  } else if (t.season == Season.ordinary) {
    parts.add(l.weekdayCycle('${t.weekdayYear}'));
  }
  return parts.join(' · ');
}

/// Cartão da liturgia de um dia ('AAAA-MM-DD').
class LiturgyCard extends ConsumerWidget {
  const LiturgyCard({super.key, required this.dayKey});

  final String dayKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final day = ref.watch(liturgicalDayProvider(dayKey));
    final cnbb = OutlinedButton.icon(
      icon: const Icon(Icons.open_in_new),
      label: Text(l.readOnCnbb),
      onPressed: () async {
        final ok = await ref
            .read(linkPortProvider)
            .open(
              Uri.parse(
                readingsUrlFor(
                  ref.read(appLanguageProvider),
                  ref.read(calendarCountryProvider),
                ),
              ),
            );
        if (!ok && context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l.linkFailed)));
        }
      },
    );
    if (day == null) {
      // Calendário ainda carregando: nada. Com defeito: só o botão da CNBB.
      if (!ref.watch(santoralProvider).hasError) return const SizedBox.shrink();
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.liturgyToday, style: text.titleLarge),
              const SizedBox(height: 8),
              cnbb,
            ],
          ),
        ),
      );
    }
    final table = ref.watch(readingsTableProvider).value;
    final readings = table == null ? null : readingsFor(day, table);
    final rank = rankLabelFor(l, day.main);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              container: true,
              label: l.colorLabel(day.main.color.name),
              child: Container(width: 10, color: litColor(day.main.color)),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(day.main.name, style: text.titleLarge),
                    if (rank != null) ...[
                      const SizedBox(height: 2),
                      Text(rank, style: text.labelLarge),
                    ],
                    const SizedBox(height: 4),
                    Text(seasonLine(l, day.time), style: text.bodyMedium),
                    if (day.optional.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        l.optionalMemorials(
                          day.optional.map((c) => c.name).join(' · '),
                        ),
                        style: text.bodyMedium,
                      ),
                    ],
                    if (readings != null) ...[
                      const SizedBox(height: 12),
                      for (final r in readings) _ReadingLine(reading: r),
                    ],
                    const SizedBox(height: 8),
                    cnbb,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReadingLine extends ConsumerWidget {
  const _ReadingLine({required this.reading});

  final Reading reading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLanguageProvider);
    final l = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final label = switch (reading.kind) {
      ReadingKind.first => l.readingFirst,
      ReadingKind.psalm => l.readingPsalm,
      ReadingKind.second => l.readingSecond,
      ReadingKind.gospel => l.readingGospel,
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label${lang == AppLanguage.fr ? '\u00A0' : ''}: ${readingRefFor(lang, reading.ref)}',
            style: text.bodyLarge,
          ),
          if (reading.shortRef != null)
            Text(
              l.readingShort(readingRefFor(lang, reading.shortRef!)),
              style: text.bodySmall,
            ),
        ],
      ),
    );
  }
}
