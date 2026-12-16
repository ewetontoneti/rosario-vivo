# Conferencia check 5: nomes oficiais (AELF/Missel) coerentes entre santoral_names.json e santos.json (fr)
import json, pathlib
base = pathlib.Path(__file__).resolve().parents[2] / 'app/assets/conteudo/fr'
nm = json.load(open(base / 'santoral_names.json', encoding='utf8'))
s = json.load(open(base / 'santos.json', encoding='utf8'))
nm['callistus_i_pope'] = 'Saint Callixte Ier, pape et martyr'
nm['christopher_magallanes_priest_and_companions_martyrs'] = 'Saint Christophe Magallanès, prêtre, et ses compagnons, martyrs'
nm['seven_holy_founders_of_the_servite_order'] = 'Les sept saints fondateurs des Servites de Marie'
nm['nereus_of_terracina_and_achilleus_of_terracina_martyrs'] = 'Saints Nérée et Achille, martyrs'
nm['simon_and_jude_apostles'] = 'Saints Simon et Jude, apôtres'
# santos.json usa o mesmo nome do santoral nas datas do Calendario Romano Geral
for k, i in {'0214': 'cyril_constantine_the_philosopher_monk_and_methodius_michael_of_thessaloniki_bishop', '0217': 'seven_holy_founders_of_the_servite_order',
             '0521': 'christopher_magallanes_priest_and_companions_martyrs', '0622': 'john_fisher_bishop_and_thomas_more_martyrs', '0822': 'queenship_of_the_blessed_virgin_mary',
             '0920': 'andrew_kim_tae_gon_priest_paul_chong_ha_sang_and_companions_martyrs', '1002': 'holy_guardian_angels', '1014': 'callistus_i_pope',
             '1028': 'simon_and_jude_apostles', '1112': 'josaphat_kuntsevych_bishop', '1118': 'dedication_of_the_basilicas_of_saints_peter_and_paul_apostles',
             '1121': 'presentation_of_the_blessed_virgin_mary', '1124': 'andrew_dung_lac_priest_and_companions_martyrs', '1223': 'john_of_kanty_priest', '1228': 'holy_innocents_martyrs'}.items():
    s[k]['nome'] = nm[i]
s['1014']['texto'] = s['1014']['texto'].replace('Calixte', 'Callixte')
s['0512']['texto'] = s['0512']['texto'].replace('Nérée et Achillée', 'Nérée et Achille')
json.dump(nm, open(base / 'santoral_names.json', 'w', encoding='utf8', newline='\n'), ensure_ascii=False, indent=1)
json.dump(s, open(base / 'santos.json', 'w', encoding='utf8', newline='\n'), ensure_ascii=False, indent=1)
