"""Gera o áudio do terço com as vozes da ElevenLabs.

Uso (fora do app; precisa de Python 3 e de um ffmpeg):
    python tool/audio/gerar_voz.py <caminho-do-ffmpeg> [--so id1,id2] [--refazer]
        [--idioma pt|es|en|pt_PT|fr|it|pl|de|id|vi|ko|hu|nl|hr|sk|lt]
    python tool/audio/gerar_voz.py --amostra <voz_id> <arquivo.mp3>
        (só a Ave María em espanhol, para ouvir uma voz candidata)

- --idioma es: lê app/assets/conteudo/es/terco.json e grava em
  app/assets/audio/es_<voz>/ (vozes em VOZES_ES).
- --idioma en: idem com en/terco.json e en_<voz>/ (vozes em VOZES_EN).
- --idioma pt_PT: idem com pt_PT/terco.json e ptpt_<voz>/ (vozes em VOZES_PTPT).
- --idioma fr: idem com fr/terco.json e fr_<voz>/ (vozes em VOZES_FR).
- --idioma it: idem com it/terco.json e it_<voz>/ (vozes em VOZES_IT).
- --idioma pl: idem com pl/terco.json e pl_<voz>/ (vozes em VOZES_PL).
- --idioma de: idem com de/terco.json e de_<voz>/ (vozes em VOZES_DE).
- Plano 13 (--idioma id, vi, ko, hu, nl, hr, sk ou lt): tudo vem de
  tool/audio/idiomas/<idioma>.json (vozes, frase do anúncio do mistério,
  ordinais e adjetivos); lê <idioma>/terco.json e grava em <idioma>_<voz>/.
  Cada idioma edita só o seu JSON.
- --contar: só conta os caracteres (e o custo estimado), sem gastar nada.
- Se a chave não estiver em chave/elevenlabs.txt, aponte o arquivo pela
  variável de ambiente ELEVENLABS_KEY_FILE.

- Lê os textos oficiais de app/assets/conteudo/terco.json (a voz fala
  exatamente o que a tela mostra).
- Chave da ElevenLabs em chave/elevenlabs.txt (fora do git).
- Bruto (como veio da ElevenLabs) em tool/audio/bruto/<voz>/ (fora do git),
  para não gastar crédito de novo; --refazer gera outra vez.
- Final em app/assets/audio/<voz>/<id>.mp3: mono, 64 kbps, volume igualado
  (-16 LUFS), sem silêncio no começo; no fim, a pausa até a próxima oração
  (0,6 s; 2 s depois do anúncio do mistério, para meditar).
"""
import json
import os
import subprocess
import sys
import urllib.error
import urllib.request
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
CONTEUDO = {
    "pt": RAIZ / "app" / "assets" / "conteudo" / "terco.json",
    "es": RAIZ / "app" / "assets" / "conteudo" / "es" / "terco.json",
    "en": RAIZ / "app" / "assets" / "conteudo" / "en" / "terco.json",
    "pt_PT": RAIZ / "app" / "assets" / "conteudo" / "pt_PT" / "terco.json",
    "fr": RAIZ / "app" / "assets" / "conteudo" / "fr" / "terco.json",
    "it": RAIZ / "app" / "assets" / "conteudo" / "it" / "terco.json",
    "pl": RAIZ / "app" / "assets" / "conteudo" / "pl" / "terco.json",
    "de": RAIZ / "app" / "assets" / "conteudo" / "de" / "terco.json",
}
# Plano 13: configuração de cada idioma novo, um JSON por idioma.
IDIOMAS_NOVOS = RAIZ / "tool" / "audio" / "idiomas"


def idioma_novo(idioma: str) -> dict | None:
    """O JSON de tool/audio/idiomas/<idioma>.json, ou None."""
    p = IDIOMAS_NOVOS / f"{idioma}.json"
    return json.loads(p.read_text(encoding="utf-8")) if p.exists() else None


SAIDA = RAIZ / "app" / "assets" / "audio"
BRUTO = RAIZ / "tool" / "audio" / "bruto"
CHAVE = Path(os.environ.get("ELEVENLABS_KEY_FILE")
             or RAIZ / "chave" / "elevenlabs.txt")

VOZES = {
    "leo": "EbiSUflQjzm4g7S895SC",  # Leo Antonio (masculina)
    "elena": "S4M4JhZIzYGUlDsYIOow",  # Elena Vinter (feminina)
}
# Vozes em espanhol (escolhidas pelo dono).
VOZES_ES = {
    "leo": "Wl3O9lmFSMgGFTTwuS6f",  # Martin Alvarez (masculina)
    "elena": "2rigMbVWLdqtBSCahJFX",  # Tatiana Martin (feminina)
}
# Vozes em inglês (escolhidas pelo dono; da biblioteca da ElevenLabs).
VOZES_EN = {
    "leo": "MFZUKuGQUsGJPQjTS4wC",  # Jon (masculina)
    "elena": "qSeXEcewz7tA0Q0qk9fH",  # Victoria (feminina)
}
# Vozes de Portugal (sotaque europeu; da biblioteca da ElevenLabs).
VOZES_PTPT = {
    "leo": "aTdsQ1StVOmqF6Z8GKd9",  # Pedro - Informative (masculina)
    "elena": "nJ5NFqyKb8kn9JBPmo6i",  # Joana - Natural and gentle (feminina)
}
# Vozes em francês (França; da biblioteca da ElevenLabs).
VOZES_FR = {
    "leo": "TTtB1x9U8PF0Vgf20IAP",  # Adrien - Deep, Comforting and Warm (masculina)
    "elena": "tMyQcCxfGDdIt7wJ2RQw",  # Marie Alice - Soft, Calm and Captivating (feminina)
}
# Vozes em italiano (Itália; da biblioteca da ElevenLabs).
VOZES_IT = {
    "leo": "13Cuh3NuYvWOVQtLbRN8",  # Marco - Deep, Rich and Reflective (masculina)
    "elena": "fQmr8dTaOQq116mo2X7F",  # Samanta - Reassuring, Warm and Deep (feminina)
}
# Vozes em polonês (Polônia; da biblioteca da ElevenLabs).
VOZES_PL = {
    "leo": "bNwTHNehsVFANP3oAi0z",  # Tomasz - Deep and Thoughtful (masculina)
    "elena": "rOk6tNRlYkN5FHUSM4ct",  # Anna Kus - Polish Audiobook, calma (feminina)
}
# Vozes em alemão (Alemanha, alemão padrão; da biblioteca da ElevenLabs).
VOZES_DE = {
    "leo": "wDgTLNrmbt5WPHB96NMA",  # Kian - Warm & Articulate (masculina, calma)
    "elena": "P2ygBICzuOljdRNfs7RT",  # Kerstin - Friendly and Lucid (feminina, calma)
}
MODELO = "eleven_multilingual_v2"
AJUSTES = {"stability": 0.6, "similarity_boost": 0.75, "style": 0.0,
           "use_speaker_boost": True}

ORDINAIS = ["primeiro", "segundo", "terceiro", "quarto", "quinto"]
ADJETIVO = {"gozosos": "Gozoso", "luminosos": "Luminoso",
            "dolorosos": "Doloroso", "gloriosos": "Glorioso"}
ORDINAIS_ES = ["primer", "segundo", "tercer", "cuarto", "quinto"]
ADJETIVO_ES = {"gozosos": "Gozoso", "luminosos": "Luminoso",
               "dolorosos": "Doloroso", "gloriosos": "Glorioso"}
ORDINAIS_EN = ["First", "Second", "Third", "Fourth", "Fifth"]
ADJETIVO_EN = {"gozosos": "Joyful", "luminosos": "Luminous",
               "dolorosos": "Sorrowful", "gloriosos": "Glorious"}
ORDINAIS_FR = ["Premier", "Deuxième", "Troisième", "Quatrième", "Cinquième"]
ADJETIVO_FR = {"gozosos": "joyeux", "luminosos": "lumineux",
               "dolorosos": "douloureux", "gloriosos": "glorieux"}
ORDINAIS_IT = ["primo", "secondo", "terzo", "quarto", "quinto"]
ADJETIVO_IT = {"gozosos": "gaudioso", "luminosos": "luminoso",
               "dolorosos": "doloroso", "gloriosos": "glorioso"}
ORDINAIS_PL = ["Pierwsza", "Druga", "Trzecia", "Czwarta", "Piąta"]
ADJETIVO_PL = {"gozosos": "radosna", "luminosos": "światła",
               "dolorosos": "bolesna", "gloriosos": "chwalebna"}
ORDINAIS_DE = ["Das erste", "Das zweite", "Das dritte", "Das vierte",
               "Das fünfte"]
ADJETIVO_DE = {"gozosos": "freudenreiche", "luminosos": "lichtreiche",
               "dolorosos": "schmerzhafte", "gloriosos": "glorreiche"}


def falas(idioma: str = "pt") -> dict[str, str]:
    """id do arquivo -> texto falado."""
    novo = idioma_novo(idioma)
    caminho = CONTEUDO.get(idioma) or (
        RAIZ / "app" / "assets" / "conteudo" / idioma / "terco.json")
    d = json.loads(caminho.read_text(encoding="utf-8"))
    out = {}
    for o in d["oracoes"]:
        texto = o["texto"]
        # Salve-Rainha: "V." e "R." são marcas da tela, não se falam.
        texto = texto.replace("\nV. ", " ").replace("\nR. ", " ")
        out[o["id"]] = texto
    for conjunto, lista in d["misterios"].items():
        for i, m in enumerate(lista):
            titulo = m["titulo"][0].lower() + m["titulo"][1:]
            if novo is not None:
                # Plano 13: a frase vem do JSON do idioma ({ordinal},
                # {adjetivo}, {titulo} e {titulo_min}, o título com a
                # inicial minúscula).
                frase = novo["anuncio"].format(
                    ordinal=novo["ordinais"][i],
                    adjetivo=novo["adjetivos"][conjunto],
                    titulo=m["titulo"], titulo_min=titulo)
            elif idioma == "en":
                # O título já vem em inglês com inicial maiúscula.
                frase = (f"The {ORDINAIS_EN[i]} {ADJETIVO_EN[conjunto]} "
                         f"Mystery: {m['titulo']}.")
            elif idioma == "fr":
                frase = (f"{ORDINAIS_FR[i]} mystère {ADJETIVO_FR[conjunto]} : "
                         f"{titulo}.")
            elif idioma == "it":
                frase = (f"Nel {ORDINAIS_IT[i]} mistero {ADJETIVO_IT[conjunto]}, "
                         f"contempliamo {titulo}.")
            elif idioma == "pl":
                frase = (f"{ORDINAIS_PL[i]} tajemnica {ADJETIVO_PL[conjunto]}: "
                         f"{m['titulo']}.")
            elif idioma == "de":
                frase = (f"{ORDINAIS_DE[i]} {ADJETIVO_DE[conjunto]} Geheimnis: "
                         f"{m['titulo']}.")
            elif idioma == "es":
                frase = (f"En el {ORDINAIS_ES[i]} Misterio "
                         f"{ADJETIVO_ES[conjunto]}, contemplamos {titulo}.")
            else:  # pt e pt_PT: os ordinais e os títulos vêm do terco.json
                frase = (f"No {ORDINAIS[i]} Mistério {ADJETIVO[conjunto]}, "
                         f"contemplamos {titulo}.")
            out[f"misterio_{conjunto}_{i + 1}"] = frase
    return out


def gerar(chave: str, voz_id: str, texto: str,
          modelo: str = MODELO) -> bytes:
    body = json.dumps({"text": texto, "model_id": modelo,
                       "voice_settings": AJUSTES}).encode()
    req = urllib.request.Request(
        f"https://api.elevenlabs.io/v1/text-to-speech/{voz_id}"
        "?output_format=mp3_44100_128",
        data=body,
        headers={"xi-api-key": chave, "Content-Type": "application/json"},
    )
    return urllib.request.urlopen(req, timeout=120).read()


def finalizar(ffmpeg: str, bruto: Path, final: Path, pausa: float) -> None:
    """[pausa] segundos de silêncio no fim: a pausa entre orações faz parte
    do áudio, então o sistema não suspende o app entre um trecho e outro
    (iPhone com a tela apagada) e a pausa acompanha a velocidade."""
    corta = ("silenceremove=start_periods=1:start_threshold=-45dB:"
             "start_silence=0.05")
    filtro = (f"{corta},areverse,{corta},areverse,"
              f"loudnorm=I=-16:TP=-1.5:LRA=11,apad=pad_dur={pausa}")
    subprocess.run(
        [ffmpeg, "-v", "error", "-y", "-i", str(bruto), "-af", filtro,
         "-ac", "1", "-ar", "44100", "-b:a", "64k", str(final)],
        check=True,
    )


def amostra(voz_id: str, destino: Path) -> None:
    """Só a Ave María (em espanhol) numa voz candidata; sem acabamento."""
    texto = falas("es")["ave_maria"]
    chave = CHAVE.read_text(encoding="utf-8").strip()
    destino.parent.mkdir(parents=True, exist_ok=True)
    destino.write_bytes(gerar(chave, voz_id, texto))
    print(f"amostra {destino} ({len(texto)} letras)")


def main() -> None:
    args = sys.argv[1:]
    if not args:
        sys.exit(__doc__)
    if args[0] == "--amostra":
        amostra(args[1], Path(args[2]))
        return
    ffmpeg = args[0]
    idioma = args[args.index("--idioma") + 1] if "--idioma" in args else "pt"
    vozes = {"es": VOZES_ES, "en": VOZES_EN, "pt_PT": VOZES_PTPT,
             "fr": VOZES_FR, "it": VOZES_IT, "pl": VOZES_PL,
             "de": VOZES_DE}.get(idioma, VOZES)
    prefixo = {"es": "es_", "en": "en_", "pt_PT": "ptpt_", "fr": "fr_",
               "it": "it_", "pl": "pl_", "de": "de_"}.get(idioma, "")
    novo = idioma_novo(idioma)
    if novo is not None:
        vozes = {k: v for k, v in novo["vozes"].items() if v}
        prefixo = f"{idioma}_"
    if not vozes:
        sys.exit("nenhuma voz configurada para este idioma")
    so = None
    if "--so" in args:
        so = set(args[args.index("--so") + 1].split(","))
    if "--contar" in args:
        textos = falas(idioma)
        total = sum(len(t) for t in textos.values()) * len(vozes)
        print(f"{len(textos)} trechos x {len(vozes)} vozes = {total} caracteres")
        return
    refazer = "--refazer" in args
    chave = CHAVE.read_text(encoding="utf-8").strip()
    textos = falas(idioma)
    # Idiomas novos podem pedir outro modelo no campo "modelo" do json
    # (o v2 não fala vietnamita, húngaro...). Sem o campo, fica o v2.
    modelo = (novo or {}).get("modelo", MODELO)
    for voz, voz_id in vozes.items():
        voz = prefixo + voz
        (BRUTO / voz).mkdir(parents=True, exist_ok=True)
        (SAIDA / voz).mkdir(parents=True, exist_ok=True)
        for fid, texto in textos.items():
            if so and fid not in so:
                continue
            bruto = BRUTO / voz / f"{fid}.mp3"
            if refazer or not bruto.exists():
                try:
                    bruto.write_bytes(gerar(chave, voz_id, texto, modelo))
                except urllib.error.HTTPError as e:
                    sys.exit(f"{voz}/{fid}: erro {e.code} {e.read()[:300]!r}")
                print(f"gerado  {voz}/{fid} ({len(texto)} letras)")
            pausa = 2.0 if fid.startswith("misterio_") else 0.6
            finalizar(ffmpeg, bruto, SAIDA / voz / f"{fid}.mp3", pausa)
    print("pronto:", SAIDA)


if __name__ == "__main__":
    main()
