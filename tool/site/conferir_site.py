"""Confere o site do Rosário Vivo. Uso: python -I tool/site/conferir_site.py site"""
import re
import sys
from pathlib import Path

PAGINAS = ["index.html", "termos.html", "privacidade.html"]
PAGINAS_ES = ["terminos.html", "privacidad.html"]
PAGINAS_EN = ["terms.html", "privacy.html"]
PROIBIDAS = ["assinatura", "apoiador", "teste grátis", "doação", "doar"]
PROIBIDAS_EN = ["subscription", "supporter", "free trial", "donation", "donate"]
PROIBIDAS_ES = ["suscripción", "suscripcion", "apoyador", "prueba gratis", "donación", "donar"]
EMAIL = "contato@tonetisistemas.com.br"
CNPJ = "CNPJ 30.035.475/0001-84"


def main(pasta):
    raiz = Path(pasta)
    erros = []
    for nome in PAGINAS + PAGINAS_ES + PAGINAS_EN:
        es = nome in PAGINAS_ES
        en = nome in PAGINAS_EN
        arq = raiz / nome
        if not arq.is_file():
            erros.append(f"falta a página {nome}")
            continue
        html = arq.read_text(encoding="utf-8")
        baixo = html.lower()
        lang = 'lang="es"' if es else 'lang="en"' if en else 'lang="pt-BR"'
        if lang not in html:
            erros.append(f"{nome}: falta {lang}")
        if EMAIL not in html:
            erros.append(f"{nome}: falta o e-mail de contato")
        if CNPJ not in html:
            erros.append(f"{nome}: falta o CNPJ")
        for p in PROIBIDAS_ES if es else PROIBIDAS_EN if en else PROIBIDAS:
            if p in baixo:
                erros.append(f'{nome}: aparece "{p}"')
        for alvo in re.findall(r'(?:href|src)="([^"]*)"', html):
            if alvo in ("", "#") or re.match(r"^(https?:|mailto:)", alvo):
                continue
            caminho = alvo.split("#")[0].split("?")[0]
            if caminho and not (raiz / caminho).exists():
                erros.append(f"{nome}: link quebrado {alvo}")
    for obrigatorio in ["estilo.css", "Dockerfile", "img/icone.png"]:
        if not (raiz / obrigatorio).is_file():
            erros.append(f"falta {obrigatorio}")
    if erros:
        print("\n".join(erros))
        return 1
    print("site ok")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "site"))
