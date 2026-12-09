import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class RosaryHomeScreen extends StatelessWidget {
  const RosaryHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(appBar: AppBar(title: Text(l.tabRosary)));
  }
}
