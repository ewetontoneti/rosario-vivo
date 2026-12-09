"""Gera o áudio do terço com as vozes da ElevenLabs.

Uso (fora do app; precisa de Python 3 e de um ffmpeg):
    python tool/audio/gerar_voz.py <caminho-do-ffmpeg> [--so id1,id2] [--refazer]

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
import subprocess
import sys
import urllib.error
import urllib.request
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
CONTEUDO = RAIZ / "app" / "assets" / "conteudo" / "terco.json"
SAIDA = RAIZ / "app" / "assets" / "audio"
BRUTO = RAIZ / "tool" / "audio" / "bruto"
CHAVE = RAIZ / "chave" / "elevenlabs.txt"

VOZES = {
    "leo": "EbiSUflQjzm4g7S895SC",  # Leo Antonio (masculina)
    "elena": "S4M4JhZIzYGUlDsYIOow",  # Elena Vinter (feminina)
}
MODELO = "eleven_multilingual_v2"
AJUSTES = {"stability": 0.6, "similarity_boost": 0.75, "style": 0.0,
           "use_speaker_boost": True}

ORDINAIS = ["primeiro", "segundo", "terceiro", "quarto", "quinto"]
ADJETIVO = {"gozosos": "Gozoso", "luminosos": "Luminoso",
            "dolorosos": "Doloroso", "gloriosos": "Glorioso"}


def falas() -> dict[str, str]:
    """id do arquivo -> texto falado."""
    d = json.loads(CONTEUDO.read_text(encoding="utf-8"))
    out = {}
    for o in d["oracoes"]:
        texto = o["texto"]
        # Salve-Rainha: "V." e "R." são marcas da tela, não se falam.
        texto = texto.replace("\nV. ", " ").replace("\nR. ", " ")
        out[o["id"]] = texto
    for conjunto, lista in d["misterios"].items():
        for i, m in enumerate(lista):
            titulo = m["titulo"][0].lower() + m["titulo"][1:]
            out[f"misterio_{conjunto}_{i + 1}"] = (
                f"No {ORDINAIS[i]} Mistério {ADJETIVO[conjunto]}, "
                f"contemplamos {titulo}."
            )
    return out


def gerar(chave: str, voz_id: str, texto: str) -> bytes:
    body = json.dumps({"text": texto, "model_id": MODELO,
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


def main() -> None:
    args = sys.argv[1:]
    if not args:
        sys.exit(__doc__)
    ffmpeg = args[0]
    so = None
    if "--so" in args:
        so = set(args[args.index("--so") + 1].split(","))
    refazer = "--refazer" in args
    chave = CHAVE.read_text(encoding="utf-8").strip()
    textos = falas()
    for voz, voz_id in VOZES.items():
        (BRUTO / voz).mkdir(parents=True, exist_ok=True)
        (SAIDA / voz).mkdir(parents=True, exist_ok=True)
        for fid, texto in textos.items():
            if so and fid not in so:
                continue
            bruto = BRUTO / voz / f"{fid}.mp3"
            if refazer or not bruto.exists():
                try:
                    bruto.write_bytes(gerar(chave, voz_id, texto))
                except urllib.error.HTTPError as e:
                    sys.exit(f"{voz}/{fid}: erro {e.code} {e.read()[:300]!r}")
                print(f"gerado  {voz}/{fid} ({len(texto)} letras)")
            pausa = 2.0 if fid.startswith("misterio_") else 0.6
            finalizar(ffmpeg, bruto, SAIDA / voz / f"{fid}.mp3", pausa)
    print("pronto:", SAIDA)


if __name__ == "__main__":
    main()
