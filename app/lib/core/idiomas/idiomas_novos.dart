/// Registro dos 8 idiomas do plano 13. Este arquivo não precisa mudar quando
/// um idioma é ligado: cada agente edita só o seu `idioma_<código>.dart`.
library;

import 'idioma_hr.dart';
import 'idioma_hu.dart';
import 'idioma_id.dart';
import 'idioma_ko.dart';
import 'idioma_lt.dart';
import 'idioma_nl.dart';
import 'idioma_novo.dart';
import 'idioma_sk.dart';
import 'idioma_vi.dart';

export 'idioma_hr.dart';
export 'idioma_hu.dart';
export 'idioma_id.dart';
export 'idioma_ko.dart';
export 'idioma_lt.dart';
export 'idioma_nl.dart';
export 'idioma_novo.dart';
export 'idioma_sk.dart';
export 'idioma_vi.dart';

/// Os 8 idiomas, pelo código (o mesmo de `AppLanguage.name`).
const kIdiomasNovos = <String, IdiomaNovo>{
  'id': idiomaId,
  'vi': idiomaVi,
  'ko': idiomaKo,
  'hu': idiomaHu,
  'nl': idiomaNl,
  'hr': idiomaHr,
  'sk': idiomaSk,
  'lt': idiomaLt,
};
