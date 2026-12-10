import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'liturgy_card.dart';
import 'saint_card.dart';

/// Liturgia de outro dia (aberta pelos "Próximos dias").
class DayScreen extends StatelessWidget {
  const DayScreen({super.key, required this.dayKey});

  final String dayKey;

  @override
  Widget build(BuildContext context) {
    final date = DateFormat(
      "EEEE, d 'de' MMMM",
      'pt_BR',
    ).format(DateTime.parse(dayKey));
    return Scaffold(
      appBar: AppBar(title: Text(date[0].toUpperCase() + date.substring(1))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LiturgyCard(dayKey: dayKey),
          const SizedBox(height: 8),
          SaintCard(dayKey: dayKey),
        ],
      ),
    );
  }
}
