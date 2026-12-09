import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import 'rosary_script.dart';
import 'rosary_session.dart';

/// Ajustes do terço: cada parte liga e desliga.
class RosaryOptionsScreen extends ConsumerWidget {
  const RosaryOptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final o = ref.watch(rosaryOptionsProvider);
    final n = ref.read(rosaryOptionsProvider.notifier);
    RosaryOptions copy({
      bool? oferecimento,
      bool? abertura,
      bool? oMeuJesus,
      bool? agradecimento,
      bool? salveRainha,
    }) => RosaryOptions(
      oferecimento: oferecimento ?? o.oferecimento,
      abertura: abertura ?? o.abertura,
      oMeuJesus: oMeuJesus ?? o.oMeuJesus,
      agradecimento: agradecimento ?? o.agradecimento,
      salveRainha: salveRainha ?? o.salveRainha,
    );
    return Scaffold(
      appBar: AppBar(title: Text(l.rosaryOptionsTitle)),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text(l.optOferecimento),
            value: o.oferecimento,
            onChanged: (v) => n.set(copy(oferecimento: v)),
          ),
          SwitchListTile(
            title: Text(l.optAbertura),
            value: o.abertura,
            onChanged: (v) => n.set(copy(abertura: v)),
          ),
          SwitchListTile(
            title: Text(l.optOMeuJesus),
            value: o.oMeuJesus,
            onChanged: (v) => n.set(copy(oMeuJesus: v)),
          ),
          SwitchListTile(
            title: Text(l.optAgradecimento),
            value: o.agradecimento,
            onChanged: (v) => n.set(copy(agradecimento: v)),
          ),
          SwitchListTile(
            title: Text(l.optSalveRainha),
            value: o.salveRainha,
            onChanged: (v) => n.set(copy(salveRainha: v)),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(l.optAppliesNext),
          ),
        ],
      ),
    );
  }
}
