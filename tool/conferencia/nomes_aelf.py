#!/usr/bin/env python3
"""Compara santoral_names.json (fr) com os nomes do calendario romano da AELF (api.aelf.org, zona 'romain').
Uso: python tool/conferencia/nomes_aelf.py <saida.json>"""
import json, sys, time, pathlib, urllib.request
base = pathlib.Path(__file__).resolve().parents[2] / 'app/assets/conteudo'
sa = json.load(open(base / 'santoral.json', encoding='utf8'))
nm = json.load(open(base / 'fr/santoral_names.json', encoding='utf8'))
res = {}
dates = sorted({(x['mes'], x['dia']) for x in sa})
for m, d in dates:
    u = f'https://api.aelf.org/v1/informations/2027-{m:02d}-{d:02d}/romain'
    try:
        j = json.load(urllib.request.urlopen(urllib.request.Request(u, headers={'User-Agent': 'conferencia-nomes/1.0'}), timeout=30))['informations']
    except Exception as e:
        j = {'erreur': str(e)}
    res[f'{m:02d}{d:02d}'] = {'fete': j.get('fete'), 'degre': j.get('degre'), 'ligne2': j.get('ligne2'), 'ligne3': j.get('ligne3')}
    time.sleep(0.3)
out = []
for x in sa:
    k = f"{x['mes']:02d}{x['dia']:02d}"
    out.append({'id': x['id'], 'data': k, 'fr': nm.get(x['id']), 'aelf': res[k]})
json.dump(out, open(sys.argv[1], 'w', encoding='utf8'), ensure_ascii=False, indent=1)
print(len(out))
