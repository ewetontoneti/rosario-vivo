import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/rv_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../core/link_port.dart';
import '../supporter/supporter_gate.dart';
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
    final effectiveAccent = ref.watch(isSupporterProvider)
        ? s.accent
        : AccentChoice.manto;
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
          const SizedBox(height: 16),
          Row(
            children: [
              Text(l.accentTitle, style: text.titleMedium),
              const SizedBox(width: 8),
              const SupporterLock(),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (a, label) in [
                (AccentChoice.manto, l.accentManto),
                (AccentChoice.rosa, l.accentRosa),
                (AccentChoice.verde, l.accentVerde),
                (AccentChoice.dourado, l.accentDourado),
              ])
                _AccentDot(
                  choice: a,
                  label: label,
                  theme: s.theme,
                  // Vale o que está aplicado: vencido mostra "Padrão".
                  selected: effectiveAccent == a,
                  onTap: () async {
                    // Voltar ao padrão é livre para todos.
                    if (a == AccentChoice.manto ||
                        await ensureSupporter(
                          context,
                          ref,
                          SupporterExtra.colorThemes,
                        )) {
                      n.setAccent(a);
                    }
                  },
                ),
            ],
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
            leading: const Icon(Icons.event_available),
            title: Text(l.lifePlanTitle),
            trailing: const SupporterLock(),
            onTap: () async {
              if (await ensureSupporter(
                context,
                ref,
                SupporterExtra.lifePlan,
              )) {
                if (context.mounted) context.push('/eu/plano-de-vida');
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.bug_report_outlined),
            title: Text(l.reportError),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              final opened = await ref
                  .read(linkPortProvider)
                  .open(
                    Uri(
                      scheme: 'mailto',
                      path: 'contato@tonetisistemas.com.br',
                      query:
                          'subject=${Uri.encodeComponent('Rosário Vivo – erro')}',
                    ),
                  );
              if (!opened && context.mounted) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(content: Text(l.reportErrorFallback)),
                  );
              }
            },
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

/// Bolinha de cor com o nome embaixo; a escolhida leva um visto.
class _AccentDot extends StatelessWidget {
  const _AccentDot({
    required this.choice,
    required this.label,
    required this.theme,
    required this.selected,
    required this.onTap,
  });

  final AccentChoice choice;
  final AppThemeChoice theme;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    // "Padrão" mostra a cor real do tema; as outras, a cor do destaque.
    final applied = rvTheme(theme, accent: choice).colorScheme;
    final color = applied.primary;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 72, minHeight: 72),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  key: Key('accent-${choice.name}'),
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: t.colorScheme.onSurface,
                      width: selected ? 3 : 1,
                    ),
                  ),
                  child: selected
                      ? Icon(Icons.check, color: applied.onPrimary)
                      : null,
                ),
                const SizedBox(height: 4),
                Text(label, style: t.textTheme.bodyMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
