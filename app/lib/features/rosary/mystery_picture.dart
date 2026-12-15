import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import 'rosary_content.dart';
import 'sacred_art.dart';

/// Pintura do mistério, com crédito embaixo. Toque abre em tela cheia.
class MysteryPicture extends ConsumerWidget {
  const MysteryPicture({super.key, required this.set, required this.number});

  final MysterySet set;
  final int number;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final credit = ref
        .watch(sacredArtCreditsProvider)
        .value?[artKey(set, number)];
    final maxHeight = MediaQuery.sizeOf(context).height * 0.4;
    final style = Theme.of(context).textTheme.bodySmall;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight, minHeight: 48),
            child: LayoutBuilder(
              builder: (context, box) {
                final dpr = MediaQuery.devicePixelRatioOf(context);
                final w = box.maxWidth.isFinite
                    ? (box.maxWidth * dpr).round()
                    : 1000;
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Center(child: _image(credit?.titulo, cacheWidth: w)),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: IconButton.filledTonal(
                        key: const Key('mystery-zoom'),
                        constraints: const BoxConstraints(
                          minWidth: 48,
                          minHeight: 48,
                        ),
                        tooltip: AppLocalizations.of(context).sacredArtZoom,
                        icon: const Icon(Icons.zoom_out_map),
                        onPressed: () => _openFull(context, credit),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          if (credit != null) ...[
            const SizedBox(height: 6),
            Text('${credit.autor}, ${credit.ano}', style: style),
          ],
        ],
      ),
    );
  }

  Widget _image(String? title, {int? cacheWidth}) => Image.asset(
    artAsset(set, number),
    fit: BoxFit.contain,
    cacheWidth: cacheWidth,
    semanticLabel: title,
    errorBuilder: (_, _, _) => MysteryVignette(set: set),
  );

  void _openFull(BuildContext context, ArtCredit? credit) {
    final l = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog.fullscreen(
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  tooltip: l.close,
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(ctx).pop(),
                ),
              ),
              Expanded(
                child: InteractiveViewer(
                  maxScale: 5,
                  child: Center(child: _image(credit?.titulo)),
                ),
              ),
              if (credit != null)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        credit.titulo,
                        style: Theme.of(ctx).textTheme.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                      Text(credit.autor, textAlign: TextAlign.center),
                      Text(
                        l.publicDomain,
                        style: Theme.of(ctx).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Vinheta simples, só quando a pintura não carrega.
class MysteryVignette extends StatelessWidget {
  const MysteryVignette({super.key, required this.set});

  final MysterySet set;

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (set) {
      MysterySet.gozosos => (const Color(0xFF3D6A9E), Icons.star_rounded),
      MysterySet.luminosos => (const Color(0xFF9A6B12), Icons.wb_sunny_rounded),
      MysterySet.dolorosos => (const Color(0xFF6B3F7A), Icons.favorite_rounded),
      MysterySet.gloriosos => (const Color(0xFF8A6A1C), Icons.auto_awesome),
    };
    return ExcludeSemantics(
      child: AspectRatio(
        key: const Key('mystery-vignette'),
        aspectRatio: 16 / 9,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color, Color.lerp(color, Colors.black, 0.45)!],
            ),
          ),
          child: Center(child: Icon(icon, color: Colors.white, size: 56)),
        ),
      ),
    );
  }
}
