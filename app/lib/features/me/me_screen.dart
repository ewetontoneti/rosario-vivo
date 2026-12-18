import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/locale_choice.dart';
import '../../core/theme/rv_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../core/link_port.dart';
import '../../core/review_port.dart';
import '../../core/share_port.dart';
import '../../core/site.dart';
import 'display_settings.dart';

/// Aba Eu: letra, tema e ajustes.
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
          const SizedBox(height: 16),
          Text(l.accentTitle, style: text.titleMedium),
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
                  selected: s.accent == a,
                  onTap: () => n.setAccent(a),
                ),
            ],
          ),
          const Divider(height: 32),
          const _LanguageTile(),
          const _CalendarCountryTile(),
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
            leading: const Icon(Icons.event_available),
            title: Text(l.lifePlanTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/eu/plano-de-vida'),
          ),
          ListTile(
            leading: const Icon(Icons.share_outlined),
            title: Text(l.shareApp),
            onTap: () =>
                ref.read(sharePortProvider).shareText(l.shareText(kSiteUrl)),
          ),
          // TODO(plano-6): no iPhone só volta com o id da App Store
          // (openStoreListing exige appStoreId); até lá o item some.
          if (defaultTargetPlatform != TargetPlatform.iOS)
            ListTile(
              leading: const Icon(Icons.star_outline),
              title: Text(l.rateApp),
              onTap: () => ref.read(reviewPortProvider).openStoreListing(),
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
                      query: 'subject=${Uri.encodeComponent(l.reportSubject)}',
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

/// Tira os acentos só para ordenar nomes.
String _plain(String s) {
  const from = 'áàâãäéèêíìóòôõöúùüçñ'; // l10n-ignore
  const to = 'aaaaaeeeiioooooouuucn';
  var r = s.toLowerCase();
  for (var i = 0; i < from.length; i++) {
    r = r.replaceAll(from[i], to[i]);
  }
  return r;
}

/// Abre uma lista de opções com uma marcada; devolve o valor escolhido.
Future<void> _chooseOne<T>(
  BuildContext context, {
  required String title,
  required T? current,
  required List<(T?, String)> options,
  required void Function(T?) onChosen,
}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: SizedBox(
        width: double.maxFinite,
        child: RadioGroup<T?>(
          groupValue: current,
          onChanged: (v) {
            onChosen(v);
            Navigator.of(ctx).pop();
          },
          child: ListView(
            shrinkWrap: true,
            children: [
              for (final (v, label) in options)
                RadioListTile<T?>(value: v, title: Text(label)),
            ],
          ),
        ),
      ),
    ),
  );
}

class _LanguageTile extends ConsumerWidget {
  const _LanguageTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    ref.watch(appLanguageProvider); // refaz a tela quando a escolha muda
    final choices = ref.read(localeChoicesProvider);
    final current = choices.language;
    final options = <(AppLanguage?, String)>[
      (null, l.languageAuto),
      (AppLanguage.pt, l.languagePt),
      (AppLanguage.ptPT, l.languagePtPT),
      (AppLanguage.es, l.languageEs),
      (AppLanguage.en, l.languageEn),
      (AppLanguage.fr, l.languageFr),
      (AppLanguage.it, l.languageIt),
      (AppLanguage.pl, l.languagePl),
      (AppLanguage.de, l.languageDe),
      (AppLanguage.id, l.languageId),
      (AppLanguage.vi, l.languageVi),
      (AppLanguage.ko, l.languageKo),
      (AppLanguage.hu, l.languageHu),
      (AppLanguage.nl, l.languageNl),
      (AppLanguage.hr, l.languageHr),
      (AppLanguage.sk, l.languageSk),
      (AppLanguage.lt, l.languageLt),
    ];
    return ListTile(
      leading: const Icon(Icons.language),
      title: Text(l.languageTitle),
      subtitle: Text(options.firstWhere((o) => o.$1 == current).$2),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _chooseOne<AppLanguage>(
        context,
        title: l.languageTitle,
        current: current,
        options: options,
        onChosen: choices.setLanguage,
      ),
    );
  }
}

class _CalendarCountryTile extends ConsumerWidget {
  const _CalendarCountryTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    ref.watch(calendarCountryProvider); // refaz a tela quando a escolha muda
    final choices = ref.read(localeChoicesProvider);
    final current = choices.calendar;
    final countries =
        {
          ...kSpanishCountries,
          ...kEnglishCountries,
          ...kPortugueseCountries,
          ...kFrenchCountries,
          ...kItalianCountries,
          ...kPolishCountries,
          ...kGermanCountries,
          ...kNewLanguageCountries,
        }.toList()..sort(
          (a, b) => _plain(
            l.calendarCountryName(a),
          ).compareTo(_plain(l.calendarCountryName(b))),
        );
    final options = <(String?, String)>[
      (null, l.calendarAuto),
      (kBrazilCalendar, l.calendarBrazil),
      for (final c in countries) (c, l.calendarCountryName(c)),
      (kRomanCalendar, l.calendarRoman),
    ];
    return ListTile(
      leading: const Icon(Icons.public),
      title: Text(l.calendarCountryTitle),
      subtitle: Text(
        options.firstWhere((o) => o.$1 == current, orElse: () => options[0]).$2,
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _chooseOne<String>(
        context,
        title: l.calendarCountryTitle,
        current: current,
        options: options,
        onChosen: choices.setCalendar,
      ),
    );
  }
}
