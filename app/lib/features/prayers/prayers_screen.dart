import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/content_error.dart';
import '../../l10n/app_localizations.dart';
import 'favorites.dart';
import 'prayers_content.dart';

/// Aba Orações: busca, favoritas e as orações por categoria.
class PrayersScreen extends ConsumerStatefulWidget {
  const PrayersScreen({super.key});

  @override
  ConsumerState<PrayersScreen> createState() => _PrayersScreenState();
}

class _PrayersScreenState extends ConsumerState<PrayersScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final bookAsync = ref.watch(prayerBookProvider);
    final book = bookAsync.value;
    final favs = ref.watch(favoritesProvider);
    final text = Theme.of(context).textTheme;
    final q = normalize(_query.trim());

    Widget header(String title) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 4),
      child: Text(title, style: text.titleLarge),
    );

    final children = <Widget>[
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: TextField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            hintText: l.searchPrayers,
            border: const OutlineInputBorder(),
          ),
          onChanged: (v) => setState(() => _query = v),
        ),
      ),
      if (q.isEmpty)
        ListTile(
          leading: const Icon(Icons.event_repeat),
          title: Text(l.novenas, style: text.titleLarge),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go('/oracoes/novenas'),
        ),
    ];
    if (book == null && bookAsync.hasError) {
      children.add(
        ContentError(onRetry: () => ref.invalidate(prayerBookProvider)),
      );
    }
    if (book != null) {
      if (q.isNotEmpty) {
        final found = [
          for (final p in book.prayers)
            if (normalize(p.title).contains(q) || normalize(p.text).contains(q))
              p,
        ];
        if (found.isEmpty) {
          children.add(
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l.noPrayerFound, style: text.bodyLarge),
            ),
          );
        }
        children.addAll([for (final p in found) _PrayerTile(p)]);
      } else {
        final favPrayers = [for (final id in favs) ?book.byId[id]];
        if (favPrayers.isNotEmpty) {
          children.add(header(l.favorites));
          children.addAll([for (final p in favPrayers) _PrayerTile(p)]);
        }
        for (final c in book.categories) {
          children.add(header(c.title));
          children.addAll([
            for (final p in book.inCategory(c.id)) _PrayerTile(p),
          ]);
        }
      }
    }
    return Scaffold(
      appBar: AppBar(title: Text(l.tabPrayers)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: children,
      ),
    );
  }
}

class _PrayerTile extends ConsumerWidget {
  const _PrayerTile(this.prayer);
  final Prayer prayer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final fav = ref.watch(favoritesProvider).contains(prayer.id);
    return ListTile(
      title: Text(prayer.title),
      onTap: () => context.go('/oracoes/oracao/${prayer.id}'),
      trailing: IconButton(
        key: ValueKey('fav-${prayer.id}'),
        tooltip: fav
            ? l.removeFavorite(prayer.title)
            : l.addFavorite(prayer.title),
        icon: Icon(fav ? Icons.star : Icons.star_border),
        onPressed: () => ref.read(favoritesProvider.notifier).toggle(prayer.id),
      ),
    );
  }
}
