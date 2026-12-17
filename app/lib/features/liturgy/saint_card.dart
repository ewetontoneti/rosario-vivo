import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import '../prayers/prayers_content.dart';
import 'liturgy_providers.dart';

/// O santo do dia [dayKey] ('AAAA-MM-DD'). Some se não houver texto.
class SaintCard extends ConsumerStatefulWidget {
  const SaintCard({super.key, required this.dayKey});
  final String dayKey;

  @override
  ConsumerState<SaintCard> createState() => _SaintCardState();
}

class _SaintCardState extends ConsumerState<SaintCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final saints = ref.watch(saintsProvider).value;
    final country = ref.watch(calendarCountryProvider);
    final day = ref.watch(liturgicalDayProvider(widget.dayKey));
    // Santo próprio do país (`<PAIS>.<id>`) tem a vez; senão, o texto do dia.
    final own = day == null
        ? null
        : [
            day.main,
            if (day.main.rank == Rank.weekday || day.main.rank == Rank.sunday)
              ...day.optional,
          ].map((c) => saints?.forKey('$country.${c.id}')).nonNulls.firstOrNull;
    final saint = own ?? saints?.forDate(DateTime.parse(widget.dayKey));
    if (saint == null) return const SizedBox.shrink();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.saintOfDay, style: text.titleMedium),
            const SizedBox(height: 4),
            Text(saint.name, style: text.titleLarge),
            const SizedBox(height: 8),
            Text(
              saint.text,
              style: text.bodyLarge,
              maxLines: _open ? null : 3,
              overflow: _open ? null : TextOverflow.ellipsis,
            ),
            TextButton(
              onPressed: () => setState(() => _open = !_open),
              child: Text(_open ? l.readLess : l.readMore),
            ),
          ],
        ),
      ),
    );
  }
}
