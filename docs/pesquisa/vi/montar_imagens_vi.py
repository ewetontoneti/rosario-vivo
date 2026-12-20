"""Monta as imagens da loja em vietnamita trocando a Atkinson Hyperlegible
(sem as letras vietnamitas) pela Be Vietnam Pro (OFL, feita para o
vietnamita). Não mexe nos scripts compartilhados.

Uso: python -I docs/pesquisa/vi/montar_imagens_vi.py RAIZ_DO_REPO PASTA_DAS_FOTOS PASTA_DA_FONTE
(PASTA_DA_FONTE com BeVietnamPro-Regular.ttf e BeVietnamPro-Bold.ttf, de
https://github.com/google/fonts/tree/main/ofl/bevietnampro)."""
import sys
from pathlib import Path
from PIL import ImageFont
raiz = Path(sys.argv[1]); fotos = Path(sys.argv[2]); next_ttf = Path(sys.argv[3])
sys.path.insert(0, str(raiz / "docs/loja"))
import montar_imagens as base, montar_imagens_iphone as ip, montar_destaque as dq

def troca(orig):
    def fonte(nome, tam, peso=None):
        if nome.startswith("AtkinsonHyperlegible"):
            peso_nome = "Bold" if "Bold" in nome else "Regular"
            return ImageFont.truetype(str(next_ttf / f"BeVietnamPro-{peso_nome}.ttf"), tam)
        return orig(nome, tam, peso)
    return fonte

base.fonte = troca(base.fonte); dq.fonte = troca(dq.fonte)
if hasattr(ip, "fonte"): ip.fonte = troca(ip.fonte)
base.usar_idioma("vi"); base.montar(fotos)
ip.montar(fotos, base.usar_idioma("vi"))
import json
j = json.loads((raiz / "docs/loja/textos/vi.json").read_text(encoding="utf-8"))
dq.destaque(tuple(j["destaque"]), raiz / "docs/loja/saida-vi")
print("ok")
