#!/usr/bin/env python3
"""Segunda rodada de conferencia das oracoes em frances (16/12/2026).
Aplica os textos conferidos com fontes (ver docs/pesquisa/fr/oracoes-fr.md)."""
import json, pathlib
root = pathlib.Path(__file__).resolve().parents[2] / 'app/assets/conteudo/fr'

T = {}
T['alma_de_cristo'] = """Âme du Christ, sanctifie-moi.
Corps du Christ, sauve-moi.
Sang du Christ, enivre-moi.
Eau du côté du Christ, lave-moi.
Passion du Christ, fortifie-moi.
Ô bon Jésus, exauce-moi.
Dans tes blessures, cache-moi.
Ne permets pas que je sois séparé de toi.
De l’ennemi défends-moi.
À ma mort appelle-moi.
Ordonne-moi de venir à toi,
pour qu’avec tes saints je te loue,
dans les siècles des siècles. Amen."""
T['oracao_do_anjo_de_fatima'] = "Mon Dieu, je crois, j’adore, j’espère et je vous aime. Je vous demande pardon pour ceux qui ne croient pas, qui n’adorent pas, qui n’espèrent pas et ne vous aiment pas."
T['o_meu_jesus'] = "Ô mon Jésus, pardonnez-nous, préservez-nous du feu de l’enfer ; emmenez au Paradis toutes les âmes, surtout celles qui ont le plus besoin."
T['deus_santo'] = "Dieu saint, Dieu fort, Dieu éternel, prends pitié de nous et du monde entier."
T['ladainha_nossa_senhora'] = """Seigneur, prends pitié.
Ô Christ, prends pitié.
Seigneur, prends pitié.
Christ, écoute-nous.
Christ, exauce-nous.
Père du Ciel, toi qui es Dieu, aie pitié de nous.
Fils, Rédempteur du monde, toi qui es Dieu, aie pitié de nous.
Esprit Saint, toi qui es Dieu, aie pitié de nous.
Trinité sainte, toi qui es un seul Dieu, aie pitié de nous.
Sainte Marie, prie pour nous.
Sainte Mère de Dieu,
Sainte Vierge des vierges,
Mère du Christ,
Mère de l’Église,
Mère de Miséricorde,
Mère de la grâce divine,
Mère de l’Espérance,
Mère très pure,
Mère très chaste,
Mère toujours vierge,
Mère sans taches,
Mère très aimable,
Mère admirable,
Mère du bon conseil,
Mère du Créateur,
Mère du Sauveur,
Mère très prudente,
Mère digne d’honneur,
Mère digne de louange,
Vierge puissante,
Vierge clémente,
Vierge fidèle,
Miroir de la sainteté divine,
Siège de la Sagesse,
Cause de notre joie,
Temple de l’Esprit Saint,
Tabernacle de la gloire éternelle,
Demeure toute consacrée à Dieu,
Rose mystique,
Tour de David,
Tour d’ivoire,
Maison d’or,
Arche d’alliance,
Porte du ciel,
Étoile du matin,
Salut des malades,
Refuge des pécheurs,
Réconfort des migrants,
Consolatrice des affligés,
Secours des chrétiens,
Reine des anges,
Reine des patriarches,
Reine des prophètes,
Reine des apôtres,
Reine des martyrs,
Reine des confesseurs,
Reine des vierges,
Reine de tous les saints,
Reine conçue sans le péché originel,
Reine élevée au ciel,
Reine du Saint Rosaire,
Reine de la famille,
Reine de la paix.
Agneau de Dieu, qui enlèves le péché du monde, pardonne-nous, Seigneur.
Agneau de Dieu, qui enlèves le péché du monde, écoute-nous, Seigneur.
Agneau de Dieu, qui enlèves le péché du monde, aie pitié de nous, Seigneur.
V. Prie pour nous, sainte Mère de Dieu.
R. Afin que nous devenions dignes des promesses du Christ.
Prions. Accorde à tes fidèles, Seigneur notre Dieu, de bénéficier de la santé de l’âme et du corps ; par la glorieuse intercession de la bienheureuse Marie toujours vierge, délivre-nous des tristesses du temps présent et conduis-nous au bonheur éternel. Par Jésus, le Christ, notre Seigneur. Amen."""
T['te_deum'] = """À toi Dieu, notre louange !
Nous t’acclamons, tu es Seigneur !
À toi Père éternel,
l’hymne de l’univers.
Devant toi se prosternent les archanges,
les anges et les esprits des cieux ;
ils te rendent grâce ;
ils adorent et ils chantent :
Saint, Saint, Saint, le Seigneur,
Dieu de l’univers ;
le ciel et la terre sont remplis de ta gloire.
C’est toi que les Apôtres glorifient,
toi que proclament les prophètes,
toi dont témoignent les martyrs ;
c’est toi que par le monde entier
l’Église annonce et reconnaît.
Dieu, nous t’adorons :
Père infiniment saint,
Fils éternel et bien-aimé,
Esprit de puissance et de paix.
Christ, le Fils du Dieu vivant,
le Seigneur de la gloire,
tu n’as pas craint de prendre chair
dans le corps d’une vierge
pour libérer l’humanité captive.
Par ta victoire sur la mort,
tu as ouvert à tout croyant
les portes du Royaume ;
tu règnes à la droite du Père ;
tu viendras pour le jugement.
Montre-toi le défenseur et l’ami
des hommes sauvés par ton sang :
prends-les avec tous les saints
dans ta joie et dans ta lumière."""
T['antes_da_refeicao'] = "Bénissez-nous, Seigneur, ainsi que ces présents que nous sommes sur le point de recevoir de ta bonté. Par Jésus-Christ notre Seigneur. Amen."
T['depois_da_refeicao'] = "Nous te remercions, Dieu tout-puissant, pour tous tes bienfaits, toi qui vis et règnes pour les siècles des siècles. Amen."
T['comunhao_espiritual'] = "Mon Jésus, je crois à votre présence dans le Très Saint Sacrement. Je vous aime plus que toute chose et je désire que vous veniez dans mon âme. Je ne puis maintenant vous recevoir sacramentellement dans mon cœur : venez-y au moins spirituellement. Je vous embrasse comme si vous étiez déjà venu, et je m’unis à vous tout entier. Ne permettez pas que j’aie jamais le malheur de me séparer de vous. Amen."
T['sao_jose'] = """Nous recourons à vous dans notre tribulation, ô bienheureux Joseph, et après avoir imploré le secours de votre sainte Épouse, nous sollicitons aussi avec confiance votre patronage. Par l’affection qui vous a uni à la Vierge immaculée, Mère de Dieu, par l’amour paternel dont vous avez entouré l’Enfant Jésus, nous vous supplions de regarder avec bonté l’héritage que Jésus-Christ a conquis au prix de son sang, et de nous assister dans nos besoins.
Protégez, ô très sage gardien de la divine Famille, la race élue de Jésus-Christ. Préservez-nous, ô Père très aimant, de toute souillure d’erreur et de corruption, soyez-nous favorable, ô notre très puissant libérateur. Du haut du ciel, protégez-nous dans le combat que nous livrons à la puissance des ténèbres. Et de même que vous avez arraché autrefois l’Enfant Jésus au péril de la mort, défendez aujourd’hui la sainte Église de Dieu, des embûches de l’ennemi et de toute adversité.
Couvrez chacun de nous de votre perpétuelle protection, afin que, à votre exemple, et soutenus par votre secours, nous puissions vivre saintement, pieusement mourir, et parvenir à la béatitude éternelle. Amen."""
T['louvores_divinos'] = """Dieu soit béni.
Béni soit son saint nom.
Béni soit Jésus Christ, vrai Dieu et vrai homme.
Béni soit le nom de Jésus.
Béni soit son Sacré-Cœur.
Béni soit son très précieux Sang.
Béni soit Jésus-Christ dans le très saint Sacrement de l’autel.
Béni soit le Saint-Esprit Consolateur.
Bénie soit l’auguste Mère de Dieu, la très sainte Vierge Marie.
Bénie soit sa sainte et immaculée Conception.
Bénie soit sa glorieuse Assomption.
Béni soit le nom de Marie, Vierge et Mère.
Béni soit saint Joseph, son très chaste époux.
Béni soit Dieu dans ses anges et dans ses saints."""

done = set()
for fn in ('oracoes.json', 'terco.json'):
    p = root / fn
    d = json.loads(p.read_text(encoding='utf8'))
    for x in d['oracoes']:
        if x['id'] in T:
            x['texto'] = T[x['id']]; done.add(x['id'])
    p.write_text(json.dumps(d, ensure_ascii=False, indent=1), encoding='utf8')
print('atualizadas:', sorted(done), 'faltam:', sorted(set(T) - done))
