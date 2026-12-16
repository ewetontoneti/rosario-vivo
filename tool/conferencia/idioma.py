"""Flags Brazilian-Portuguese usage in pt_PT content (marker list).
Usage: python tool/conferencia/idioma.py"""
import json, re, pathlib, sys
sys.stdout.reconfigure(encoding="utf-8")
BR = [r"\bvocê(s)?\b", r"\bestou (rezando|pedindo|\w+ando|\w+endo|\w+indo)\b", r"\bestamos \w+(ando|endo|indo)\b", r"\bestá \w+(ando|endo|indo)\b",
 r"\bcelular(es)?\b", r"\bônibus\b", r"\bregistro\b", r"\bSenhor esteja\b", r"\bônico\b", r"\becon[ôo]mic", r"\bfato(s)?\b", r"\bbênção\b", r"\bcomp[ôo]r\b",
 r"\bAmém\b", r"\bAve[- ]Maria\b", r"\bsituação\b", r"\bequipe\b", r"\bcafé da manhã\b", r"\bpessoal\b", r"\bgente\b", r"\bdesde que\b(?=\s*não)", r"\bconcepção\b",
 r"\bperspectiva\b", r"\bdiretor\b", r"\bdireto\b", r"\bato\b(?! de)", r"\bpapa\b(?=.*Rio)", r"\bcâncer\b", r"\bapelido\b", r"\bnosso senhor\b", r"\bsó\b(?=\s+com)",
 r"\bpra\b", r"\btela\b", r"\bbaixar\b", r"\barquivo\b", r"\bcompartilhar\b", r"\bmandar\b", r"\bgarota\b", r"\bmenino(s)?\b", r"\bmoça\b", r"\bterno\b",
 r"\bem seu coração\b", r"\bem sua vida\b", r"\bseu(s)? (pais|filhos)\b(?=.*você)", r"\bconosco\b", r"\bextra\b", r"\bóptimo\b", r"\bcolégio\b(?=x)",
 r"\bnúmero de telefone\b", r"\bfila\b", r"\bgeladeira\b", r"\btrem\b", r"\bbonde\b", r"\bsorvete\b", r"\bcafé-da-manhã\b", r"\bdemais\b(?=\.)", r"\bquase\b(?=x)",
 r"\bcontatar\b", r"\bcontato\b", r"\bdetecção\b", r"\bdireção\b(?=x)", r"\baspecto\b(?=x)", r"\brecepção\b", r"\bóptica\b", r"\bpensão\b(?=x)",
 r"\bsequer\b(?=x)", r"\bbem-vindo\b(?=x)", r"\bfeito a\b", r"\bnão\s+se\s+preocupe\b", r"\bpreocupe-se\b", r"\bparabenizar\b", r"\bpolícia militar\b", r"\bseminário\b(?=x)",
 r"\bdemônio", r"\bgênero\b", r"\bfêmea\b", r"\bpêssego\b", r"\bpêsames\b(?=x)", r"\bsúdito\b(?=x)", r"\bpassa(r)? a (ser|ter)\b(?=x)", r"\bvai (rezar|ser|estar|ficar)\b(?=x)"]
BR = [re.compile(p, re.I) for p in BR]
def walk(o, path=""):
    if isinstance(o, str): yield path, o
    elif isinstance(o, dict):
        for k, v in o.items(): yield from walk(v, f"{path}/{k}")
    elif isinstance(o, list):
        for i, v in enumerate(o): yield from walk(v, f"{path}[{i}]")
root = pathlib.Path(__file__).resolve().parents[2]
n = 0
files = [root/"app/assets/conteudo/pt_PT"/(f+".json") for f in ("terco","oracoes","novenas","santos","santoral_names")]
srcs = [(f, json.loads(f.read_text(encoding="utf-8"))) for f in files]
srcs.append((root/"app/lib/l10n/app_pt_PT.arb", {k:v for k,v in json.loads((root/"app/lib/l10n/app_pt_PT.arb").read_text(encoding="utf-8")).items() if not k.startswith("@")}))
for f, d in srcs:
    for p, t in walk(d):
        for r in BR:
            m = r.search(t)
            if m: n += 1; print(f.name, p, "|", m.group(0), "|", t[max(0,m.start()-40):m.end()+40].replace("\n"," "))
print("flagged:", n)
