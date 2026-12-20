# Calendário da Coreia (KR) — fontes e decisões

Arquivo: `app/assets/conteudo/calendarios/KR.json` (+ `nomes_pt.KR.json`,
`leituras_propias.ko.json`).

## Fonte principal
**매일미사** da Conferência Episcopal da Coreia (CBCK), `https://missa.cbck.or.kr/DailyMissa/AAAAMMDD`
(segue o ordo da CBCK; páginas conferidas em 20/12/2026, todas HTTP 200):

| Data | O que a página mostra | Decisão no app |
|---|---|---|
| 04/01/2026 (domingo) | [백] 주님 공현 대축일 | `"epifania": "domingo"` |
| 17/05/2026 (domingo) | [백] 주님 승천 대축일 (홍보 주일) | `"ascension_domingo": true` |
| 07/06/2026 (domingo) | [백] 지극히 거룩하신 그리스도의 성체 성혈 대축일 | `"corpus_domingo": true` |
| 29/05/2026 | [홍] 복자 윤지충 바오로와 동료 순교자들 e [백] 성 바오로 6세 교황 | próprio, memória, vermelho |
| 20/09/2026 | 성 김대건 안드레아 사제와 성 정하상 바오로와 동료 순교자들 대축일 (지혜 3,1-9; 로마 8,31ㄴ-39; 루카 9,23-26) | próprio, **solenidade**, vermelho, com leituras |
| 08/12/2026 | [백] 한국 교회의 수호자, 원죄 없이 잉태되신 복되신 동정 마리아 대축일 | próprio só para o nome (padroeira); leituras do Geral (`clave: "1208"`) |
| 05/07/2026 e 2025 | nota: "과거 대축일이었던 7월 5일에 신심 미사를 드리되 성대하게" | **fora** do calendário (é missa devocional, não celebração do ordo) |
| 15/08/2026 | [백] 성모 승천 대축일 (dia de preceito) | igual ao Geral |

Outra referência: GCatholic, calendário da Coreia.

## Próprio (KR.json)
- `paul_yun_ji_chung_and_companions_martyrs` — 29/5, memória, vermelho. Beatificados por Francisco em Seul (16/8/2014). Leituras do Comum dos mártires (Ap 12,10-12a; Sl 33(34); Jo 12,24-26). No 매일미사 aparece ao lado de São Paulo VI (memória facultativa do Geral).
- `andrew_kim_tae_gon_priest_paul_chong_ha_sang_and_companions_martyrs` — 20/9, solenidade na Coreia (no Geral é memória). Leituras conferidas no 매일미사 2026. Em 2026 cai no domingo; a solenidade prevalece sobre o domingo do Tempo Comum.
- `immaculate_conception_of_the_blessed_virgin_mary` — 8/12, nome coreano com "한국 교회의 수호자".

## O que ficou de fora (sem regra no `rulesFromJson` ou sem grau)
- **설 (Ano-Novo lunar) e 추석 (Chuseok)**: o Missal coreano tem missas próprias nessas datas do calendário lunar (como o Tết no Vietnã). O `rulesFromJson` só sabe dia fixo e distância da Páscoa; os dias mostram a féria. Ver pedido ao coordenador.
- 7/5 (김대건 안드레아): missa devocional, não entra.
- Domingo transferido do 20/9: muitas paróquias celebram a solenidade no domingo mais próximo (외적 장엄); o app segue a data do ordo.
- Jornadas (6/25 dia de oração pela reconciliação do povo, 순교자 성월 em setembro, 성모 성월 em maio): sem grau litúrgico; não entram.
