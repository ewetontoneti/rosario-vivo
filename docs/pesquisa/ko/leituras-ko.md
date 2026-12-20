# Leituras em coreano — referências e link

- **Link do botão das leituras:** `https://missa.cbck.or.kr/DailyMissa`
  (매일미사 da CBCK, texto do dia; HTTP 200 conferido em 18 e 20/12/2026). As
  páginas por data (`/DailyMissa/AAAAMMDD`) também respondem 200.
- O app mostra **só a referência**; nunca o texto do lecionário nem da 성경
  (Bíblia da CBCK, 2005), que têm direito autoral.

## Estilo das referências (`app/lib/features/liturgy/refs_ko.dart`)
Conferido nas páginas do 매일미사 (ex.: 20/9/2026 "지혜 3,1-9", "로마 8,31ㄴ-39",
"루카 9,23-26"; 15/8/2026 "묵시 11,19ㄱ; 12,1-6ㄱㄷ.10ㄱㄴㄷ"; 4/1/2026
"시편 72(71)"; 15/8 "1코린 15,20-27ㄱ"):
- siglas da 성경: 창세, 탈출, 레위, ... 마태, 마르, 루카, 요한, 사도, 로마,
  1코린, ... 묵시 (livros numerados sem espaço: "1요한");
- capítulo e versículo com ",", grupos com "." (como a CNBB);
- partes do versículo com ㄱ, ㄴ, ㄷ, ㄹ, ㅁ (a, b, c, d, e);
- salmos com o número hebraico primeiro e o grego entre parênteses:
  "시편 126(125)" onde a CNBB escreve "Sl 125(126)";
- refrão "(◎ 5)" (a CNBB escreve "(R. 5)"); "cf." vira "참조" no fim;
  "ou" vira "또는"; "e" vira "과/와" colado ao número.
- Variantes de digitação nos dados ("(R 33a)", "(R:.1)", "(R . 1)", "cf" sem
  ponto, "10a.c", "l-2") são tratadas; o teste `labels_ko_test.dart` converte
  todas as referências dos dados e exige só siglas coreanas.
- Exceção: Ester 4,17k-z e aa-hh (acréscimos gregos) ficam com as letras latinas.
- Não conferido: algumas siglas raras (Abdias "오바", Sofonias "스바", Ageu
  "하까") vêm da tabela padrão da 성경 2005, sem ver uma página do 매일미사 com elas.
