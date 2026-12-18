"""Monta as imagens da vitrine da Play (1080x1920) a partir das fotos das telas.

Uso: python docs/loja/montar_imagens.py PASTA_DAS_FOTOS [pt|es|en|pt_PT|fr|it|pl|de]
O idioma "es" usa os textos em espanhol e grava em docs/loja/saida-es/.
As fotos vêm do workflow "Telas da loja" (artefato telas-loja: 01-hoje.png...).
Estilo do Sarça com as cores do Rosário: fundo em degradê azul-manto com
colinas suaves, a rosa do ícone no alto, título em duas linhas com a
palavra-chave em dourado, subtítulo, etiquetas e o celular com a tela real.
"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

RAIZ = Path(__file__).resolve().parents[2]
FONTES = RAIZ / "app/assets/fonts"
BRAND = RAIZ / "app/assets/brand"
SAIDA = RAIZ / "docs/loja/saida"

W, H = 1080, 1920
CREME = (251, 246, 238)
DOURADO = (232, 192, 106)
DOURADO_ESCURO = (212, 166, 74)
NOITE = (14, 27, 48)
SELO = "Grátis · Sem anúncios · Sem cadastro"

# (foto, linha 1, linha 2 em destaque, subtítulo, etiquetas ou None = selo,
#  céu de cima, céu de baixo)
IMAGENS = [
    ("01-hoje", "Reze em paz", "todo dia", "Terço, liturgia do dia e novenas.",
     None, (14, 27, 48), (31, 58, 95)),
    ("03-pintura", "O terço com", "arte sacra", "Pinturas clássicas em cada mistério.",
     ["Toque para avançar", "Guarda o lugar"], (18, 30, 54), (40, 66, 108)),
    ("02-terco", "Todos os terços", "num toque", "O do dia, o Rosário completo e a Misericórdia.",
     ["Com voz", "Guarda o lugar"], (12, 24, 44), (34, 56, 96)),
    ("04-novenas", "15 novenas", "com lembrete", "O app guarda em que dia você está.",
     ["Aparecida", "Santo Antônio", "Natal"], (16, 28, 50), (44, 62, 104)),
    ("06-oracoes", "Mais de 60", "orações", "Como se reza no Brasil, com busca.",
     ["Favoritas", "Letra grande"], (14, 26, 46), (36, 60, 100)),
    ("09-mes", "A liturgia", "do mês inteiro", "A celebração e a cor de cada dia.",
     ["Sem internet", "Calendário do Brasil"], (18, 30, 52), (42, 64, 106)),
    ("08-plano-de-vida", "Seus dias", "de oração", "Um calendário discreto, sem cobrança.",
     ["Terço", "Novena"], (12, 25, 45), (32, 58, 98)),
    ("07-ofertar", "Grátis", "para todos", "Oferta só se quiser. Não libera nada.",
     ["Sem anúncios", "Sem assinatura"], (16, 27, 48), (40, 62, 102)),
]


# Versão em espanhol (mesmas fotos, mesma ordem e cores).
SELO_ES = "Gratis · Sin anuncios · Sin registro"
IMAGENS_ES = [
    ("01-hoje", "Reza en paz", "cada día", "Rosario, liturgia del día y novenas.",
     None, (14, 27, 48), (31, 58, 95)),
    ("03-pintura", "El rosario con", "arte sacro", "Pinturas clásicas en cada misterio.",
     ["Toca para avanzar", "Guarda tu lugar"], (18, 30, 54), (40, 66, 108)),
    ("02-terco", "Todos los rosarios", "en un toque", "El del día, el completo y el de la Misericordia.",
     ["Con voz", "Guarda tu lugar"], (12, 24, 44), (34, 56, 96)),
    ("04-novenas", "15 novenas", "con recordatorio", "La app guarda en qué día vas.",
     ["Guadalupe", "San Judas", "Navidad"], (16, 28, 50), (44, 62, 104)),
    ("06-oracoes", "Más de 60", "oraciones", "Las de siempre, con búsqueda.",
     ["Favoritas", "Letra grande"], (14, 26, 46), (36, 60, 100)),
    ("09-mes", "La liturgia", "del mes entero", "La celebración y el color de cada día.",
     ["Sin internet", "Calendario de tu país"], (18, 30, 52), (42, 64, 106)),
    ("08-plano-de-vida", "Tus días", "de oración", "Un calendario discreto, sin presiones.",
     ["Rosario", "Novena"], (12, 25, 45), (32, 58, 98)),
    ("07-ofertar", "Gratis", "para todos", "Ofrenda solo si quieres. No desbloquea nada.",
     ["Sin anuncios", "Sin suscripción"], (16, 27, 48), (40, 62, 102)),
]

# Versão em inglês (mesmas fotos, mesma ordem e cores).
SELO_EN = "Free · No ads · No sign-up"
IMAGENS_EN = [
    ("01-hoje", "Pray in peace", "every day", "Rosary, daily liturgy and novenas.",
     None, (14, 27, 48), (31, 58, 95)),
    ("03-pintura", "The rosary with", "sacred art", "Classic paintings for every mystery.",
     ["Tap to continue", "Saves your place"], (18, 30, 54), (40, 66, 108)),
    ("02-terco", "Every rosary", "in one tap", "Today's, the full Rosary and Divine Mercy.",
     ["With voice", "Saves your place"], (12, 24, 44), (34, 56, 96)),
    ("04-novenas", "15 novenas", "with reminders", "The app remembers which day you are on.",
     ["St. Anthony", "St. Jude", "Christmas"], (16, 28, 50), (44, 62, 104)),
    ("06-oracoes", "Over 60", "prayers", "The traditional ones, with search.",
     ["Favorites", "Large text"], (14, 26, 46), (36, 60, 100)),
    ("09-mes", "The liturgy", "for the whole month", "The feast and color of every day.",
     ["Works offline", "Your country's calendar"], (18, 30, 52), (42, 64, 106)),
    ("08-plano-de-vida", "Your days", "of prayer", "A quiet calendar, no pressure.",
     ["Rosary", "Novena"], (12, 25, 45), (32, 58, 98)),
    ("07-ofertar", "Free", "for everyone", "Give only if you wish. It unlocks nothing.",
     ["No ads", "No subscription"], (16, 27, 48), (40, 62, 102)),
]

# Versão em português de Portugal (mesmas fotos, mesma ordem e cores).
SELO_PT_PT = "Grátis · Sem anúncios · Sem registo"
IMAGENS_PT_PT = [
    ("01-hoje", "Reza em paz", "todos os dias", "Terço, liturgia do dia e novenas.",
     None, (14, 27, 48), (31, 58, 95)),
    ("03-pintura", "O terço com", "arte sacra", "Pinturas clássicas em cada mistério.",
     ["Toca para avançar", "Guarda o sítio"], (18, 30, 54), (40, 66, 108)),
    ("02-terco", "Todos os terços", "num toque", "O do dia, o terço completo e a Misericórdia.",
     ["Com voz", "Guarda o sítio"], (12, 24, 44), (34, 56, 96)),
    ("04-novenas", "15 novenas", "com lembretes", "A app guarda em que dia estás.",
     ["Fátima", "Santo António", "Natal"], (16, 28, 50), (44, 62, 104)),
    ("06-oracoes", "Mais de 60", "orações", "As de sempre, com pesquisa.",
     ["Favoritas", "Letra grande"], (14, 26, 46), (36, 60, 100)),
    ("09-mes", "A liturgia", "do mês inteiro", "A celebração e a cor de cada dia.",
     ["Sem internet", "Calendário do teu país"], (18, 30, 52), (42, 64, 106)),
    ("08-plano-de-vida", "Os teus dias", "de oração", "Um calendário discreto, sem pressão.",
     ["Terço", "Novena"], (12, 25, 45), (32, 58, 98)),
    ("07-ofertar", "Grátis", "para todos", "Oferta só se quiseres. Não desbloqueia nada.",
     ["Sem anúncios", "Sem subscrição"], (16, 27, 48), (40, 62, 102)),
]

# Versão em francês (mesmas fotos, mesma ordem e cores).
SELO_FR = "Gratuit · Sans publicité · Sans inscription"
IMAGENS_FR = [
    ("01-hoje", "Priez en paix", "chaque jour", "Chapelet, liturgie du jour et neuvaines.",
     None, (14, 27, 48), (31, 58, 95)),
    ("03-pintura", "Le chapelet avec", "l'art sacré", "Des peintures classiques à chaque mystère.",
     ["Touchez pour avancer", "Garde votre place"], (18, 30, 54), (40, 66, 108)),
    ("02-terco", "Tous les chapelets", "en un geste", "Celui du jour, le complet et la Miséricorde.",
     ["Avec voix", "Garde votre place"], (12, 24, 44), (34, 56, 96)),
    ("04-novenas", "14 neuvaines", "avec rappels", "L'appli retient le jour où vous en êtes.",
     ["Notre-Dame de Fatima", "Saint Antoine", "Noël"], (16, 28, 50), (44, 62, 104)),
    ("06-oracoes", "Près de 60", "prières", "Les prières de toujours, avec recherche.",
     ["Favorites", "Grandes lettres"], (14, 26, 46), (36, 60, 100)),
    ("09-mes", "La liturgie", "du mois entier", "La célébration et la couleur de chaque jour.",
     ["Sans internet", "Calendrier de votre pays"], (18, 30, 52), (42, 64, 106)),
    ("08-plano-de-vida", "Vos jours", "de prière", "Un calendrier discret, sans pression.",
     ["Chapelet", "Neuvaine"], (12, 25, 45), (32, 58, 98)),
    ("07-ofertar", "Gratuit", "pour tous", "Offrande seulement si vous le voulez. Ne débloque rien.",
     ["Sans publicité", "Sans abonnement"], (16, 27, 48), (40, 62, 102)),
]

# Versão em italiano (mesmas fotos, mesma ordem e cores).
SELO_IT = "Gratis · Senza pubblicità · Senza registrazione"
IMAGENS_IT = [
    ("01-hoje", "Prega in pace", "ogni giorno", "Rosario, liturgia del giorno e novene.",
     None, (14, 27, 48), (31, 58, 95)),
    ("03-pintura", "Il rosario con", "l'arte sacra", "Dipinti classici a ogni mistero.",
     ["Tocca per avanzare", "Tiene il segno"], (18, 30, 54), (40, 66, 108)),
    ("02-terco", "Tutti i rosari", "in un tocco", "Quello del giorno, il completo e la Misericordia.",
     ["Con voce", "Tiene il segno"], (12, 24, 44), (34, 56, 96)),
    ("04-novenas", "15 novene", "con promemoria", "L'app ricorda a che giorno sei arrivato.",
     ["Madonna di Fatima", "Sant'Antonio", "Natale"], (16, 28, 50), (44, 62, 104)),
    ("06-oracoes", "Quasi 60", "preghiere", "Le preghiere di sempre, con ricerca.",
     ["Preferite", "Lettere grandi"], (14, 26, 46), (36, 60, 100)),
    ("09-mes", "La liturgia", "di tutto il mese", "La celebrazione e il colore di ogni giorno.",
     ["Senza internet", "Calendario del tuo paese"], (18, 30, 52), (42, 64, 106)),
    ("08-plano-de-vida", "I tuoi giorni", "di preghiera", "Un calendario discreto, senza pressioni.",
     ["Rosario", "Novena"], (12, 25, 45), (32, 58, 98)),
    ("07-ofertar", "Gratis", "per tutti", "Offerta solo se vuoi. Non sblocca nulla.",
     ["Senza pubblicità", "Senza abbonamento"], (16, 27, 48), (40, 62, 102)),
]

# Versão em polonês (mesmas fotos, mesma ordem e cores).
SELO_PL = "Za darmo · Bez reklam · Bez rejestracji"
IMAGENS_PL = [
    ("01-hoje", "Módl się w pokoju", "każdego dnia", "Różaniec, liturgia dnia i nowenny.",
     None, (14, 27, 48), (31, 58, 95)),
    ("03-pintura", "Różaniec ze", "sztuką sakralną", "Klasyczne obrazy przy każdej tajemnicy.",
     ["Dotknij, by przejść dalej", "Zapamiętuje miejsce"], (18, 30, 54), (40, 66, 108)),
    ("02-terco", "Wszystkie różańce", "jednym dotknięciem", "Dzisiejszy, pełny i Koronka do Miłosierdzia.",
     ["Z głosem", "Zapamiętuje miejsce"], (12, 24, 44), (34, 56, 96)),
    ("04-novenas", "15 nowenn", "z przypomnieniami", "Aplikacja pamięta, który to dzień.",
     ["Matka Boża Częstochowska", "Św. Antoni", "Boże Narodzenie"], (16, 28, 50), (44, 62, 104)),
    ("06-oracoes", "Prawie 60", "modlitw", "Modlitwy na co dzień, z wyszukiwarką.",
     ["Ulubione", "Duże litery"], (14, 26, 46), (36, 60, 100)),
    ("09-mes", "Liturgia", "całego miesiąca", "Obchód i kolor każdego dnia.",
     ["Bez internetu", "Kalendarz Twojego kraju"], (18, 30, 52), (42, 64, 106)),
    ("08-plano-de-vida", "Twoje dni", "modlitwy", "Dyskretny kalendarz, bez presji.",
     ["Różaniec", "Nowenna"], (12, 25, 45), (32, 58, 98)),
    ("07-ofertar", "Za darmo", "dla wszystkich", "Ofiara tylko, jeśli chcesz. Niczego nie odblokowuje.",
     ["Bez reklam", "Bez subskrypcji"], (16, 27, 48), (40, 62, 102)),
]

# Versão em alemão (mesmas fotos, mesma ordem e cores).
SELO_DE = "Kostenlos · Ohne Werbung · Ohne Konto"
IMAGENS_DE = [
    ("01-hoje", "Bete in Ruhe,", "jeden Tag", "Rosenkranz, Tagesliturgie und Novenen.",
     None, (14, 27, 48), (31, 58, 95)),
    ("03-pintura", "Rosenkranz mit", "sakraler Kunst", "Klassische Gemälde zu jedem Geheimnis.",
     ["Tippen zum Weiterbeten", "Merkt sich die Stelle"], (18, 30, 54), (40, 66, 108)),
    ("02-terco", "Alle Rosenkränze", "mit einem Tipp", "Heutiger, ganzer und Barmherzigkeitsrosenkranz.",
     ["Mit Stimme", "Merkt sich die Stelle"], (12, 24, 44), (34, 56, 96)),
    ("04-novenas", "15 Novenen", "mit Erinnerung", "Die App weiß, an welchem Tag du bist.",
     ["Muttergottes von Altötting", "Hl. Antonius", "Weihnachten"], (16, 28, 50), (44, 62, 104)),
    ("06-oracoes", "Über 50", "Gebete", "Alltägliche Gebete, mit Suche.",
     ["Favoriten", "Große Schrift"], (14, 26, 46), (36, 60, 100)),
    ("09-mes", "Die Liturgie", "des ganzen Monats", "Feier und Farbe jedes Tages.",
     ["Ohne Internet", "Kalender deines Landes"], (18, 30, 52), (42, 64, 106)),
    ("08-plano-de-vida", "Deine Tage", "des Gebets", "Ein dezenter Kalender, ohne Druck.",
     ["Rosenkranz", "Novene"], (12, 25, 45), (32, 58, 98)),
    ("07-ofertar", "Kostenlos", "für alle", "Spende nur, wenn du magst. Schaltet nichts frei.",
     ["Ohne Werbung", "Ohne Abo"], (16, 27, 48), (40, 62, 102)),
]


def usar_idioma(idioma):
    """Troca textos e pasta de saída; "pt" não muda nada. Devolve o sufixo da pasta."""
    global IMAGENS, SELO, SAIDA
    if idioma == "es":
        IMAGENS, SELO = IMAGENS_ES, SELO_ES
        SAIDA = RAIZ / "docs/loja/saida-es"
        return "-es"
    if idioma == "en":
        IMAGENS, SELO = IMAGENS_EN, SELO_EN
        SAIDA = RAIZ / "docs/loja/saida-en"
        return "-en"
    if idioma == "pt_PT":
        IMAGENS, SELO = IMAGENS_PT_PT, SELO_PT_PT
        SAIDA = RAIZ / "docs/loja/saida-pt_PT"
        return "-pt_PT"
    if idioma == "fr":
        IMAGENS, SELO = IMAGENS_FR, SELO_FR
        SAIDA = RAIZ / "docs/loja/saida-fr"
        return "-fr"
    if idioma == "it":
        IMAGENS, SELO = IMAGENS_IT, SELO_IT
        SAIDA = RAIZ / "docs/loja/saida-it"
        return "-it"
    if idioma == "pl":
        IMAGENS, SELO = IMAGENS_PL, SELO_PL
        SAIDA = RAIZ / "docs/loja/saida-pl"
        return "-pl"
    if idioma == "de":
        IMAGENS, SELO = IMAGENS_DE, SELO_DE
        SAIDA = RAIZ / "docs/loja/saida-de"
        return "-de"
    # Plano 13: os idiomas novos têm os textos em docs/loja/textos/<idioma>.json
    # (um arquivo por idioma; "imagens" na mesma forma de IMAGENS_EN).
    textos = RAIZ / "docs/loja/textos" / f"{idioma}.json"
    if textos.exists():
        import json

        j = json.loads(textos.read_text(encoding="utf-8"))
        IMAGENS = [
            (foto, l1, l2, sub, tags, tuple(c1), tuple(c2))
            for foto, l1, l2, sub, tags, c1, c2 in j["imagens"]
        ]
        SELO = j["selo"]
        SAIDA = RAIZ / f"docs/loja/saida-{idioma}"
        return f"-{idioma}"
    if idioma != "pt":
        raise SystemExit("idioma deve ser pt, es, en, pt_PT, fr, it, pl, de "
                         "ou um de docs/loja/textos/")
    return ""


def fonte(nome, tam, peso=None):
    f = ImageFont.truetype(str(FONTES / nome), tam)
    if peso is not None:
        try:
            f.set_variation_by_axes([peso])
        except Exception:
            pass
    return f


def degrade(c1, c2):
    img = Image.new("RGB", (W, H), c1)
    d = ImageDraw.Draw(img)
    for y in range(H):
        t = y / (H - 1)
        d.line([(0, y), (W, y)], fill=tuple(int(a + (b - a) * t) for a, b in zip(c1, c2)))
    return img


def cenario(img, c1):
    # brilho suave atrás do celular
    brilho = Image.new("L", (W, H), 0)
    ImageDraw.Draw(brilho).ellipse((90, 700, 990, 1600), fill=120)
    brilho = brilho.filter(ImageFilter.GaussianBlur(140))
    img.paste(Image.new("RGB", (W, H), (120, 150, 200)), (0, 0), brilho)
    # colinas em duas camadas
    d = ImageDraw.Draw(img, "RGBA")
    escuro = tuple(int(v * 0.6) for v in c1)
    d.ellipse((-500, 1500, 900, 2500), fill=escuro + (210,))
    d.ellipse((300, 1560, 1700, 2600), fill=escuro + (235,))
    return img


def emblema(lado):
    img = Image.open(BRAND / "icon_foreground.png").convert("RGBA")
    img = img.crop(img.getbbox())
    return img.resize((lado, lado), Image.LANCZOS)


def celular(tela, largura=640):
    tela = tela.convert("RGB")
    alt = int(tela.height * largura / tela.width)
    tela = tela.resize((largura, alt), Image.LANCZOS)
    borda, raio = 18, 64
    cw, ch = largura + 2 * borda, alt + 2 * borda
    corpo = Image.new("RGBA", (cw, ch), (0, 0, 0, 0))
    ImageDraw.Draw(corpo).rounded_rectangle((0, 0, cw - 1, ch - 1), raio, fill=(10, 14, 22, 255))
    mascara = Image.new("L", tela.size, 0)
    ImageDraw.Draw(mascara).rounded_rectangle((0, 0, largura - 1, alt - 1), raio - borda, fill=255)
    corpo.paste(tela, (borda, borda), mascara)
    sombra = Image.new("RGBA", (cw + 120, ch + 120), (0, 0, 0, 0))
    ImageDraw.Draw(sombra).rounded_rectangle((60, 80, cw + 60, ch + 80), raio, fill=(0, 0, 0, 150))
    sombra = sombra.filter(ImageFilter.GaussianBlur(30))
    sombra.alpha_composite(corpo, (60, 60))
    return sombra


def centro(d, y, texto, f, cor):
    w = d.textlength(texto, font=f)
    d.text(((W - w) / 2, y), texto, font=f, fill=cor)


def etiquetas(img, y, itens, f):
    camada = Image.new("RGBA", img.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(camada)
    pad, gap = 30, 24
    larg = [d.textlength(t, font=f) + 2 * pad for t in itens]
    x = (W - sum(larg) - gap * (len(itens) - 1)) / 2
    for t, lw in zip(itens, larg):
        d.rounded_rectangle((x, y, x + lw, y + 64), 32, fill=(255, 255, 255, 34),
                            outline=DOURADO + (150,), width=2)
        d.text((x + pad, y + 14), t, font=f, fill=CREME)
        x += lw + gap
    img.alpha_composite(camada)


def selo(img, y, f):
    """Faixa dourada: grátis, sem anúncios e sem cadastro."""
    d = ImageDraw.Draw(img)
    pad, alt = 36, 70
    lw = d.textlength(SELO, font=f) + 2 * pad
    x = (W - lw) / 2
    d.rounded_rectangle((x, y, x + lw, y + alt), alt // 2, fill=DOURADO_ESCURO)
    d.text((W / 2, y + alt / 2), SELO, font=f, fill=NOITE, anchor="mm")


def montar(pasta_fotos: Path):
    SAIDA.mkdir(parents=True, exist_ok=True)
    titulo = fonte("BricolageGrotesque.ttf", 92, 800)
    sub = fonte("AtkinsonHyperlegible-Regular.ttf", 40)
    chip = fonte("AtkinsonHyperlegible-Bold.ttf", 30)
    selo_f = fonte("AtkinsonHyperlegible-Bold.ttf", 34)
    rosa = emblema(140)
    for n, (foto, l1, l2, subt, chips, c1, c2) in enumerate(IMAGENS, start=1):
        arq = pasta_fotos / f"{foto}.png"
        if not arq.exists():
            print("falta", arq.name)
            continue
        img = cenario(degrade(c1, c2), c1).convert("RGBA")
        img.alpha_composite(rosa, ((W - rosa.width) // 2, 40))
        d = ImageDraw.Draw(img, "RGBA")
        centro(d, 190, l1, titulo, CREME)
        centro(d, 295, l2, titulo, DOURADO)
        centro(d, 425, subt, sub, CREME)
        if chips is None:
            selo(img, 497, selo_f)
        else:
            etiquetas(img, 500, chips, chip)
        tel = celular(Image.open(arq))
        img.alpha_composite(tel, ((W - tel.width) // 2, 580))
        nome = foto.split("-", 1)[1]
        img.convert("RGB").save(SAIDA / f"{n:02d}-{nome}.png")
        print("ok", n, foto)


if __name__ == "__main__":
    usar_idioma(sys.argv[2] if len(sys.argv) > 2 else "pt")
    montar(Path(sys.argv[1]))
