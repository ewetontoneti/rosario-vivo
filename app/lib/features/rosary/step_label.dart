import '../../l10n/app_localizations.dart';
import 'rosary_script.dart';

/// Rótulo de posição do passo, ex.: "2º Mistério Doloroso · 4ª Ave-Maria".
/// Vazio nas orações de abertura e de encerramento.
String stepLabel(RosaryStep s, AppLocalizations l) {
  String withBead(String base, String? bead) =>
      bead == null ? base : '$base · $bead';
  if (s.intro != null) return withBead(l.introLabel, l.aveOrdinal(s.intro!));
  if (s.mystery == null) return '';
  if (s.set != null) {
    return withBead(
      l.mysteryOrdinal('${s.mystery!}', s.set!.name),
      s.bead == null ? null : l.aveOrdinal(s.bead!),
    );
  }
  // Terço da Misericórdia: dezenas sem mistério.
  return withBead(
    l.mercyDecade(s.mystery!),
    s.bead == null ? null : l.beadOrdinal(s.bead!),
  );
}
