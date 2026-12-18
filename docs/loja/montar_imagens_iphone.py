"""Imagens da App Store (iPhone 6,7": 1290x2796), mesmo estilo das da Play.

Uso: python docs/loja/montar_imagens_iphone.py PASTA_DAS_FOTOS [pt|es|en|pt_PT|fr|it|pl|de]
Com "es": textos em espanhol, saída em docs/loja/saida-iphone-es/.
As fotos vêm do workflow "Telas da loja" (01-hoje.png...). Saída em
docs/loja/saida-iphone/. Reaproveita textos e cores de montar_imagens.py;
o desenho é feito numa base de 1080 de largura e multiplicado por K.
"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

import montar_imagens as base

W, H = 1290, 2796
K = W / 1080
SAIDA = base.RAIZ / "docs/loja/saida-iphone"


def k(v):
    return int(round(v * K))


def degrade(c1, c2):
    img = Image.new("RGB", (W, H), c1)
    d = ImageDraw.Draw(img)
    for y in range(H):
        t = y / (H - 1)
        d.line([(0, y), (W, y)], fill=tuple(int(a + (b - a) * t) for a, b in zip(c1, c2)))
    return img


def cenario(img, c1):
    brilho = Image.new("L", (W, H), 0)
    ImageDraw.Draw(brilho).ellipse((k(60), k(800), W - k(60), k(1900)), fill=120)
    brilho = brilho.filter(ImageFilter.GaussianBlur(k(150)))
    img.paste(Image.new("RGB", (W, H), (120, 150, 200)), (0, 0), brilho)
    d = ImageDraw.Draw(img, "RGBA")
    escuro = tuple(int(v * 0.6) for v in c1)
    d.ellipse((k(-500), H - k(560), k(900), H + k(500)), fill=escuro + (210,))
    d.ellipse((k(300), H - k(500), k(1700), H + k(560)), fill=escuro + (235,))
    return img


def celular(tela, largura):
    """Moldura de iPhone: cantos bem arredondados e a ilha no topo."""
    tela = tela.convert("RGB")
    alt = int(tela.height * largura / tela.width)
    tela = tela.resize((largura, alt), Image.LANCZOS)
    borda, raio = k(20), k(96)
    cw, ch = largura + 2 * borda, alt + 2 * borda
    corpo = Image.new("RGBA", (cw, ch), (0, 0, 0, 0))
    dc = ImageDraw.Draw(corpo)
    dc.rounded_rectangle((0, 0, cw - 1, ch - 1), raio, fill=(10, 14, 22, 255))
    mascara = Image.new("L", tela.size, 0)
    ImageDraw.Draw(mascara).rounded_rectangle((0, 0, largura - 1, alt - 1), raio - borda, fill=255)
    corpo.paste(tela, (borda, borda), mascara)
    # ilha dinâmica
    iw, ih = k(190), k(54)
    x0 = (cw - iw) // 2
    dc.rounded_rectangle((x0, borda + k(22), x0 + iw, borda + k(22) + ih), ih // 2, fill=(0, 0, 0, 255))
    # leve brilho na borda
    dc.rounded_rectangle((1, 1, cw - 2, ch - 2), raio, outline=(60, 80, 110, 255), width=max(2, k(3)))
    sombra = Image.new("RGBA", (cw + k(140), ch + k(140)), (0, 0, 0, 0))
    ImageDraw.Draw(sombra).rounded_rectangle((k(70), k(95), cw + k(70), ch + k(95)), raio, fill=(0, 0, 0, 150))
    sombra = sombra.filter(ImageFilter.GaussianBlur(k(34)))
    sombra.alpha_composite(corpo, (k(70), k(70)))
    return sombra


def centro(d, y, texto, f, cor):
    w = d.textlength(texto, font=f)
    d.text(((W - w) / 2, y), texto, font=f, fill=cor)


def etiquetas(img, y, itens, f):
    camada = Image.new("RGBA", img.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(camada)
    pad, gap, alt = k(30), k(24), k(66)
    larg = [d.textlength(t, font=f) + 2 * pad for t in itens]
    x = (W - sum(larg) - gap * (len(itens) - 1)) / 2
    for t, lw in zip(itens, larg):
        d.rounded_rectangle((x, y, x + lw, y + alt), alt // 2, fill=(255, 255, 255, 38),
                            outline=base.DOURADO + (150,), width=2)
        d.text((x + pad, y + k(15)), t, font=f, fill=base.CREME)
        x += lw + gap
    img.alpha_composite(camada)


def selo(img, y, f):
    d = ImageDraw.Draw(img)
    pad, alt = k(36), k(72)
    lw = d.textlength(base.SELO, font=f) + 2 * pad
    x = (W - lw) / 2
    d.rounded_rectangle((x, y, x + lw, y + alt), alt // 2, fill=base.DOURADO_ESCURO)
    d.text((W / 2, y + alt / 2), base.SELO, font=f, fill=base.NOITE, anchor="mm")


def montar(pasta_fotos: Path, sufixo=""):
    SAIDA = base.RAIZ / f"docs/loja/saida-iphone{sufixo}"
    SAIDA.mkdir(parents=True, exist_ok=True)
    titulo = base.fonte("BricolageGrotesque.ttf", k(96), 800)
    sub = base.fonte("AtkinsonHyperlegible-Regular.ttf", k(42))
    chip = base.fonte("AtkinsonHyperlegible-Bold.ttf", k(31))
    selo_f = base.fonte("AtkinsonHyperlegible-Bold.ttf", k(34))
    tam = k(140)
    rosa = base.emblema(tam)
    for n, (foto, l1, l2, subt, chips, c1, c2) in enumerate(base.IMAGENS, start=1):
        arq = pasta_fotos / f"{foto}.png"
        if not arq.exists():
            print("falta", arq.name)
            continue
        img = cenario(degrade(c1, c2), c1).convert("RGBA")
        img.alpha_composite(rosa, ((W - tam) // 2, k(70)))
        d = ImageDraw.Draw(img, "RGBA")
        centro(d, k(230), l1, titulo, base.CREME)
        centro(d, k(340), l2, titulo, base.DOURADO)
        centro(d, k(475), subt, sub, base.CREME)
        if chips is None:
            selo(img, k(552), selo_f)
        else:
            etiquetas(img, k(555), chips, chip)
        tel = celular(Image.open(arq), k(800))
        img.alpha_composite(tel, ((W - tel.width) // 2, k(650)))
        img.convert("RGB").save(SAIDA / f"{n:02d}-{foto.split('-', 1)[1]}.png")
        print("ok", n, foto)


if __name__ == "__main__":
    montar(Path(sys.argv[1]), base.usar_idioma(sys.argv[2] if len(sys.argv) > 2 else "pt"))
