"""Monta a imagem de destaque da Play (1024x500) e o ícone 512x512.

Uso: python docs/loja/montar_destaque.py [pt|es|en|pt_PT|fr|it|pl|de]
Com "es": textos em espanhol, saída em docs/loja/saida-es/.
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

RAIZ = Path(__file__).resolve().parents[2]
BRAND = RAIZ / "app/assets/brand"
FONTES = RAIZ / "app/assets/fonts"
SAIDA = RAIZ / "docs/loja/saida"

NOITE = (14, 27, 48)
MANTO = (31, 58, 95)
DOURADO = (212, 166, 74)
CREME = (251, 246, 238)


def fonte(nome, tam, peso=None):
    f = ImageFont.truetype(str(FONTES / nome), tam)
    if peso is not None:
        try:
            f.set_variation_by_axes([peso])
        except Exception:
            pass
    return f


def emblema(lado):
    """A rosa com as contas, recortada da camada da frente do ícone."""
    img = Image.open(BRAND / "icon_foreground.png").convert("RGBA")
    img = img.crop(img.getbbox())
    return img.resize((lado, lado), Image.LANCZOS)


def faixa(img, x, y, texto, f):
    """Selo dourado com o texto em azul-manto."""
    d = ImageDraw.Draw(img)
    pad_x, alt = 26, 58
    # Textos longos (ex.: italiano) diminuem a letra para caber até a margem.
    while d.textlength(texto, font=f) + 2 * pad_x > img.width - x - 24 and f.size > 18:
        f = f.font_variant(size=f.size - 1)
    larg = d.textlength(texto, font=f) + 2 * pad_x
    d.rounded_rectangle((x, y, x + larg, y + alt), alt // 2, fill=DOURADO)
    d.text((x + pad_x, y + alt / 2), texto, font=f, fill=NOITE, anchor="lm")


def destaque(textos=None, saida=None):
    nome, l1, l2, selo_txt = textos or ("Rosário Vivo", "Terço com voz, liturgia", "do dia e novenas", "Grátis · Sem anúncios · Sem cadastro")
    w, h = 1024, 500
    img = Image.new("RGB", (w, h), NOITE)
    d = ImageDraw.Draw(img)
    for x in range(w):
        t = x / (w - 1)
        d.line([(x, 0), (x, h)], fill=tuple(int(a + (b - a) * t) for a, b in zip(MANTO, NOITE)))
    brilho = Image.new("L", (w, h), 0)
    ImageDraw.Draw(brilho).ellipse((40, 40, 460, 460), fill=110)
    brilho = brilho.filter(ImageFilter.GaussianBlur(80))
    img.paste(Image.new("RGB", (w, h), (70, 100, 150)), (0, 0), brilho)

    e = emblema(360)
    img.paste(e, (46, 70), e)

    d = ImageDraw.Draw(img)
    titulo = fonte("BricolageGrotesque.ttf", 84, 800)
    sub = fonte("AtkinsonHyperlegible-Bold.ttf", 36)
    selo = fonte("AtkinsonHyperlegible-Bold.ttf", 25)
    d.text((452, 100), nome, font=titulo, fill=CREME)
    d.text((456, 222), l1, font=sub, fill=CREME)
    d.text((456, 268), l2, font=sub, fill=CREME)
    faixa(img, 456, 348, selo_txt, selo)
    img.save((saida or SAIDA) / "destaque-1024x500.png")


def icone():
    """Ícone da Play: 512x512, PNG de 32 bits (com canal alfa)."""
    img = Image.open(BRAND / "icon.png").convert("RGBA")
    img.resize((512, 512), Image.LANCZOS).save(SAIDA / "icone-512.png")


DESTAQUE_ES = ("Rosario Vivo", "Rosario con voz, liturgia", "del día y novenas", "Gratis · Sin anuncios · Sin registro")
DESTAQUE_EN = ("Rosario Vivo", "Holy Rosary with voice, daily", "liturgy and novenas", "Free · No ads · No sign-up")
DESTAQUE_PT_PT = ("Rosário Vivo", "Terço com voz, liturgia", "do dia e novenas", "Grátis · Sem anúncios · Sem registo")
DESTAQUE_FR = ("Rosario Vivo", "Chapelet avec voix, liturgie", "du jour et neuvaines", "Gratuit · Sans publicité · Sans inscription")
DESTAQUE_IT = ("Rosario Vivo", "Rosario con voce, liturgia", "del giorno e novene", "Gratis · Senza pubblicità · Senza registrazione")
DESTAQUE_PL = ("Rosario Vivo", "Różaniec z głosem, liturgia", "dnia i nowenny", "Za darmo · Bez reklam · Bez rejestracji")
DESTAQUE_DE = ("Rosario Vivo", "Rosenkranz mit Stimme, Liturgie", "des Tages und Novenen", "Kostenlos · Ohne Werbung · Ohne Konto")

if __name__ == "__main__":
    import sys

    if len(sys.argv) > 1 and sys.argv[1] == "es":
        pasta = RAIZ / "docs/loja/saida-es"
        pasta.mkdir(parents=True, exist_ok=True)
        destaque(DESTAQUE_ES, pasta)
    elif len(sys.argv) > 1 and sys.argv[1] == "en":
        pasta = RAIZ / "docs/loja/saida-en"
        pasta.mkdir(parents=True, exist_ok=True)
        destaque(DESTAQUE_EN, pasta)
    elif len(sys.argv) > 1 and sys.argv[1] == "pt_PT":
        pasta = RAIZ / "docs/loja/saida-pt_PT"
        pasta.mkdir(parents=True, exist_ok=True)
        destaque(DESTAQUE_PT_PT, pasta)
    elif len(sys.argv) > 1 and sys.argv[1] == "fr":
        pasta = RAIZ / "docs/loja/saida-fr"
        pasta.mkdir(parents=True, exist_ok=True)
        destaque(DESTAQUE_FR, pasta)
    elif len(sys.argv) > 1 and sys.argv[1] == "it":
        pasta = RAIZ / "docs/loja/saida-it"
        pasta.mkdir(parents=True, exist_ok=True)
        destaque(DESTAQUE_IT, pasta)
    elif len(sys.argv) > 1 and sys.argv[1] == "pl":
        pasta = RAIZ / "docs/loja/saida-pl"
        pasta.mkdir(parents=True, exist_ok=True)
        destaque(DESTAQUE_PL, pasta)
    elif len(sys.argv) > 1 and sys.argv[1] == "de":
        pasta = RAIZ / "docs/loja/saida-de"
        pasta.mkdir(parents=True, exist_ok=True)
        destaque(DESTAQUE_DE, pasta)
    elif len(sys.argv) > 1 and (RAIZ / "docs/loja/textos" / f"{sys.argv[1]}.json").exists():
        # Plano 13: os idiomas novos têm os textos em docs/loja/textos/<idioma>.json.
        import json

        j = json.loads((RAIZ / "docs/loja/textos" / f"{sys.argv[1]}.json").read_text(encoding="utf-8"))
        pasta = RAIZ / f"docs/loja/saida-{sys.argv[1]}"
        pasta.mkdir(parents=True, exist_ok=True)
        destaque(tuple(j["destaque"]), pasta)
    else:
        SAIDA.mkdir(parents=True, exist_ok=True)
        destaque()
        icone()
    print("ok")
