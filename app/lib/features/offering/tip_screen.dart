import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/link_port.dart';
import '../../core/locale_choice.dart';
import '../../core/site.dart';
import '../../l10n/app_localizations.dart';
import 'offering.dart';
import 'offering_providers.dart';

/// Valores da oferta avulsa com o preço da loja.
final tipOffersProvider = FutureProvider.autoDispose<List<TipOffer>>(
  (ref) => ref.watch(billingProvider).tips(),
);

/// Oferta avulsa: tudo no app é grátis; a oferta só ajuda a mantê-lo.
class TipScreen extends ConsumerStatefulWidget {
  const TipScreen({super.key});

  @override
  ConsumerState<TipScreen> createState() => _TipScreenState();
}

class _TipScreenState extends ConsumerState<TipScreen> {
  bool _busy = false;

  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _give(TipAmount amount) async {
    final l = AppLocalizations.of(context);
    setState(() => _busy = true);
    final out = await ref.read(billingProvider).buyTip(amount);
    if (!mounted) return;
    setState(() => _busy = false);
    switch (out) {
      case PurchaseOutcome.success:
        _snack(l.tipThanks);
      case PurchaseOutcome.cancelled:
        break;
      case PurchaseOutcome.pending:
        _snack(l.offeringPending);
      case PurchaseOutcome.unavailable ||
          PurchaseOutcome.failed ||
          PurchaseOutcome.alreadyOwned:
        _snack(l.storeUnavailable);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final lang = ref.watch(appLanguageProvider);
    final offers = ref.watch(tipOffersProvider);
    final list = offers.value ?? const <TipOffer>[];
    return Scaffold(
      appBar: AppBar(title: Text(l.tipTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(l.tipIntro, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),
          if (offers.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (list.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.storeUnavailable),
                    const SizedBox(height: 8),
                    TextButton(
                      style: TextButton.styleFrom(
                        minimumSize: const Size(96, 56),
                      ),
                      onPressed: () => ref.invalidate(tipOffersProvider),
                      child: Text(l.tryAgain),
                    ),
                  ],
                ),
              ),
            )
          else
            for (final o in list)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FilledButton.tonal(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(56),
                  ),
                  onPressed: _busy ? null : () => _give(o.amount),
                  child: Text(o.price),
                ),
              ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              for (final (label, page) in [
                (
                  l.termsOfUse,
                  switch (lang) {
                    AppLanguage.es => 'terminos.html',
                    AppLanguage.en => 'terms.html',
                    AppLanguage.fr => 'conditions.html',
                    AppLanguage.it => 'termini.html',
                    AppLanguage.pl => 'regulamin.html',
                    AppLanguage.de => 'nutzungsbedingungen.html',
                    AppLanguage.id => idiomaId.termsPage,
                    AppLanguage.vi => idiomaVi.termsPage,
                    AppLanguage.ko => idiomaKo.termsPage,
                    AppLanguage.hu => idiomaHu.termsPage,
                    AppLanguage.nl => idiomaNl.termsPage,
                    AppLanguage.hr => idiomaHr.termsPage,
                    AppLanguage.sk => idiomaSk.termsPage,
                    AppLanguage.lt => idiomaLt.termsPage,
                    AppLanguage.pt || AppLanguage.ptPT => 'termos.html',
                  },
                ),
                (
                  l.privacyPolicy,
                  switch (lang) {
                    AppLanguage.es => 'privacidad.html',
                    AppLanguage.en => 'privacy.html',
                    AppLanguage.fr => 'confidentialite.html',
                    AppLanguage.it => 'informativa-privacy.html',
                    AppLanguage.pl => 'polityka-prywatnosci.html',
                    AppLanguage.de => 'datenschutz.html',
                    AppLanguage.id => idiomaId.privacyPage,
                    AppLanguage.vi => idiomaVi.privacyPage,
                    AppLanguage.ko => idiomaKo.privacyPage,
                    AppLanguage.hu => idiomaHu.privacyPage,
                    AppLanguage.nl => idiomaNl.privacyPage,
                    AppLanguage.hr => idiomaHr.privacyPage,
                    AppLanguage.sk => idiomaSk.privacyPage,
                    AppLanguage.lt => idiomaLt.privacyPage,
                    AppLanguage.pt || AppLanguage.ptPT => 'privacidade.html',
                  },
                ),
              ])
                TextButton(
                  style: TextButton.styleFrom(minimumSize: const Size(96, 56)),
                  onPressed: () => ref
                      .read(linkPortProvider)
                      .open(Uri.parse('$kSiteUrl/$page')),
                  child: Text(label),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
