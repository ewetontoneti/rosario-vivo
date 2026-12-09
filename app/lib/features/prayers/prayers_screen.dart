import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class PrayersScreen extends StatelessWidget {
  const PrayersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(appBar: AppBar(title: Text(l.tabPrayers)));
  }
}
