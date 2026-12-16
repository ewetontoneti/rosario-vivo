#!/usr/bin/env python3
"""Compara cada oracao fixa com textos de fontes (arquivos .txt numa pasta).
Uso: python tool/conferencia/oracoes_fontes.py <lang> <pasta_fontes>
Saida: por oracao, as fontes cuja cobertura (palavras iguais em sequencia) >= 0.97 ('IGUAL')
e as melhores parciais. Fontes: salvar paginas oficiais como texto na pasta.
"""
import json, re, sys, pathlib, difflib, unicodedata
lang, src = sys.argv[1], pathlib.Path(sys.argv[2])
root = pathlib.Path(__file__).resolve().parents[2] / 'app/assets/conteudo' / lang

def norm(t):
    t = t.lower().replace('’', "'").replace('œ', 'oe').replace('\u00a0', ' ')
    t = re.sub(r"[^a-zà-ÿ0-9' ]+", ' ', t)
    t = t.replace("'", ' ')
    return t.split()

prayers = {}
for x in json.load(open(root / 'oracoes.json', encoding='utf8'))['oracoes']:
    prayers[x['id']] = x['texto']
for x in json.load(open(root / 'terco.json', encoding='utf8'))['oracoes']:
    prayers.setdefault(x['id'] if 'id' in x else x.get('titulo'), x['texto'])
sources = {f.name: norm(f.read_text(encoding='utf8', errors='ignore')) for f in sorted(src.glob('*.txt'))}

for pid, txt in prayers.items():
    w = norm(txt)
    if len(w) < 6: continue
    res = []
    for name, s in sources.items():
        sm = difflib.SequenceMatcher(None, s, w, autojunk=False)
        m = sum(b.size for b in sm.get_matching_blocks() if b.size >= 3)
        res.append((m / len(w), name))
    res.sort(reverse=True)
    ok = [n for r, n in res if r >= 0.97]
    print(f'{pid:32s} {"IGUAL: " + ",".join(ok) if ok else "melhor " + ", ".join(f"{n}={r:.2f}" for r, n in res[:2])}')
