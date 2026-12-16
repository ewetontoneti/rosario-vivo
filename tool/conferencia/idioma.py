"""Flags text values whose language does not look like Polish (stop-word ratio).
Usage: python tool/conferencia/idioma.py"""
import json, re, pathlib
PL = set("się nie to w z na i do że jest jako który która które przez dla od po przy oraz a o u go jej jego ich jak ale lub był była było byli były tym tej tego czy za bo już też tylko gdy aby oraz są być został została dnia roku świętego świętej".split())
OTHER = set("the of and to in is that for with he she his her as was by on at from who be this which are it an or their had were after has not but one into also when they its el los las que y en un una por con para se su al del lo como mas pero sus le les des du et est une dans pour qui che il per sono nel della delle gli não nao uma dos das do da em os ao são foi pelo pela também mais quando seu sua entre".split())
def words(s): return re.findall(r"[a-ząćęłńóśźżà-ÿ']+", s.lower())
def walk(o, path=""):
    if isinstance(o, str): yield path, o
    elif isinstance(o, dict):
        for k, v in o.items(): yield from walk(v, f"{path}/{k}")
    elif isinstance(o, list):
        for i, v in enumerate(o): yield from walk(v, f"{path}[{i}]")
def flag(t):
    w = words(t)
    if len(w) < 6: return False
    pl = sum(x in PL for x in w); ot = sum(x in OTHER for x in w)
    return ot > pl or ot/len(w) > 0.12
root = pathlib.Path(__file__).resolve().parents[2]
n = 0
for f in [root/"app/assets/conteudo/pl"/(f+".json") for f in ("terco","oracoes","novenas","santos","santoral_names")]:
    for p, t in walk(json.loads(f.read_text(encoding="utf-8"))):
        if flag(t): n += 1; print(f.name, p, "|", t[:90])
arb = json.loads((root/"app/lib/l10n/app_pl.arb").read_text(encoding="utf-8"))
for k, v in arb.items():
    if isinstance(v, str) and not k.startswith("@") and flag(v): n += 1; print("arb", k, "|", v[:90])
print("flagged:", n)
