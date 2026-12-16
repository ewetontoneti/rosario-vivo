"""Flags text values whose language does not look like Italian (stop-word ratio).
Usage: python tool/conferencia/idioma.py"""
import json, re, sys, pathlib
sys.stdout.reconfigure(encoding='utf-8')
IT = set("il lo la i gli le un uno una di del della dei delle degli e è che non per con su in nel nella sono come ma si al alla dal dalla anche suo sua suoi sue fu fu dopo molto essere ha hanno quando tra fra più questo questa ci mi ti vi ne dio signore santo santa chiesa".split())
OTHER = set("the of and to is that for with he she his her as was by on at from who be this which are it an or their had were after has not but one into also they its him them thy thee thou thine we our you your all may de la el los las que y en un por se su del lo como mas pero sus le les des du et est une dans pour qui não nao uma dos das do da em os ao são foi pelo pela também mais seu sua entre e o".split())
OTHER -= IT
def words(s): return re.findall(r"[a-zà-ÿ']+", s.lower())
def walk(o, path=""):
    if isinstance(o, str): yield path, o
    elif isinstance(o, dict):
        for k, v in o.items(): yield from walk(v, f"{path}/{k}")
    elif isinstance(o, list):
        for i, v in enumerate(o): yield from walk(v, f"{path}[{i}]")
def flag(t):
    w = words(t)
    if len(w) < 6: return False
    it = sum(x in IT for x in w); ot = sum(x in OTHER for x in w)
    return ot > it or ot/len(w) > 0.15
root = pathlib.Path(__file__).resolve().parents[2]
n = 0
files = [root/"app/assets/conteudo/it"/(f+".json") for f in ("terco","oracoes","novenas","santos","santoral_names")]
for f in files:
    for p, t in walk(json.loads(f.read_text(encoding="utf-8"))):
        if flag(t): n += 1; print(f.name, p, "|", t[:90])
arb = json.loads((root/"app/lib/l10n/app_it.arb").read_text(encoding="utf-8"))
for k, v in arb.items():
    if isinstance(v, str) and not k.startswith("@") and flag(v): n += 1; print("arb", k, "|", v[:90])
print("flagged:", n)
