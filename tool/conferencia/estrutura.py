"""Structure check: pt_PT JSON ids/keys equal pt; ARB keys/placeholders equal pt."""
import json, re, pathlib
root = pathlib.Path(__file__).resolve().parents[2]
C = root/"app/assets/conteudo"
def L(p): return json.loads(p.read_text(encoding="utf-8"))
def shape(o):
    if isinstance(o, dict): return {k: shape(v) for k, v in o.items()}
    if isinstance(o, list): return [shape(v) for v in o]
    return type(o).__name__
bad = 0
for f in ("terco","oracoes","novenas","santos"):
    a, b = L(C/f"{f}.json"), L(C/"pt_PT"/f"{f}.json")
    if shape(a) != shape(b):
        bad += 1; print("SHAPE DIFF", f)
        def d(x, y, p=""):
            if isinstance(x, dict) and isinstance(y, dict):
                for k in set(x)|set(y):
                    if k not in x or k not in y: print("  key", p, k, "pt" if k in x else "pt_PT")
                    else: d(x[k], y[k], p+"/"+k)
            elif isinstance(x, list) and isinstance(y, list):
                if len(x) != len(y): print("  len", p, len(x), len(y))
                for i,(u,v) in enumerate(zip(x,y)): d(u, v, f"{p}[{i}]")
            elif type(x) != type(y): print("  type", p)
        d(shape(a), shape(b))
    # id equality for lists
    def ids(o): return [x.get("id") for x in o] if isinstance(o, list) else None
    for k in a if isinstance(a, dict) else []:
        if isinstance(a[k], list) and a[k] and isinstance(a[k][0], dict) and "id" in a[k][0]:
            if ids(a[k]) != ids(b[k]): bad += 1; print("ID ORDER DIFF", f, k)
    if f == "santos" and list(a) != list(b): bad += 1; print("santos key order differs")
sp = L(C/"santoral.json"); sn = L(C/"pt_PT/santoral_names.json")
print("santoral", len(sp), "names", len(sn), "ids sem nome:", [x["id"] for x in sp if x["id"] not in sn], "nomes extra:", sorted(set(sn)-{x["id"] for x in sp}))
pa, pe = L(root/"app/lib/l10n/app_pt.arb"), L(root/"app/lib/l10n/app_pt_PT.arb")
ka = {k for k in pa if not k.startswith("@")}; ke = {k for k in pe if not k.startswith("@")}
print("arb (parcial) chaves que nao existem em pt:", sorted(ke-ka), "| total override", len(ke))
ph = lambda s: sorted(set(re.findall(r"\{(\w+)[,}]", s)))
for k in ka & ke:
    if isinstance(pa[k],str) and pa[k]==pe[k]: print('IGUAL AO PT (desnecessario)',k)
    if ph(pa[k]) != ph(pe[k]): bad += 1; print("PLACEHOLDER", k, ph(pa[k]), ph(pe[k]))
print("bad", bad)
