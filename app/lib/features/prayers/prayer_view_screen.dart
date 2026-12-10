import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import 'favorites.dart';
import 'prayers_content.dart';

/// Uma oração do devocionário, em letra grande.
class PrayerViewScreen extends ConsumerWidget {
  const PrayerViewScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final book = ref.watch(prayerBookProvider);
    final prayer = book.value?.byId[id];
    final text = Theme.of(context).textTheme;
    if (prayer == null) {
      return Scaffold(
        appBar: AppBar(),
        body: book.isLoading
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsets.all(24),
                child: Text(l.prayerNotFound, style: text.bodyLarge),
              ),
      );
    }
    final fav = ref.watch(favoritesProvider).contains(id);
    return Scaffold(
      appBar: AppBar(
        title: Text(prayer.title),
        actions: [
          IconButton(
            tooltip: fav
                ? l.removeFavorite(prayer.title)
                : l.addFavorite(prayer.title),
            icon: Icon(fav ? Icons.star : Icons.star_border),
            onPressed: () => ref.read(favoritesProvider.notifier).toggle(id),
          ),
        ],
      ),
      body: SelectionArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            for (final line in prayer.text.split('\n'))
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(line, style: text.bodyLarge),
              ),
          ],
        ),
      ),
    );
  }
}
