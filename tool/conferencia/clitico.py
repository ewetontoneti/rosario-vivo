"""Pronome átono: em Portugal, sem palavra atractiva, o pronome vai depois do verbo (mostra-nos).
Uso: python tool/conferencia/clitico.py [--aplicar]"""
import json,re,sys,pathlib
sys.stdout.reconfigure(encoding="utf-8")
root=pathlib.Path(__file__).resolve().parents[2]
ATRAI=set("que não nem se quando como onde porque pois já também só sempre nunca ainda todos todas tudo nada ninguém quem qual quais cujo cuja quanto quantos mais menos muito pouco talvez embora enquanto assim apenas até logo depois antes bem ali aqui hoje ontem amanhã quase mesmo".split())
SUJ=r"(?:Ele|Ela|Deus|Jesus|Maria|José|Cristo|Igreja|Conceição|Francisco|Teresa|[A-ZÀ-Ý][a-zà-ÿ]+)"
R=re.compile(r"(?<![\w-])("+SUJ+r")\s+(nos|me|te|lhe|lhes)\s+([a-zà-ÿ]+)\b")
def clause_start(t,i):
    j=max(t.rfind(c,0,i) for c in ".;:!?—(\"“”,")
    return j+1
def fix(t,show=None):
    out=[];last=0
    for m in R.finditer(t):
        cs=clause_start(t,m.start())
        pre=re.findall(r"[a-zà-ÿ]+",t[cs:m.start()].lower())
        sujstart=m.start()
        if any(w in ATRAI for w in pre): continue
        # sujeito precisa de ser o início da oração ou vir depois de preposição/"e"
        v=m.group(3)
        if m.group(1) in ("Também","Nada","Tudo","Só","Já","Não","Quem","Que"): continue
        if v in ("o","a","os","as","de","que","em","ao","na","no","do","da"): continue
        if not re.search(r"(a|e|ou|ia|am|em|ão|ava|ou|eu|iu|ve|ã|ê|i)$",v): continue
        if v.endswith("ão") or v.endswith("am") or v.endswith("em") or True: pass
        if show is not None: show.append(m.group(0)+"   <- "+t[max(0,m.start()-30):m.end()+20])
        new=f"{m.group(1)} {v}-{m.group(2)}"
        out.append((m.start(),m.end(),new))
    for s,e,n in reversed(out): t=t[:s]+n+t[e:]
    return t,len(out)
def walk(o,show):
    if isinstance(o,str): return fix(o,show)
    tot=0
    if isinstance(o,dict):
        for k in o: o[k],c=walk(o[k],show); tot+=c
    elif isinstance(o,list):
        for i in range(len(o)): o[i],c=walk(o[i],show); tot+=c
    return o,tot
if __name__=="__main__":
    ap="--aplicar" in sys.argv
    for f in ("terco","oracoes","novenas","santos"):
        p=root/f"app/assets/conteudo/pt_PT/{f}.json"
        raw=p.read_bytes().decode("utf-8"); show=[]
        new,c=fix(raw,show)
        json.loads(new)
        print(f,c)
        for x in show: print("  ",x)
        if ap and c: p.write_bytes(new.encode("utf-8"))
