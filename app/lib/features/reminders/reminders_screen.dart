import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import 'notifier_port.dart';
import 'reminder_settings.dart';

/// Ajustes dos lembretes (aba Eu). Ligar um pede a permissão de avisos.
class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});

  String _time(int m) =>
      '${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(reminderSettingsProvider);
    final n = ref.read(reminderSettingsProvider.notifier);

    Future<void> turn(bool on, void Function(bool) set) async {
      if (!on) return set(false);
      final port = ref.read(notifierProvider);
      bool ok;
      try {
        ok = await port.permissionGranted() || await port.requestPermission();
      } catch (e) {
        debugPrint('Lembretes: falha ao pedir permissão: $e');
        ok = false;
      }
      if (ok) {
        set(true);
      } else if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.remindersDenied)));
      }
    }

    Future<void> pick(int current, void Function(int) set) async {
      final t = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
      );
      if (t != null) set(t.hour * 60 + t.minute);
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.reminders)),
      body: ListView(
        children: [
          SwitchListTile(
            key: const ValueKey('lembrete-terco'),
            title: Text(l.reminderRosary),
            value: s.rosaryOn,
            onChanged: (v) => turn(v, n.setRosary),
          ),
          if (s.rosaryOn)
            ListTile(
              title: Text(l.reminderTime(_time(s.rosaryMinutes))),
              trailing: const Icon(Icons.schedule),
              onTap: () => pick(s.rosaryMinutes, n.setRosaryMinutes),
            ),
          const Divider(),
          SwitchListTile(
            key: const ValueKey('lembrete-angelus'),
            title: Text(l.reminderAngelus),
            subtitle: Text(l.reminderAngelusHint),
            value: s.angelusOn,
            onChanged: (v) => turn(v, n.setAngelus),
          ),
          const Divider(),
          SwitchListTile(
            key: const ValueKey('lembrete-novena'),
            title: Text(l.reminderNovena),
            subtitle: Text(l.reminderNovenaHint),
            value: s.novenaOn,
            onChanged: (v) => turn(v, n.setNovena),
          ),
          if (s.novenaOn)
            ListTile(
              title: Text(l.reminderTime(_time(s.novenaMinutes))),
              trailing: const Icon(Icons.schedule),
              onTap: () => pick(s.novenaMinutes, n.setNovenaMinutes),
            ),
          const Divider(),
          SwitchListTile(
            key: const ValueKey('lembrete-inicio'),
            title: Text(l.reminderNovenaStart),
            subtitle: Text(l.reminderNovenaStartHint),
            value: s.novenaStartOn,
            onChanged: (v) => turn(v, n.setNovenaStart),
          ),
        ],
      ),
    );
  }
}
