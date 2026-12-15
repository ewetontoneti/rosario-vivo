import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../core/clock.dart';
import '../../core/link_port.dart';
import '../../core/site.dart';
import '../../l10n/app_localizations.dart';
import '../reminders/notifier_port.dart';
import 'supporter.dart';
import 'supporter_gate.dart';
import 'supporter_providers.dart';
import 'trial_reminder.dart';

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
        await _askNoticePermission();
        if (!mounted) return;
        if (widget.extra != null) {
          final messenger = ScaffoldMessenger.of(context);
          _close();
          messenger.showSnackBar(SnackBar(content: Text(l.supporterThanks)));
        }
      case PurchaseOutcome.cancelled:
        break; // A pessoa desistiu: nada a dizer.
      case PurchaseOutcome.pending:
        _snack(l.supporterPending);
      case PurchaseOutcome.alreadyOwned:
        _snack(l.supporterRestoreNone);
      case PurchaseOutcome.unavailable || PurchaseOutcome.failed:
        _snack(l.supporterStoreDown);
    }
  }

  /// No teste grátis, o aviso do 5º dia precisa da permissão de avisos:
  /// explica em uma frase e pede (Android 13+ e iPhone não dão sozinhos).
  Future<void> _askNoticePermission() async {
    if (!ref.read(supporterProvider).inTrial) return;
    final port = ref.read(notifierProvider);
    try {
      if (await port.permissionGranted()) return;
      if (!mounted) return;
      final l = AppLocalizations.of(context);
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          content: Text(l.trialPermissionNote),
          actions: [
            TextButton(
              style: TextButton.styleFrom(minimumSize: const Size(96, 56)),
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l.continueLabel),
            ),
          ],
        ),
      );
      if (!await port.requestPermission()) return;
      await syncTrialReminder(
        port,
        ref.read(supporterProvider),
        tz.TZDateTime.from(ref.read(clockProvider).now(), tz.local),
      );
    } catch (e) {
      // Melhor-esforço: sem a permissão, só não há o aviso.
      debugPrint('Aviso do teste (permissão): $e');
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

  /// "Renova em ...", "Termina em ..." ou "Teste grátis até ..."; nada no
  /// vitalício.
  String? _statusLine(AppLocalizations l, Supporter s) {
    final exp = s.expiresAt;
    if (s.lifetime || exp == null) return null;
    final date = DateFormat('dd/MM/yyyy').format(exp.toLocal());
    if (s.inTrial) return l.supporterTrialUntil(date);
    return s.willRenew ? l.supporterRenews(date) : l.supporterEnds(date);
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
            if (_statusLine(l, supporter) case final line?) ...[
              const SizedBox(height: 4),
              Text(line, key: const Key('supporter-status')),
            ],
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.supporterStoreDown),
                    const SizedBox(height: 8),
                    TextButton(
                      style: TextButton.styleFrom(
                        minimumSize: const Size(96, 56),
                      ),
                      onPressed: () => ref.invalidate(supporterOffersProvider),
                      child: Text(l.tryAgain),
                    ),
                  ],
                ),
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
            const SizedBox(height: 8),
            Text(
              defaultTargetPlatform == TargetPlatform.iOS
                  ? l.supporterCancelIos
                  : l.supporterCancelPlay,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text(
              l.supporterAutoRenew,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                for (final (label, page) in [
                  (l.termsOfUse, 'termos.html'),
                  (l.privacyPolicy, 'privacidade.html'),
                ])
                  TextButton(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(96, 56),
                    ),
                    onPressed: () => ref
                        .read(linkPortProvider)
                        .open(Uri.parse('$kSiteUrl/$page')),
                    child: Text(label),
                  ),
              ],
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
    final (name, price, trial) = switch (offer.plan) {
      SupporterPlan.monthly => (
        l.supporterMonthly,
        l.supporterPerMonth(offer.price),
        l.supporterTrialThenMonth(offer.price),
      ),
      SupporterPlan.annual => (
        l.supporterAnnual,
        l.supporterPerYear(offer.price),
        l.supporterTrialThenYear(offer.price),
      ),
      SupporterPlan.lifetime => (
        l.supporterLifetime,
        l.supporterOnce(offer.price),
        '',
      ),
    };
    return Card(
      key: ValueKey('offer-${offer.plan.name}'),
      child: RadioListTile<SupporterPlan>(
        value: offer.plan,
        title: Text(name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(price, style: theme.textTheme.titleMedium),
            if (offer.hasTrial) Text(trial),
          ],
        ),
      ),
    );
  }
}
