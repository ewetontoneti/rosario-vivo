# Calendário litúrgico da Indonésia (plano 13)

Arquivo: `app/assets/conteudo/calendarios/ID.json`. Nomes em português:
`calendarios/nomes_pt.ID.json`. Leituras próprias:
`app/assets/conteudo/leituras_propias.id.json`.

## Fontes
- GCatholic, calendário da Indonésia em indonésio: https://gcatholic.org/calendar/2025/ID-id ,
  /2026/ID-id , /2027/ID-id e /2030/ID-id (baixados e comparados).
- Iman Katolik, calendário litúrgico do mês com leituras:
  https://www.imankatolik.or.id/kalender.php (dezembro de 2026, conferido).
- Liputan6, "Kalender Liturgi bulan Agustus" (leituras da Missa da
  Independência, com versículos).

Nenhuma fonte é um documento da própria KWI (o "Kalender Liturgi" impresso da
KWI não está na internet). Pedimos conferência humana (ver relatório).

## Regras
| regra | decisão | fonte |
|---|---|---|
| Epifania | domingo entre 2 e 8 de janeiro (`"epifania": "domingo"`) | GCatholic 2025-2030 (ex.: 2027 em 3/1); Iman Katolik |
| Ascensão | quinta-feira (`ascension_domingo: false`); é também feriado nacional "Kenaikan Isa Almasih" | GCatholic |
| Corpus Christi | domingo (`corpus_domingo: true`) | GCatholic (ex.: 2027 em 30/5) |
| Solenidades no domingo | nenhuma regra própria (`al_domingo` vazio) | — |
| Celebrações tiradas | nenhuma (`quitar` vazio) | — |

## Próprio
| data | id | nome (id) | grau | cor | leituras |
|---|---|---|---|---|---|
| 17/8 | indonesia_independence_day | Hari Raya Kemerdekaan Republik Indonesia | solenidade (o GCatholic mostra em 2025 no lugar do domingo) | branco | Eclo 10,1-8; Sl 100(101),1a.2ac.3a.6-7; 1Pd 2,13-17; Mt 22,15-21 (Liputan6, com versículos; uma fonte) |
| 1/12 | dionysius_and_redemptus_martyrs | Beato Dionisius dan Redemptus, biarawan dan martir | memória (Iman Katolik: "Perayaan Wajib") | vermelho | as do dia do Advento (o Iman Katolik traz Is 11,1-10 etc.) |
| 3/12 | francis_xavier_priest | Santo Fransiskus Xaverius, imam | festa (Iman Katolik: "Pesta") | branco | 1Cor 9,16-19.22-23; Sl 116(117),1.2; Mc 16,15-20 (Iman Katolik; as mesmas da Índia) |

Sem fonte com versículos de 2 lugares: as leituras da Independência (só a
Liputan6 traz os versículos; outras páginas citam só os livros). O refrão do
salmo dessa missa não foi achado: ficou sem refrão.

## Link das leituras do dia
`https://www.imankatolik.or.id/kalender.php` responde HTTP 200 e mostra, para
cada dia do mês, a celebração, as referências das leituras e a cor. Não é um
site oficial da KWI, mas é o calendário litúrgico católico mais usado na
internet indonésia. O Vatican News em indonésio não tem página de leituras do
dia (testado: 404).
