import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../../core/link_port.dart';
import '../supporter/supporter_providers.dart';
import 'display_settings.dart';

/// Aba Eu: letra, tema e (nos próximos planos) ajustes e Apoiador.
class MeScreen extends ConsumerWidget {
  const MeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(displaySettingsProvider);
    final n = ref.read(displaySettingsProvider.notifier);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l.tabMe)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l.displayTitle, style: text.titleMedium),
          const SizedBox(height: 12),
          Row(
            children: [
              SizedBox.square(
                dimension: 64,
                child: IconButton.filledTonal(
                  tooltip: l.decreaseFont,
                  onPressed: s.textScale > DisplaySettings.minScale
                      ? () => n.setTextScale(s.textScale - 0.1)
                      : null,
                  icon: const Text('A−'),
                ),
              ),
              const SizedBox(width: 16),
              SizedBox.square(
                dimension: 64,
                child: IconButton.filledTonal(
                  tooltip: l.increaseFont,
                  onPressed: s.textScale < DisplaySettings.maxScale
                      ? () => n.setTextScale(s.textScale + 0.1)
                      : null,
                  icon: const Text('A+'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(l.displaySample, style: text.bodyLarge),
          const SizedBox(height: 24),
          Text(l.themeTitle, style: text.titleMedium),
          RadioGroup<AppThemeChoice>(
            groupValue: s.theme,
            onChanged: (v) {
              if (v != null) n.setTheme(v);
            },
            child: Column(
              children: [
                for (final (c, label) in [
                  (AppThemeChoice.claro, l.themeLight),
                  (AppThemeChoice.escuro, l.themeDark),
                  (AppThemeChoice.sepia, l.themeSepia),
                ])
                  RadioListTile<AppThemeChoice>(value: c, title: Text(label)),
              ],
            ),
          ),
          const Divider(height: 32),
          ListTile(
            leading: const Icon(Icons.tune),
            title: Text(l.rosaryOptionsTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/terco/ajustes'),
          ),
          ListTile(
            leading: const Icon(Icons.notifications_none),
            title: Text(l.reminders),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/eu/lembretes'),
          ),
          ListTile(
            leading: const Icon(Icons.favorite_border),
            title: Text(
              ref.watch(isSupporterProvider)
                  ? l.supporterYouAre
                  : l.supporterTitle,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/eu/apoiador'),
          ),
          ListTile(
            leading: const Icon(Icons.volunteer_activism_outlined),
            title: Text(l.tipTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/eu/oferta'),
          ),
          ListTile(
            leading: const Icon(Icons.bug_report_outlined),
            title: Text(l.reportError),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => ref
                .read(linkPortProvider)
                .open(
                  Uri(
                    scheme: 'mailto',
                    path: 'contato@tonetisistemas.com.br',
                    query:
                        'subject=${Uri.encodeComponent('Rosário Vivo – erro')}',
                  ),
                ),
          ),
          const Divider(height: 32),
          Text(l.creditsVoices, style: text.bodySmall),
          const SizedBox(height: 8),
          Text(l.creditsCalendar, style: text.bodySmall),
          const SizedBox(height: 8),
          Text(l.creditsReadings, style: text.bodySmall),
        ],
      ),
    );
  }
}
