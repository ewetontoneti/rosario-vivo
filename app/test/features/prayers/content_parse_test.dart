import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';

const _book = r'''
{"categorias":[{"id":"essenciais","titulo":"Orações essenciais"}],
 "oracoes":[{"id":"pai_nosso","titulo":"Pai-Nosso","categoria":"essenciais","texto":"Pai nosso"},
            {"id":"angelus","titulo":"Ângelus","categoria":"essenciais","texto":"V. O anjo\nR. E ela"}]}
''';

const _novenas = '''
{"novenas":[
 {"id":"aparecida","titulo":"Novena de Aparecida","festa":{"mes":10,"dia":12},
  "abertura":"a","dias":[{"tema":"t","texto":"x"}],"oracaoFinal":"f","encerramento":["pai_nosso"]},
 {"id":"espirito_santo","titulo":"Novena do Espírito Santo","festa":{"movel":"pentecostes"},
  "abertura":"a","dias":[],"oracaoFinal":"f","encerramento":[]},
 {"id":"sagrado_coracao","titulo":"Novena do Sagrado Coração","festa":{"movel":"sagradoCoracao"},
  "abertura":"a","dias":[],"oracaoFinal":"f","encerramento":[]}]}
''';

void main() {
  test('parse_prayer_book', () {
    final b = parsePrayerBook(_book);
    expect(b.categories.single.title, 'Orações essenciais');
    expect(b.prayers.length, 2);
    expect(b.byId['angelus']!.text, 'V. O anjo\nR. E ela');
    expect(b.inCategory('essenciais').map((p) => p.id), [
      'pai_nosso',
      'angelus',
    ]);
  });

  test('novena_dates', () {
    final n = {for (final x in parseNovenas(_novenas)) x.id: x};
    expect(n['aparecida']!.feast.feastIn(2027), DateTime.utc(2027, 10, 12));
    expect(n['aparecida']!.feast.startIn(2027), DateTime.utc(2027, 10, 3));
    expect(n['espirito_santo']!.feast.startIn(2027), DateTime.utc(2027, 5, 7));
    expect(n['sagrado_coracao']!.feast.feastIn(2027), DateTime.utc(2027, 6, 4));
    expect(
      n['sagrado_coracao']!.feast.startIn(2027),
      DateTime.utc(2027, 5, 26),
    );
    expect(n['aparecida']!.closing, ['pai_nosso']);
  });

  test('parse_saints', () {
    final s = parseSaints('{"0613":{"nome":"Santo Antônio","texto":"Viveu"}}');
    expect(s.forDate(DateTime.utc(2027, 6, 13))!.name, 'Santo Antônio');
    expect(s.forDate(DateTime.utc(2027, 6, 14)), isNull);
  });

  test('normalize', () {
    expect(normalize('Oração a SÃO José'), 'oracao a sao jose');
    expect(normalize('Zdrowaś Maryjo, Różaniec ŁÓDŹ'), 'zdrowas maryjo, rozaniec lodz');
    expect(normalize('Gegrüßet Größe ÄÖÜ'), 'gegrusset grosse aou');
    expect(normalize('Ave Maria, Ça Ñandú'), 'ave maria, ca nandu');
  });
}
