import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/link_port.dart';
import '../../l10n/app_localizations.dart';
import 'supporter.dart';
import 'supporter_gate.dart';
import 'supporter_providers.dart';

/// Ofertas da loja, pedidas ao abrir a tela do Apoiador.
final supporterOffersProvider =
    FutureProvider.autoDispose<List<SupporterOffer>>(
      (ref) => ref.watch(billingProvider).offers(),
    );

/// Tela do Apoiador: os extras (o tocado primeiro), os preços da loja,
/// "Restaurar compra" e como gerenciar ou cancelar.
class SupporterScreen extends ConsumerStatefulWidget {
  const SupporterScreen({super.key, this.extra});
  final SupporterExtra? extra;

  @override
  ConsumerState<SupporterScreen> createState() => _SupporterScreenState();
}

class _SupporterScreenState extends ConsumerState<SupporterScreen> {
  SupporterPlan _plan = SupporterPlan.annual;
  bool _busy = false;

  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/eu');
    }
  }

  Future<void> _buy() async {
    final l = AppLocalizations.of(context);
    setState(() => _busy = true);
    final out = await ref.read(supporterProvider.notifier).buy(_plan);
    if (!mounted) return;
    setState(() => _busy = false);
    switch (out) {
      case PurchaseOutcome.success:
        if (widget.extra != null) {
          final messenger = ScaffoldMessenger.of(context);
          _close();
          messenger.showSnackBar(SnackBar(content: Text(l.supporterThanks)));
        }
      case PurchaseOutcome.cancelled:
        break; // A pessoa desistiu: nada a dizer.
      case PurchaseOutcome.pending:
        _snack(l.supporterPending);
      case PurchaseOutcome.unavailable ||
          PurchaseOutcome.failed ||
          PurchaseOutcome.alreadyOwned:
        _snack(l.supporterStoreDown);
    }
  }

  Future<void> _restore() async {
    final l = AppLocalizations.of(context);
    setState(() => _busy = true);
    final out = await ref.read(supporterProvider.notifier).restore();
    if (!mounted) return;
    setState(() => _busy = false);
    switch (out) {
      case RestoreOutcome.restored:
        if (widget.extra != null) {
          final messenger = ScaffoldMessenger.of(context);
          _close();
          messenger.showSnackBar(SnackBar(content: Text(l.supporterRestored)));
        } else {
          _snack(l.supporterRestored);
        }
      case RestoreOutcome.none:
        _snack(l.supporterRestoreNone);
      case RestoreOutcome.unavailable:
        _snack(l.supporterStoreDown);
    }
  }

  Uri _manageUri(Supporter s) =>
      s.manageUrl ??
      Uri.parse(
        defaultTargetPlatform == TargetPlatform.iOS
            ? 'https://apps.apple.com/account/subscriptions'
            : 'https://play.google.com/store/account/subscriptions',
      );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final offers = ref.watch(supporterOffersProvider);
    final supporter = ref.watch(supporterProvider);
    final active = ref.watch(isSupporterProvider);
    final extras = [
      ?widget.extra,
      for (final e in SupporterExtra.values)
        if (e != widget.extra) e,
    ];
    final list = offers.value ?? const <SupporterOffer>[];
    final available = list.map((o) => o.plan).toSet();
    final plan = available.contains(_plan) || available.isEmpty
        ? _plan
        : list.first.plan;

    return Scaffold(
      appBar: AppBar(
        title: Text(active ? l.supporterYouAre : l.supporterTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(l.supporterIntro, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 12),
          for (final e in extras)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(extraIcon(e), color: theme.colorScheme.primary),
              title: Text(extraTexts(l, e).$1),
              subtitle: Text(extraTexts(l, e).$2),
            ),
          const SizedBox(height: 16),
          if (active) ...[
            Text(l.supporterThanks, style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
              ),
              onPressed: () =>
                  ref.read(linkPortProvider).open(_manageUri(supporter)),
              child: Text(l.supporterManage),
            ),
          ] else if (offers.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (list.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(l.supporterStoreDown),
              ),
            )
          else ...[
            RadioGroup<SupporterPlan>(
              groupValue: plan,
              onChanged: (p) {
                if (p != null) setState(() => _plan = p);
              },
              child: Column(
                children: [for (final o in list) _OfferCard(offer: o)],
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
              ),
              onPressed: _busy
                  ? null
                  : () {
                      _plan = plan;
                      _buy();
                    },
              child: Text(l.supporterSubscribe),
            ),
          ],
          if (!active) ...[
            const SizedBox(height: 8),
            TextButton(
              style: TextButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
              ),
              onPressed: _busy ? null : _restore,
              child: Text(l.supporterRestore),
            ),
          ],
        ],
      ),
    );
  }
}

class _OfferCard extends StatelessWidget {
  const _OfferCard({required this.offer});
  final SupporterOffer offer;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final name = switch (offer.plan) {
      SupporterPlan.monthly => l.supporterMonthly,
      SupporterPlan.annual => l.supporterAnnual,
      SupporterPlan.lifetime => l.supporterLifetime,
    };
    return Card(
      key: ValueKey('offer-${offer.plan.name}'),
      child: RadioListTile<SupporterPlan>(
        value: offer.plan,
        title: Text(name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(offer.price, style: theme.textTheme.titleMedium),
            if (offer.hasTrial) Text(l.supporterTrial),
          ],
        ),
      ),
    );
  }
}
