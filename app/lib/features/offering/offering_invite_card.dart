import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import 'offer_throttle.dart';

/// Convite discreto no fim do terço, pela regra do [OfferThrottle] (nunca
/// na 1ª semana; no máximo 1 vez a cada 7 dias). Conta como exibido assim
/// que aparece.
class OfferingInviteCard extends ConsumerStatefulWidget {
  const OfferingInviteCard({super.key, this.title});

  /// Título do convite; sem ele vale o de todo dia.
  final String? title;

  @override
  ConsumerState<OfferingInviteCard> createState() => _OfferingInviteCardState();
}

class _OfferingInviteCardState extends ConsumerState<OfferingInviteCard> {
  late bool _visible;

  @override
  void initState() {
    super.initState();
    _visible = ref.read(offerThrottleProvider).canShowPassive();
    if (_visible) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => ref.read(offerThrottleProvider).markShown(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) {
      return const SizedBox.shrink();
    }
    final l = AppLocalizations.of(context);
    return Padding(
      key: const ValueKey('offering-invite'),
      padding: const EdgeInsets.only(top: 24),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title ?? l.offeringInviteTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(l.offeringInviteBody),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(96, 56),
                    ),
                    onPressed: () => context.go('/ofertar'),
                    child: Text(l.offeringInviteOpen),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(96, 56),
                    ),
                    onPressed: () => setState(() => _visible = false),
                    child: Text(l.notNow),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
