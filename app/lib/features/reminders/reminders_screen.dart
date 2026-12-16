import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import 'notification_permission.dart';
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
    final permission = ref.watch(notificationPermissionProvider);

    Future<bool> allow() async {
      final ok = await ref
          .read(notificationPermissionProvider.notifier)
          .ensure();
      if (!ok && context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.remindersDenied)));
      }
      return ok;
    }

    Future<void> turn(bool on, void Function(bool) set) async {
      if (!on) return set(false);
      if (await allow()) set(true);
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
          // Lembrete ligado, mas o celular não deixa mostrar avisos (a
          // pessoa tirou a permissão nos ajustes): avisa e oferece religar.
          if (s.anyOn && permission == false)
            Card(
              key: const ValueKey('lembretes-sem-permissao'),
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.remindersOffInPhone,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: allow,
                      child: Text(l.remindersAllow),
                    ),
                  ],
                ),
              ),
            ),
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
