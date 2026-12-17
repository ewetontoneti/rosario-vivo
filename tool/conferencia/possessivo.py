"""Em Portugal o possessivo leva artigo: 'recebeu o seu manto', 'do seu pai'. Uso: python tool/conferencia/possessivo.py [--aplicar]"""
import json,re,sys,pathlib
sys.stdout.reconfigure(encoding="utf-8")
root=pathlib.Path(__file__).resolve().parents[2]
ART={"seu":"o","sua":"a","seus":"os","suas":"as"}
CONTR={"de":{"seu":"do","sua":"da","seus":"dos","suas":"das"},"em":{"seu":"no","sua":"na","seus":"nos","suas":"nas"},
 "por":{"seu":"pelo","sua":"pela","seus":"pelos","suas":"pelas"},"a":{"seu":"ao","sua":"à","seus":"aos","suas":"às"}}
DET=set("o a os as um uma uns umas do da dos das no na nos nas ao à aos às pelo pela pelos pelas num numa deste desta desse dessa neste nesta nesse nessa este esta esse essa aquele aquela nosso nossa vosso vossa meu minha teu tua cada outro outra outros outras muito muita muitos muitas pouco poucos".split())
SEMART=set("com sem sobre entre sob até contra desde após perante para ante".split())
TODO={"todo","toda","todos","todas","ambos","ambas"}
R=re.compile(r"(?<![\w’'-])(\w+\s+)?(seu|sua|seus|suas|Seu|Sua|Seus|Suas)\b(?!-)")
def fix_text(t):
    n=0
    def rep(m):
        nonlocal n
        prev=(m.group(1) or ""); p=m.group(2); pl=p.lower(); cap=p[0].isupper()
        pw=prev.strip().lower()
        if cap and not prev: n+=1; return ART[pl].capitalize()+" "+pl
        if not prev: n+=1; return ART[pl]+" "+p
        if pw in DET: return m.group(0)
        nxt=m.string[m.end():m.end()+8].strip().lower()
        if pw=="em" and (nxt.startswith("honra") or nxt.startswith("louvor")): return m.group(0)
        if pw in CONTR: n+=1; return CONTR[pw][pl]+" "+pl
        if pw in TODO: n+=1; return prev+ART[pl]+" "+pl
        n+=1; return prev+ART[pl]+" "+(pl if not cap else pl)
    # sentence start capital handled above; for prev-sentence-start (prev ends with '. ') the previous word is lowercase ok
    t2=R.sub(rep,t)
    return t2,n
def walk(o):
    if isinstance(o,str): return fix_text(o)
    tot=0
    if isinstance(o,dict):
        for k in o:
            if k in("nome","titulo","id"): continue
            o[k],c=walk(o[k]); tot+=c
    elif isinstance(o,list):
        for i in range(len(o)): o[i],c=walk(o[i]); tot+=c
    return o,tot
if __name__=="__main__":
    ap="--aplicar" in sys.argv
    for f in("santos","novenas"):
        p=root/f"app/assets/conteudo/pt_PT/{f}.json"
        d=json.loads(p.read_bytes().decode("utf-8")); old=json.dumps(d,ensure_ascii=False)
        d,c=walk(d); print(f,c)
        if ap: p.write_bytes((json.dumps(d,ensure_ascii=False,indent=1).replace("\n","\r\n")+"\r\n").encode("utf-8"))
