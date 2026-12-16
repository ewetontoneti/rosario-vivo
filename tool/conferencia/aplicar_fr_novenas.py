# Conferencia check 6: retoques de naturalidade em novenas.json (fr)
import json, pathlib
pn = pathlib.Path(__file__).resolve().parents[2] / 'app/assets/conteudo/fr/novenas.json'
n = json.load(open(pn, encoding='utf8'))
def nv(id_):
    return next(x for x in n['novenas'] if x['id'] == id_)
def nsub(id_, a, b):
    nvx = nv(id_)
    for d in nvx['dias']:
        if a in d['texto'] or a == d['tema']:
            d['texto'] = d['texto'].replace(a, b)
            if a == d['tema']: d['tema'] = b
            return
    raise AssertionError((id_, a))
nsub('sao_jose', "Père qui accueille à Bethléem", "Père à Bethléem")
nsub('sao_jose', "assuma la mission de père", "assuma sa mission de père")
nsub('sao_jose', "Il rappelle tous ceux qui élèvent", "Il évoque tous ceux qui élèvent")
nsub('sao_jose', "aux langue et coutumes différentes", "à la langue et aux coutumes différentes")
nsub('sao_jose', "Il rappelle ceux qui ont travaillé", "Il évoque ceux qui ont travaillé")
nsub('sao_jose', "de télévision et de téléphone allumés", "de télévisions et de téléphones allumés")
nsub('sao_jose', "perdus dans les dépendances", "prisonniers des dépendances")
sp = nv('espirito_santo')
sp['abertura'] = sp['abertura'].replace("Viens, Esprit Saint, remplis le cœur de tes fidèles et allume en eux le feu de ton amour. Comme les apôtres réunis avec Marie au Cénacle, nous voulons, en ces neuf jours, attendre ta venue dans la prière. Renouvelle notre foi, éclaire notre intelligence et fortifie notre volonté. Répands sur nous et sur l’Église tes dons.",
  "Venez, Esprit Saint, remplissez le cœur de vos fidèles et allumez en eux le feu de votre amour. Comme les apôtres réunis avec Marie au Cénacle, nous voulons, en ces neuf jours, attendre votre venue dans la prière. Renouvelez notre foi, éclairez notre intelligence et fortifiez notre volonté. Répandez sur nous et sur l’Église vos dons.")
assert sp['abertura'].startswith('Venez')
json.dump(n, open(pn, 'w', encoding='utf8', newline='\n'), ensure_ascii=False, indent=1)
