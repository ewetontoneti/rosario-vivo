# Conferencia check 6: retoques de naturalidade em santos.json (fr)
import json, pathlib
p = pathlib.Path(__file__).resolve().parents[2] / 'app/assets/conteudo/fr/santos.json'
s = json.load(open(p, encoding='utf8'))
def sub(k, a, b):
    assert a in s[k]['texto'], (k, a)
    s[k]['texto'] = s[k]['texto'].replace(a, b)
s['0313']['texto'] = "Saint Rodrigue, prêtre, et saint Salomon furent martyrs à Cordoue, en Espagne, en 857, sous domination musulmane. Le récit de l’époque, écrit par saint Euloge, raconte que Rodrigue fut dénoncé par son propre frère. Emprisonné avec Salomon, il fut décapité avec lui."
sub('0603', "dans l’actuelle Ouganda", "dans l’actuel Ouganda")
sub('0512', "confiez à Dieu votre subsistance", "confiez à Dieu vos besoins de chaque jour")
sub('0531', "s’écria : Bénie es-tu entre toutes les femmes.", "s’écria : « Bénie es-tu entre toutes les femmes. »")
sub('0627', "il défendit que Jésus est", "il soutint que Jésus est")
sub('0627', " Ce jour, on célèbre aussi Notre-Dame du Perpétuel Secours.", "")
json.dump(s, open(p, 'w', encoding='utf8', newline='\n'), ensure_ascii=False, indent=1)

