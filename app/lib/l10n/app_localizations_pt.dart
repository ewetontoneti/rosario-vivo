// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Rosário Vivo';

  @override
  String get tabToday => 'Hoje';

  @override
  String get tabRosary => 'Terço';

  @override
  String get tabPrayers => 'Orações';

  @override
  String get tabMe => 'Eu';

  @override
  String get displayTitle => 'Tamanho da letra';

  @override
  String get displaySample => 'Ave Maria, cheia de graça, o Senhor é convosco.';

  @override
  String get decreaseFont => 'Diminuir a letra';

  @override
  String get increaseFont => 'Aumentar a letra';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeSepia => 'Sépia';
}
