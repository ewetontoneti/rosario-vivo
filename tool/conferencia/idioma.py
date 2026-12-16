#!/usr/bin/env python3
"""Sinaliza valores de texto cujo idioma nao e o esperado (stop-words).
Uso: python tool/conferencia/idioma.py [fr]
"""
import json, re, sys, pathlib

LANG = sys.argv[1] if len(sys.argv) > 1 else 'fr'
ROOT = pathlib.Path(__file__).resolve().parents[2]

SW = {
 'fr': set("le la les un une des du de et est que qui dans pour par sur avec ne pas nous vous il elle ils ce cette son sa ses au aux en se ont a été être fut mourut naquit comme mais ou où votre notre nos vos leur leurs lui toi tu je mon ma mes ton ta tes y plus tout tous toute très aussi puis après avant entre sans sous afin".split()),
 'pt': set("o a os as um uma de do da dos das e é que em para por com não se seu sua seus suas ao aos na no nas nos foi ser são como mas ou onde nosso nossa vosso vossa lhe ele ela eles muito também depois antes entre sem sob".split()),
 'en': set("the and of to in is that for with was by as on his her their from at this which be are not it an or".split()),
 'es': set("el la los las un una de del y es que en para por con no se su sus al lo como pero o donde nuestro nuestra fue ser son muy también después antes entre sin sobre".split()),
}
# palavras que existem nos dois idiomas nao ajudam; tirar da lista do idioma alvo "concorrente"
for other in SW:
    if other != LANG:
        SW[other] = SW[other] - SW[LANG]

def words(t):
    t = re.sub(r"\{[^{}]*\}", " ", t)  # placeholders ICU
    return re.findall(r"[a-zà-ÿœ]+", t.lower())

def score(t):
    w = words(t)
    if not w: return None
    c = {k: sum(1 for x in w if x in v) / len(w) for k, v in SW.items()}
    return len(w), c

def walk(o, path=''):
    if isinstance(o, str):
        yield path, o
    elif isinstance(o, dict):
        for k, v in o.items():
            yield from walk(v, f'{path}/{k}')
    elif isinstance(o, list):
        for i, v in enumerate(o):
            yield from walk(v, f'{path}[{i}]')

def files():
    d = ROOT / 'app/assets/conteudo' / LANG
    for f in sorted(d.glob('*.json')):
        yield f, json.load(open(f, encoding='utf8'))
    arb = ROOT / f'app/lib/l10n/app_{LANG}.arb'
    yield arb, {k: v for k, v in json.load(open(arb, encoding='utf8')).items() if not k.startswith('@')}

bad = 0; total = 0
for f, data in files():
    for p, t in walk(data):
        if p.endswith(('/id', '/cor', '/grau')) or re.fullmatch(r'[a-z_0-9]+', t): continue
        r = score(t)
        if not r: continue
        n, c = r
        if n < 8: continue  # nomes e titulos curtos nao dao sinal
        total += 1
        mine = c[LANG]
        other = max((v, k) for k, v in c.items() if k != LANG)
        if other[0] >= mine*0.8 or mine < 0.12:
            bad += 1
            print(f'{f.name}{p}: n={n} {LANG}={mine:.2f} {other[1]}={other[0]:.2f} :: {t[:90]}')
print(f'verificados={total} sinalizados={bad}')
