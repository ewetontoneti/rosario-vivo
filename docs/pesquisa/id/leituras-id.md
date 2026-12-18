# Referências das leituras em indonésio (plano 13)

Código: `app/lib/features/liturgy/refs_id.dart` (testes em
`test/features/liturgy/labels_id_test.dart`). O app mostra só a referência;
nunca o texto da Alkitab nem do lecionário (protegidos).

## Estilo adotado
- Siglas da Alkitab Deuterokanonika (LAI/LBI), as mesmas dos calendários
  católicos indonésios: Kej, Kel, Im, Bil, Ul, Yos, Hak, Rut, 1Sam, 2Sam,
  1Raj, 2Raj, 1Taw, 2Taw, Ezr, Neh, Tob, Ydt, Est, 1Mak, 2Mak, Ayb, Mzm, Ams,
  Pkh, Kid, Keb, Sir, Yes, Yer, Rat, Bar, Yeh, Dan, Hos, Yl, Am, Ob, Yun, Mi,
  Nah, Hab, Zef, Hag, Za, Mal; Mat, Mrk, Luk, Yoh, Kis, Rm, 1Kor, 2Kor, Gal,
  Ef, Flp, Kol, 1Tes, 2Tes, 1Tim, 2Tim, Tit, Flm, Ibr, Yak, 1Ptr, 2Ptr, 1Yoh,
  2Yoh, 3Yoh, Yud, Why.
- Livros numerados sem espaço ("1Kor"), capítulo e versículo com ":"
  ("Yoh 3:16-18"), grupos de versículos com "." (como na CNBB; o Iman Katolik
  mistura "," e ".").
- Salmos na numeração hebraica, a da Alkitab: a CNBB escreve "Sl 71(72)", o app
  mostra "Mzm 72" (Iman Katolik, 17/12/2026: "Mzm 72:1-2,3-4ab,7-8,17").
- Refrão "(R. 7)" vira "(Ref. 7)", como o "Ref." do Mazmur Tanggapan.
- "ou" vira "atau", "e" entre versículos vira "dan", "cf." vira "bdk."
  (bandingkan).

## Exemplos conferidos (Iman Katolik, dezembro de 2026)
| dia | fonte | app |
|---|---|---|
| 3/12 | 1Kor. 9:16-19.22-23; Mzm. 117:1.2; Mrk. 16:15-20 | 1Kor 9:16-19.22-23; Mzm 117:1.2 (Ref. Mrk 16:15); Mrk 16:15-20 |
| 8/12 | Kej. 3:9-15.20; Mzm. 98:1.2-3ab.3bc-4; Ef. 1:3-6.11-12; Luk. 1:26-38 | mesmas siglas e números |
| 17/12 | Kej. 49:2,8-10; Mzm. 72:1-2,3-4ab,7-8,17; Mat. 1:1-17 | Kej 49:2.8-10; Mzm 72:1-2.3-4ab.7-8.17; Mat 1:1-17 |

O teste `every_reference_of_all_data_converts_without_unknown_book` converte
todas as referências de todos os arquivos de leituras (mais de 1000) e
confere que nenhuma fica com sigla desconhecida, "Sl", "ou" ou "(R.".
