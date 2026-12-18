# Calendário do Vietnã (VN)

## Fontes
1. Vatican News em vietnamita, "Lời Chúa hằng ngày" (publica cada dia conforme o lịch phụng vụ da Hội đồng Giám mục Việt Nam): https://www.vaticannews.va/vi/loi-chua-hang-ngay/AAAA/MM/DD.html
2. GCatholic, Lịch Phụng Vụ Việt Nam 2026 e 2027: https://gcatholic.org/calendar/2026/VN-D-vi , https://gcatholic.org/calendar/2027/VN-D-vi
3. HĐGMVN, Ủy ban Phụng tự, aviso sobre a Quarta-feira de Cinzas e o Tết de 2026: https://hdgmvietnam.com/chi-tiet/uy-ban-phung-tu-thong-bao-ve-viec-cu-hanh-le-tro-nam-2026

O site hdgmvietnam.com não abriu para leitura automática; o ordo anual impresso (Lịch Công Giáo) não foi lido. Por isso as regras abaixo vêm do que o Vatican News vi publica dia a dia (que segue o ordo) e do GCatholic.

## Regras
| Regra | Valor | Prova |
|---|---|---|
| Epifania (Chúa Hiển Linh) | domingo entre 2 e 8/1 (`"epifania": "domingo"`) | GCatholic: 4/1/2026 e 3/1/2027, domingo, lễ trọng |
| Ascensão (Thăng Thiên) | domingo (VII da Páscoa) (`ascension_domingo: true`) | Vatican News vi 17/5/2026 (domingo) = "LỄ CHÚA THĂNG THIÊN, lễ trọng". O GCatholic mostra a quinta, mas com a nota "Ascension not transferred" e o link "transferred to Sunday"; o Vatican News, que segue o ordo, vence. |
| Corpus Christi (Mình Máu Thánh) | domingo (`corpus_domingo: true`) | Vatican News vi 4/6/2026 = quinta comum ("Thứ Năm Tuần IX Thường Niên"); GCatholic: 7/6/2026 e 30/5/2027 (domingos) |
| Assunção, Todos os Santos, São José | no dia (Calendário Romano Geral) | Vatican News vi 16/8/2026 = "Chúa Nhật XX Thường Niên" (a Assunção ficou no sábado 15/8) |
| Nossa Senhora do Rosário | 7/10, memória (Geral) | Vatican News vi 4/10/2026 = "Chúa Nhật XXVII Thường Niên" (o GCatholic marca o 1º domingo de outubro como lễ trọng; não confirmado, fica o Geral) |

## Próprio
| id | nome (vi) | data | grau | cor | leituras |
|---|---|---|---|---|---|
| andrew_dung_lac_priest_and_companions_martyrs | Thánh Anrê Dũng Lạc, linh mục, và các bạn tử đạo Việt Nam | 24/11 | solenidade (memória no Geral) | vermelho | Vatican News vi 24/11/2026: 2 Mcb 7,1.20-23.27b-29; Tv 125; Rm 8,31b-39; Lc 9,23-26 |

Observação: muitas paróquias celebram os Mártires também no domingo anterior (o GCatholic põe a solenidade em 15/11/2026 e 14/11/2027, domingo antes de Cristo Rei). O Vatican News vi mantém 24/11 como lễ trọng; o app segue o Vatican News. Em 2030 o 24/11 cai no domingo de Cristo Rei, que prevalece.

## O que ficou de fora (sem regra no `rulesFromJson`)
- **Tết Nguyên Đán** (Ano-Novo lunar): o ordo do Vietnã tem 3 missas próprias — Mồng Một (Cầu bình an năm mới), Mồng Hai (Kính nhớ Tổ tiên và Ông bà Cha mẹ), Mồng Ba (Thánh hóa công ăn việc làm) — em datas do calendário lunar. O `rulesFromJson` só sabe mês/dia fixos e distância da Páscoa. Pedido ao coordenador em `pedidos-ao-coordenador.md`.
- Ngày Quốc Khánh (2/9): missa pela pátria, sem grau litúrgico; fora.
- Bem-aventurado André de Phú Yên (26/7): não aparece no GCatholic nacional nem no Vatican News; fora.
