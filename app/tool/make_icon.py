"""Ícone provisório do Rosário Vivo: rosa com o círculo de contas do terço.

Uso: python tool/make_icon.py  (gera assets/brand/icon.png e icon_foreground.png)
"""
import math
from PIL import Image, ImageDraw

S = 1024
AZUL = (31, 58, 95, 255)
DOURADO = (212, 166, 74, 255)
ROSA = (184, 74, 98, 255)
ROSA_CLARA = (214, 120, 140, 255)
CREME = (251, 246, 238, 255)


def draw(img, scale=1.0):
    d = ImageDraw.Draw(img)
    c = S / 2
    r = 330 * scale
    # Contas do terço em círculo (50 pequenas em 5 dezenas + 5 maiores).
    for i in range(55):
        a = -math.pi / 2 + 2 * math.pi * i / 55
        big = i % 11 == 0
        br = (22 if big else 13) * scale
        x, y = c + r * math.cos(a), c + r * math.sin(a)
        d.ellipse([x - br, y - br, x + br, y + br], fill=DOURADO)
    # Rosa: pétalas em camadas.
    for layer, (n, pr, dist, col) in enumerate([
        (6, 120, 95, ROSA),
        (5, 90, 55, ROSA_CLARA),
        (4, 60, 25, ROSA),
    ]):
        for k in range(n):
            a = 2 * math.pi * k / n + layer * 0.4
            x = c + dist * scale * math.cos(a)
            y = c + dist * scale * math.sin(a)
            p = pr * scale
            d.ellipse([x - p, y - p, x + p, y + p], fill=col,
                      outline=CREME, width=int(6 * scale))
    d.ellipse([c - 28 * scale, c - 28 * scale, c + 28 * scale, c + 28 * scale],
              fill=DOURADO)


full = Image.new('RGBA', (S, S), AZUL)
draw(full)
full.save('assets/brand/icon.png')
# Primeiro plano do ícone adaptável do Android (com margem de segurança).
fg = Image.new('RGBA', (S, S), (0, 0, 0, 0))
draw(fg, scale=0.62)
fg.save('assets/brand/icon_foreground.png')
