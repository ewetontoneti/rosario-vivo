import json,re,pathlib,sys
sys.stdout.reconfigure(encoding="utf-8")
sys.path.insert(0,"tool/conferencia")
root=pathlib.Path(".")
def walk(o,p=""):
    if isinstance(o,str): yield p,o
    elif isinstance(o,dict):
        for k,v in o.items(): yield from walk(v,p+"/"+k)
    elif isinstance(o,list):
        for i,v in enumerate(o): yield from walk(v,f"{p}[{i}]")
pats={
 "estar+gerundio":r"\b(est(ou|ás|á|amos|ão|ava|avam|ive|eve|iveram|ará)|ficou|ficava|vai|vão|vem|vêm|anda|andava)\s+\w+(ando|endo|indo|ondo)\b",
 "ô/ê":r"\b\w*[aeiou]?[ôê](m|n)(i|e|a|o)\w*\b",
 "me/te proclise inicio":r"(^|[.!?] )(Me|Te|Nos|Lhe) \w+",
 "pra/pro":r"\b(pra|pro|prá)\b",
 "Amém/Ave":r"\b(Amém|Ave)\b",
 "voce":r"\b(você|vocês)\b",
 "BRvocab":r"\b(ônibus|trem|celular|time|equipe|ator|atriz|sorvete|banheiro|ligar para|xícara|café da manhã|rapaz(es)?|moça|garota|guri|cadeia|pedágio|tela|grampo|mouse|site|e-mail|usuário|baixar|app|compartilh\w+|acessar|clicar|download|upload|login|notificaç\w+|aplicativo|tocar em|toque em|toca em)\b",
 "ct/pt(AO)":r"\b\w*(cç|pç)\w*\b",
 "ão/BR":r"\b(concepção|percepção|recepção|exceção|aspecto)\b",
 "seu-genitivo?":r"\b(dele|dela)\b",
 "dom/BR":r"\bDom \w+",
 "facto":r"\b(fato|fatos)\b",
 "quinhentos":r"\b(deficiente|rapariga|presidente)\b",
}
files=[root/"app/assets/conteudo/pt_PT"/(f+".json") for f in ("terco","oracoes","novenas","santos","santoral_names")]
srcs=[(f.name,json.loads(f.read_text(encoding="utf-8"))) for f in files]
arb=json.loads((root/"app/lib/l10n/app_pt_PT.arb").read_text(encoding="utf-8"))
srcs.append(("arb",{k:v for k,v in arb.items() if isinstance(v,str) and not k.startswith("@")}))
want=sys.argv[1:] or list(pats)
for name in want:
    r=re.compile(pats[name],re.I if name not in("me/te proclise inicio",) else 0)
    hits=[]
    for fn,d in srcs:
        for p,t in walk(d):
            for m in r.finditer(t): hits.append((fn,p,m.group(0),t[max(0,m.start()-30):m.end()+30].replace("\n"," ")))
    print("==",name,len(hits))
    from collections import Counter
    c=Counter(h[2].lower() for h in hits)
    print(c.most_common(40))
    if len(hits)<=25 or name in("estar+gerundio","BRvocab","voce","Amém/Ave","pra/pro","me/te proclise inicio","facto"):
        for h in hits[:60]: print("  ",h)
