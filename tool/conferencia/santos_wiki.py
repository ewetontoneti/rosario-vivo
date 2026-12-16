#!/usr/bin/env python3
"""Confere datas/anos dos santos amostrados (cada 5o dia + datas alteradas) com a Wikipedia FR.
Uso: python tool/conferencia/santos_wiki.py <saida.json>
Marca como 'sem_ano' os anos do texto que nao aparecem na pagina encontrada (revisao manual)."""
import json, re, sys, time, pathlib, urllib.parse
sys.path.insert(0, str(pathlib.Path(__file__).parent))
import wiki
root = pathlib.Path(__file__).resolve().parents[2] / 'app/assets/conteudo/fr/santos.json'
s = json.load(open(root, encoding='utf8'))
sample = [f'{m:02d}{d:02d}' for m in range(1, 13) for d in (5, 10, 15, 20, 25, 30) if f'{m:02d}{d:02d}' in s]
sample += ['0106','0608','0609','0708','0709','0717','0813','1003','1005','1006','1012','1019','1025','1119']
sample = sorted(set(sample))
STOP = re.compile(r'^(Saint|Sainte|Saints|Bienheureux|Bienheureuse|Les|Le|La|Notre-Dame)\s+', re.I)
out = {}
for k in sample:
    nome = s[k]['nome']
    q = STOP.sub('', nome.split(',')[0].split('(')[0]).strip()
    try:
        t = wiki.search(q)
        full = wiki.extract_full(t) if t else ''
    except Exception as e:
        t, full = None, ''
    years = sorted(set(re.findall(r'\b(1?\d{3})\b', s[k]['texto'])))
    miss = [y for y in years if y not in full and not (len(y) == 3 and f'{y}' in full)]
    out[k] = {'nome': nome, 'pagina': t, 'anos_texto': years, 'anos_ausentes': miss, 'len': len(full)}
    print(k, nome[:40], '->', t, 'ausentes:', miss, flush=True)
json.dump(out, open(sys.argv[1], 'w', encoding='utf8'), ensure_ascii=False, indent=1)
