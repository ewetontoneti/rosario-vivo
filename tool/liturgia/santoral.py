"""Gera app/assets/conteudo/santoral.json: santos e festas de data fixa do
Calendário Romano Geral + Américas + Brasil, com os nomes em português.

Fonte: romcal (github.com/romcal/romcal, licença MIT), lido sem executar:
  rites/roman1969/src/calendars/general-roman/index.ts
  rites/roman1969/src/calendars/regions/americas.ts
  rites/roman1969/src/calendars/countries/brazil/index.ts
  rites/roman1969/src/locales/pt-br.ts

Uso: python -I tool/liturgia/santoral.py <pasta rites/roman1969/src do romcal>
As transferências para o domingo (Pedro e Paulo, Assunção, Todos os Santos)
e as datas móveis ficam no código do app (calendar.dart).
"""
import json
import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
SAIDA = RAIZ / "app" / "assets" / "conteudo" / "santoral.json"

GRAU = {
    "GeneralSolemnity_3": "solenidade",
    "ProperOfTimeSolemnity_2": "solenidade",
    "GeneralLordFeast_5": "festa_senhor",
    "GeneralFeast_7": "festa",
    "GeneralMemorial_10": "memoria",
    "OptionalMemorial_12": "facultativa",
}


def grau(prec: str) -> str:
    if prec in GRAU:
        return GRAU[prec]
    if "Solemnity" in prec:
        return "solenidade"
    if "Feast" in prec:
        return "festa"
    if "Memorial" in prec and "Optional" not in prec:
        return "memoria"
    if "Optional" in prec:
        return "facultativa"
    raise ValueError(prec)


def blocos(ts: str) -> dict:
    """{id: texto do bloco} das entradas de `inputs`."""
    corpo = ts[ts.index("inputs: Inputs = {"):]
    saida = {}
    for m in re.finditer(r"^    (\w+): \{\n(.*?)^    \},", corpo, re.M | re.S):
        saida[m.group(1)] = m.group(2)
    return saida


def campos(bloco: str) -> dict:
    c = {}
    p = re.search(r"precedence: Precedences\.(\w+)", bloco)
    if p:
        c["prec"] = p.group(1)
    d = re.search(r"dateDef: \{ month: (\d+), date: (\d+) \}", bloco)
    if d:
        c["mes"], c["dia"] = int(d.group(1)), int(d.group(2))
    if "dateDef: { dateFn" in bloco:
        c["movel"] = True
    cor = re.search(r"colors: (?:\[)?Colors\.(\w+)", bloco)
    if cor:
        c["cor"] = cor.group(1).lower()
    loc = re.search(r"customLocaleId: '(\w+)'", bloco)
    if loc:
        c["nomeId"] = loc.group(1)
    return c


def nomes(ts: str) -> dict:
    corpo = ts[ts.index("  names: {"):ts.index("  ordinals: {")]
    saida = {}
    for m in re.finditer(r"^    (\w+):\s*\n?\s*'([^']*)'", corpo, re.M):
        saida.setdefault(m.group(1), m.group(2))
    return saida


# Correções de português nos nomes do romcal.
NOMES_CORRIGIDOS = {
    "visitation_of_mary": "Visitação de Nossa Senhora",
}


def main(src: Path) -> None:
    cal = src / "calendars"
    camadas = [
        cal / "general-roman" / "index.ts",
        cal / "regions" / "americas.ts",
        cal / "countries" / "brazil" / "index.ts",
    ]
    dados: dict = {}
    for arq in camadas:
        for ident, bloco in blocos(arq.read_text(encoding="utf-8")).items():
            dados.setdefault(ident, {}).update(campos(bloco))
    pt = nomes((src / "locales" / "pt-br.ts").read_text(encoding="utf-8"))
    saida = []
    for ident, c in dados.items():
        if c.get("movel") or "mes" not in c:
            continue
        nome = (NOMES_CORRIGIDOS.get(ident) or pt.get(c.get("nomeId", ident))
                or pt.get(ident))
        if not nome:
            raise SystemExit(f"sem nome em português: {ident}")
        g = grau(c["prec"])
        cor = c.get("cor", "white")
        saida.append({"id": ident, "nome": nome, "mes": c["mes"],
                      "dia": c["dia"], "grau": g, "cor": cor})
    saida.sort(key=lambda s: (s["mes"], s["dia"], s["id"]))
    SAIDA.write_text(json.dumps(saida, ensure_ascii=False, indent=1) + "\n",
                     encoding="utf-8")
    print(f"{len(saida)} celebrações -> {SAIDA}")


if __name__ == "__main__":
    main(Path(sys.argv[1]))
