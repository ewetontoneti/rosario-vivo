"""Cliente mínimo da API do App Store Connect para o Rosário Vivo.

Lê a chave da equipe em C:\\appbiblia\\chave (nunca imprime segredos).
Uso:
  python tool/apple/asc.py bundle-ids
  python tool/apple/asc.py bundle-id app.rosariovivo "Rosario Vivo"   (cria se não existir)
  python tool/apple/asc.py certs
  python tool/apple/asc.py profile app.rosariovivo "Rosario App Store"
  python tool/apple/asc.py apps
"""
import base64
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request

import jwt  # PyJWT (pip install pyjwt cryptography)

CHAVE_DIR = os.environ.get("ASC_CHAVE_DIR", r"C:\appbiblia\chave")
SAIDA_DIR = os.path.join(os.path.dirname(__file__), "..", "..", "chave")
API = "https://api.appstoreconnect.apple.com/v1"


def _credenciais():
    texto = open(os.path.join(CHAVE_DIR, "apple-api.txt"), encoding="utf-8").read()
    # Só o primeiro bloco (chave da API); o segundo é a chave de compras.
    bloco = texto.split("\n\n")[0]
    key_id = re.search(r"Key ID:\s*(\S+)", bloco).group(1)
    issuer = re.search(r"Issuer ID:\s*(\S+)", bloco).group(1)
    p8 = open(os.path.join(CHAVE_DIR, f"AuthKey_{key_id}.p8"), encoding="utf-8").read()
    return key_id, issuer, p8


def _token():
    key_id, issuer, p8 = _credenciais()
    agora = int(time.time()) - 60  # folga para o relógio do PC adiantado
    return jwt.encode(
        {"iss": issuer, "iat": agora, "exp": agora + 900, "aud": "appstoreconnect-v1"},
        p8,
        algorithm="ES256",
        headers={"kid": key_id, "typ": "JWT"},
    )


def chamar(metodo, caminho, corpo=None):
    url = caminho if caminho.startswith("http") else API + caminho
    dados = json.dumps(corpo).encode() if corpo is not None else None
    req = urllib.request.Request(url, data=dados, method=metodo)
    req.add_header("Authorization", "Bearer " + _token())
    req.add_header("Content-Type", "application/json")
    try:
        with urllib.request.urlopen(req) as r:
            bruto = r.read()
            return json.loads(bruto) if bruto else {}
    except urllib.error.HTTPError as e:
        sys.exit(f"Erro {e.code} em {metodo} {caminho}: {e.read().decode(errors='replace')}")


def listar(caminho):
    itens, url = [], caminho
    while url:
        r = chamar("GET", url)
        itens += r.get("data", [])
        url = r.get("links", {}).get("next")
    return itens


def bundle_ids():
    return listar("/bundleIds?limit=200")


def achar_bundle(identificador):
    for b in bundle_ids():
        if b["attributes"]["identifier"] == identificador:
            return b
    return None


def criar_bundle(identificador, nome):
    b = achar_bundle(identificador)
    if b:
        print(f"Bundle ID já existe: {identificador} ({b['id']})")
        return b
    r = chamar("POST", "/bundleIds", {"data": {"type": "bundleIds", "attributes": {
        "identifier": identificador, "name": nome, "platform": "IOS"}}})
    print(f"Bundle ID criado: {identificador} ({r['data']['id']})")
    return r["data"]


def certificados_distribuicao():
    certs = listar("/certificates?limit=200")
    return [c for c in certs
            if c["attributes"]["certificateType"] in ("DISTRIBUTION", "IOS_DISTRIBUTION")]


def certificado_do_p12():
    """O certificado da equipe que bate com o .p12 guardado (o que o GitHub usa)."""
    from cryptography.hazmat.primitives.serialization import Encoding, pkcs12
    senha = open(os.path.join(CHAVE_DIR, "sarca_distribuicao_senha.txt"),
                 encoding="utf-8").read().strip().encode()
    dados = open(os.path.join(CHAVE_DIR, "sarca_distribuicao.p12"), "rb").read()
    _, cert_local, _ = pkcs12.load_key_and_certificates(dados, senha)
    der = cert_local.public_bytes(Encoding.DER)
    for c in certificados_distribuicao():
        if base64.b64decode(c["attributes"]["certificateContent"]) == der:
            return c
    sys.exit("O certificado do .p12 não está (mais) na equipe.")


def perfil(identificador, nome):
    b = achar_bundle(identificador)
    if not b:
        sys.exit(f"Bundle ID {identificador} não existe; rode 'bundle-id' antes.")
    existente = None
    for p in listar("/profiles?limit=200"):
        if p["attributes"]["name"] == nome:
            existente = p
    if existente and existente["attributes"]["profileState"] == "ACTIVE":
        print(f"Perfil já existe: {nome} ({existente['id']})")
        conteudo = existente["attributes"]["profileContent"]
    else:
        cert = certificado_do_p12()
        print(f"Usando certificado {cert['id']} ({cert['attributes']['name']}, "
              f"vence {cert['attributes']['expirationDate'][:10]})")
        r = chamar("POST", "/profiles", {"data": {
            "type": "profiles",
            "attributes": {"name": nome, "profileType": "IOS_APP_STORE"},
            "relationships": {
                "bundleId": {"data": {"type": "bundleIds", "id": b["id"]}},
                "certificates": {"data": [{"type": "certificates", "id": cert["id"]}]},
            }}})
        print(f"Perfil criado: {nome} ({r['data']['id']})")
        conteudo = r["data"]["attributes"]["profileContent"]
    os.makedirs(SAIDA_DIR, exist_ok=True)
    destino = os.path.abspath(os.path.join(SAIDA_DIR, nome.replace(" ", "_") + ".mobileprovision"))
    with open(destino, "wb") as f:
        f.write(base64.b64decode(conteudo))
    print(f"Salvo em {destino}")


def main(args):
    if not args:
        sys.exit(__doc__)
    cmd = args[0]
    if cmd == "bundle-ids":
        for b in bundle_ids():
            a = b["attributes"]
            print(f"{b['id']}  {a['identifier']}  {a['name']}  {a['platform']}")
    elif cmd == "bundle-id":
        criar_bundle(args[1], args[2])
    elif cmd == "certs":
        for c in certificados_distribuicao():
            a = c["attributes"]
            print(f"{c['id']}  {a['certificateType']}  {a['name']}  vence {a['expirationDate'][:10]}")
    elif cmd == "profile":
        perfil(args[1], args[2])
    elif cmd == "apps":
        for a in listar("/apps?limit=100"):
            at = a["attributes"]
            print(f"{a['id']}  {at['bundleId']}  {at['name']}")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv[1:])
