"""Monta as imagens da loja em coreano trocando TODAS as fontes dos scripts
(Bricolage Grotesque e Atkinson Hyperlegible, sem Hangul: saíam
quadradinhos) pela Noto Sans KR (OFL). Não mexe nos scripts compartilhados.

Uso: python -I docs/pesquisa/ko/montar_imagens_ko.py RAIZ_DO_REPO PASTA_DAS_FOTOS PASTA_DA_FONTE
(PASTA_DA_FONTE com NotoSansKR.ttf, a fonte variável de
https://github.com/google/fonts/tree/main/ofl/notosanskr, arquivo
"NotoSansKR[wght].ttf" renomeado)."""
import json
import sys
from pathlib import Path

from PIL import ImageFont

raiz = Path(sys.argv[1]); fotos = Path(sys.argv[2]); pasta_fonte = Path(sys.argv[3])
sys.path.insert(0, str(raiz / "docs/loja"))
import montar_imagens as base, montar_imagens_iphone as ip, montar_destaque as dq


def troca(orig):
    def fonte(nome, tam, peso=None):
        if nome.startswith("BricolageGrotesque"):
            p = 800  # título: o mesmo peso pedido pelos scripts
        elif "Bold" in nome:
            p = 700
        else:
            p = 400
        f = ImageFont.truetype(str(pasta_fonte / "NotoSansKR.ttf"), tam)
        f.set_variation_by_axes([p])  # sem isso a fonte variável sai Thin
        return f
    return fonte


base.fonte = troca(base.fonte); dq.fonte = troca(dq.fonte)
if hasattr(ip, "fonte"): ip.fonte = troca(ip.fonte)
base.usar_idioma("ko"); base.montar(fotos)
ip.montar(fotos, base.usar_idioma("ko"))
j = json.loads((raiz / "docs/loja/textos/ko.json").read_text(encoding="utf-8"))
dq.destaque(tuple(j["destaque"]), raiz / "docs/loja/saida-ko")
print("ok")
