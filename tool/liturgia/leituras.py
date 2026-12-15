"""Gera app/assets/conteudo/leituras.json: só as REFERÊNCIAS das leituras da
missa (nunca o texto, que tem direitos da CNBB), e tool/liturgia/conferencia.md,
a conferência contra uma segunda fonte.

Fontes, lidas sem executar nada delas:
  1. malbq/lectionary, data/pt_BR.json (formato brasileiro "Sl 90(91),1-2").
     Guardamos só o campo "ref"; o texto é descartado aqui mesmo.
  2. Liturgical-Calendar/LiturgicalCalendarAPI (Apache-2.0),
     jsondata/sourcedata/rite/roman/lectionary/*/en.json (+ datas dos santos em
     missals/propriumdesanctis_*/). Inglês, Salmos com numeração hebraica.
  3. tool/liturgia/faltantes.json: festas que faltam na fonte 1, preenchidas
     por nós a partir do Lecionário.
  4. tool/liturgia/correcoes.json: referências defeituosas da fonte 1,
     corrigidas à mão (cada uma conferida, "_motivo" diz por quê);
     "_decisoes" = divergências em que a tabela fica como está (com o
     motivo); "_sem_2a_fonte" = por que um dia não foi conferido.
  5. Conferência em português (opcional, mas exigida antes de publicar):
     referências da liturgia diária brasileira por data (só a referência,
     guardada em pesquisa/data/, ignorada pelo git), e a chave de cada data
     tirada do próprio calendário do app:
       cd app && dart run tool/datas_chaves.dart 2023-12-01 2026-12-15 > datas.json

Uso: python -I tool/liturgia/leituras.py <pasta lectionary>
       <pasta LiturgicalCalendarAPI> [<refs.jsonl> <datas.json>]
"""
import json
import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
AQUI = Path(__file__).resolve().parent
SAIDA = RAIZ / "app" / "assets" / "conteudo" / "leituras.json"
RELATORIO = AQUI / "conferencia.md"

# Siglas da fonte 1 fora do padrão → padrão brasileiro.
SIGLAS = {"1Co": "1Cor", "Col": "Cl", "Gal": "Gl", "Isaías": "Is"}

LIVROS_EN = {
    "Genesis": "Gn", "Exodus": "Ex", "Leviticus": "Lv", "Numbers": "Nm",
    "Deuteronomy": "Dt", "Joshua": "Js", "Judges": "Jz", "Ruth": "Rt",
    "1 Samuel": "1Sm", "2 Samuel": "2Sm", "1 Kings": "1Rs", "2 Kings": "2Rs",
    "1 Chronicles": "1Cr", "2 Chronicles": "2Cr", "Ezra": "Esd",
    "Nehemiah": "Ne", "Tobit": "Tb", "Judith": "Jt", "Esther": "Est",
    "1 Maccabees": "1Mc", "2 Maccabees": "2Mc", "Job": "Jó", "Psalm": "Sl",
    "Psalms": "Sl", "Proverbs": "Pr", "Ecclesiastes": "Ecl",
    "Song of Songs": "Ct", "Wisdom": "Sb", "Sirach": "Eclo", "Isaiah": "Is",
    "Jeremiah": "Jr", "Lamentations": "Lm", "Baruch": "Br", "Ezekiel": "Ez",
    "Daniel": "Dn", "Hosea": "Os", "Joel": "Jl", "Amos": "Am",
    "Obadiah": "Ab", "Jonah": "Jn", "Micah": "Mq", "Nahum": "Na",
    "Habakkuk": "Hab", "Zephaniah": "Sf", "Haggai": "Ag", "Zechariah": "Zc",
    "Malachi": "Ml", "Matthew": "Mt", "Mark": "Mc", "Luke": "Lc", "John": "Jo",
    "Acts": "At", "Romans": "Rm", "1 Corinthians": "1Cor",
    "2 Corinthians": "2Cor", "Galatians": "Gl", "Ephesians": "Ef",
    "Philippians": "Fl", "Colossians": "Cl", "1 Thessalonians": "1Ts",
    "2 Thessalonians": "2Ts", "1 Timothy": "1Tm", "2 Timothy": "2Tm",
    "Titus": "Tt", "Philemon": "Fm", "Hebrews": "Hb", "James": "Tg",
    "1 Peter": "1Pd", "2 Peter": "2Pd", "1 John": "1Jo", "2 John": "2Jo",
    "3 John": "3Jo", "Jude": "Jd", "Revelation": "Ap",
}
SIGLAS_VALIDAS = set(LIVROS_EN.values())
DIAS = {"Monday": 2, "Tuesday": 3, "Wednesday": 4, "Thursday": 5,
        "Friday": 6, "Saturday": 7}

REF_OK = re.compile(r"^(\d?[A-ZÁÉÍÓÚ][a-zçéóíáú]{0,3}) \d")


# Salmo sem o número hebraico entre parênteses (só onde a conversão é certa).
def _hebraico(n: int) -> int | None:
    if n <= 8 or n >= 148:
        return n
    if 10 <= n <= 112 or 116 <= n <= 145:
        return n + 1
    return None


def limpar(ref: str, tipo: str = "") -> str:
    ref = " ".join(ref.split())
    ref = re.sub(r"(\d[a-z]?) \d+$", r"\1", ref)  # "Hb 1,1-6 1" -> "Hb 1,1-6"
    ref = re.sub(r"^SI ", "Sl ", ref)  # letra I no lugar do l
    ref = re.sub(r"^(\d+\(\d+\),)", r"Sl \1", ref)  # "50(51),3" sem "Sl"
    ref = re.sub(r"^Sl (\d+) \(", r"Sl \1(", ref)  # "Sl 111 (112)"
    m = re.match(r"^(\S+)", ref)
    if m and m.group(1) in SIGLAS:
        ref = SIGLAS[m.group(1)] + ref[len(m.group(1)):]
    # Na fonte caiu o número do livro. Todos os "Cor" da fonte são 1Cor
    # (domingos A e C 2–8, Corpus Christi, ano par semanas 21–24), e o
    # Evangelho de João nunca é 1ª ou 2ª leitura: "Jo" ali é 1Jo.
    if ref.startswith("Cor "):
        ref = "1" + ref
    if tipo in ("leitura", "epistola") and ref.startswith("Jo "):
        ref = "1" + ref
    m = re.match(r"^Sl (\d+),", ref)
    if m and _hebraico(int(m.group(1))) not in (None, int(m.group(1))):
        n = int(m.group(1))
        ref = f"Sl {n}({_hebraico(n)})," + ref[m.end():]
    return ref


def valida(ref: str) -> bool:
    m = REF_OK.match(ref)
    return bool(m and m.group(1) in SIGLAS_VALIDAS)


def tipo_pt(t: str) -> str:
    return {"reading": "leitura", "epistle": "epistola", "psalm": "salmo",
            "gospel": "evangelho"}[t]


def extrair(liturgia: dict) -> list:
    """Lista ordenada de leituras: 1a, salmo, 2a, evangelho. Só referências."""
    itens = []
    for r in liturgia["readings"]:
        if "ref" in r:
            ref, breve = r["ref"], None
        elif "long" in r:
            ref, breve = r["long"]["ref"], r["short"]["ref"]
        else:  # main / optional
            ref, breve = r["main"]["ref"], None
        tipo = tipo_pt(r["type"])
        if ref.strip():
            itens.append((tipo, limpar(ref, tipo),
                          limpar(breve, tipo) if breve else None))
    evangelhos = [i for i in itens if i[0] == "evangelho"]
    leituras = [i for i in itens if i[0] in ("leitura", "epistola")]
    salmos = [i for i in itens if i[0] == "salmo"]
    out = []
    if leituras:
        out.append(("1a", *leituras[0][1:]))
    if salmos:
        out.append(("salmo", *salmos[0][1:]))
    if len(leituras) > 1:
        segunda = [i for i in leituras[1:] if i[0] == "epistola"] or leituras[1:]
        out.append(("2a", *segunda[-1][1:]))
    if evangelhos:
        out.append(("evangelho", *evangelhos[-1][1:]))
    return [dict(tipo=t, ref=r, **({"refBreve": b} if b else {}))
            for t, r, b in out]


# ---------- segunda fonte ----------

def chave_lcapi(arquivo: str, k: str, datas: dict) -> str | None:
    ciclo = {"dominicale_et_festivum_A": "a", "dominicale_et_festivum_B": "b",
             "dominicale_et_festivum_C": "c"}.get(arquivo)
    if ciclo:
        fixos = {
            "Christmas": "1225.day", "HolyFamily": f"holyFamily.{ciclo}",
            "MaryMotherOfGod": "0101", "Epiphany": "epiphany",
            "BaptismLord": f"baptism.{ciclo}",
            "PalmSun": f"lent.week6.1.{ciclo}",
            "HolyThurs": "easter.week0.5.day", "GoodFri": "easter.week0.6",
            "EasterVigil": f"easter.week0.7.{ciclo}",
            "Easter": f"easter.week1.1.{ciclo}",
            "Ascension": f"ascension.{ciclo}",
            "Pentecost": f"easter.week8.1.{ciclo}",
            "Trinity": f"mostHolyTrinity.{ciclo}",
            "CorpusChristi": f"corpusChristi.{ciclo}",
            "SacredHeart": f"sacredHeartOfJesus.{ciclo}",
            "ChristKing": f"ordinary.week34.1.{ciclo}",
        }
        if k in fixos:
            return fixos[k]
        for pre, tempo in (("Advent", "advent"), ("OrdSunday", "ordinary"),
                           ("Lent", "lent"), ("Easter", "easter")):
            m = re.fullmatch(pre + r"(\d+)", k)
            if m:
                return f"{tempo}.week{m.group(1)}.1.{ciclo}"
        return None
    m = re.fullmatch(r"(Advent|Lent|Easter|Ord)Weekday(\d+)(\w+day)", k)
    if m:
        tempo = {"Advent": "advent", "Lent": "lent", "Easter": "easter",
                 "Ord": "ordinary"}[m.group(1)]
        base = f"{tempo}.week{m.group(2)}.{DIAS[m.group(3)]}"
        if tempo == "ordinary":
            base += ".odd" if arquivo.endswith("_I") else ".even"
        return base
    m = re.fullmatch(r"AdventWeekdayDec(\d+)", k)
    if m:
        return "1224.day" if m.group(1) == "24" else f"12{m.group(1)}"
    m = re.fullmatch(r"ChristmasWeekday(Dec|Jan)(\d+)", k)
    if m:
        return ("12" if m.group(1) == "Dec" else "01") + m.group(2).zfill(2)
    m = re.fullmatch(r"DayAfterEpiphany(\w+day)", k)
    if m:
        return f"christmas.week2.{DIAS[m.group(1)]}"
    if k == "AshWednesday":
        return "lent.week0.4"
    m = re.fullmatch(r"(Thursday|Friday|Saturday)AfterAshWednesday", k)
    if m:
        return f"lent.week0.{DIAS[m.group(1)]}"
    m = re.fullmatch(r"(Mon|Tue|Wed)HolyWeek", k)
    if m:
        return f"lent.week6.{ {'Mon': 2, 'Tue': 3, 'Wed': 4}[m.group(1)] }"
    m = re.fullmatch(r"(Mon|Tue|Wed|Thu|Fri|Sat)OctaveEaster", k)
    if m:
        return "easter.week1." + str(
            ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat"].index(m.group(1)) + 2)
    if arquivo == "sanctorum" and datas.get(k, (0, 0, 0))[2] >= 4:
        mes, dia, _ = datas[k]
        especiais = {"Annunciation": "annunciation",
                     "Assumption": "assumption.day"}
        return especiais.get(k, f"{mes:02d}{dia:02d}")
    return None


def refs_lcapi(v: dict) -> dict:
    if "day" in v and isinstance(v["day"], dict):
        v = v["day"]
    out = {}
    for campo, tipo in (("first_reading", "1a"),
                        ("responsorial_psalm", "salmo"),
                        ("second_reading", "2a"), ("gospel", "evangelho")):
        x = v.get(campo)
        if isinstance(x, str) and x.strip():
            out[tipo] = [p.strip() for p in re.split(r"\||\bor\b", x)
                         if p.strip()]
    return out


def chave_comparacao_pt(ref: str):
    """(livro, capítulo, 1º versículo). Salmo: número hebraico do parêntese."""
    ref = re.sub(r"(\d)[AB]\b", r"\1", ref)  # "Sl 113B(115)", "(19A)"
    m = re.match(r"^(\S+) (\d+)(?:\((\d+)\))?,(\d+)", ref)
    if not m:
        m2 = re.match(r"^(\S+) (\d+)(?:\((\d+)\))?", ref)
        if not m2:
            return None
        return (m2.group(1), int(m2.group(3) or m2.group(2)), None)
    livro, cap, heb, v = m.groups()
    return (livro, int(heb or cap), int(v))


def chave_comparacao_en(ref: str):
    ref = re.sub(r"^Cf\.\s*", "", ref)
    m = re.match(r"^((?:\d )?[A-Z][a-z]+(?: of [A-Z][a-z]+)?) (\d+)"
                 r"(?: \((\d+)\))?(?::\s*(\d+))?", ref)
    if not m:
        return None
    livro = LIVROS_EN.get(m.group(1))
    if not livro:
        return None
    cap = int(m.group(2))
    if livro == "Sl" and m.group(3):
        # "Psalm 33 (34)": o número entre parênteses é o hebraico.
        cap = int(m.group(3))
    return (livro, cap, int(m.group(4)) if m.group(4) else None)


def igual(pt, ens) -> bool:
    a = chave_comparacao_pt(pt)
    for en in ens:
        b = chave_comparacao_en(en)
        if a and b and a[0] == b[0] and a[1] == b[1] and (
                a[2] is None or b[2] is None or a[2] == b[2]):
            return True
    return False


# ---------- segunda fonte em português (liturgia diária brasileira) ----------

# Livros de um capítulo só: "Fm 7-20" = "Fm 1,7-20".
UM_CAPITULO = {"Fm", "2Jo", "3Jo", "Jd", "Ab"}
# Nomes por extenso e siglas fora do padrão que aparecem na fonte.
NOMES_BR = {"Miqueias": "Mq", "1Timóteo": "1Tm", "2Samuel": "2Sm",
            "1Co": "1Cor", "2Co": "2Cor"}
TIPOS_BR = {"primeiraLeitura": "1a", "salmo": "salmo",
            "segundaLeitura": "2a", "evangelho": "evangelho"}


def comparacao_br(ref: str):
    """(livro, capítulo, 1º versículo) de "Is 60, 1-6", "Sl 71(72)", "Sl 104".

    Salmo sem parêntese vem na numeração grega: convertido para a hebraica
    quando a conversão é certa; senão fica None (confere só o livro)."""
    ref = " ".join(ref.replace("–", "-").split())
    ref = re.sub(r",\s+", ",", ref)
    ref = re.sub(r"^(\d) ([A-Z])", r"\1\2", ref)  # "2 Cor" -> "2Cor"
    ref = re.sub(r"^Sl \((\d+)/(\d+)\)", r"Sl \2(\1)", ref)  # "(71/70)"
    ref = re.sub(r"^Sl \(?(\d?[A-Z][a-z]+ \d+)\)?", r"\1", ref)  # "Sl Lc 1"
    ref = re.sub(r"^(\w+),", r"\1 ", ref)  # "Ecl, 3,1-11"
    m = re.match(r"^(\S+)", ref)
    if m and m.group(1) in NOMES_BR:
        ref = NOMES_BR[m.group(1)] + ref[len(m.group(1)):]
    ref = re.sub(r"(\d)[AB]\b", r"\1", ref)
    m = re.match(r"^(\d?[A-ZÁÉÍÓÚ][a-zçéóíáú]{0,3}) ?(\d+)(?:\((\d+)\))?"
                 r"(?:,(\d+))?", ref)
    if not m:
        return None
    livro, cap, heb, v = m.groups()
    cap = int(cap)
    if livro in UM_CAPITULO and v is None:
        return (livro, 1, cap)
    if livro == "Sl":
        # "Sl 98(97)": às vezes a hebraica vem primeiro; ela é a maior.
        cap = max(cap, int(heb)) if heb else _hebraico(cap)
    return (livro, cap, int(v) if v else None)


def comparacao_pt(ref: str):
    a = chave_comparacao_pt(ref)
    if a and a[0] in UM_CAPITULO and a[2] is None:
        return (a[0], 1, a[1])
    return a


def igual_br(pt: str, brs: list) -> bool:
    a = comparacao_pt(pt)
    for br in brs:
        b = comparacao_br(br)
        if a and b and a[0] == b[0] and (a[1] is None or b[1] is None
                                         or a[1] == b[1]) and (
                a[2] is None or b[2] is None or a[2] == b[2]):
            return True
    return False


def refs_br(reg: dict) -> dict:
    out = {TIPOS_BR[t]: [r for r in v if r]
           for t, v in reg.get("leituras", {}).items() if t in TIPOS_BR}
    # Vigília Pascal: o app mostra a Epístola como 2ª leitura.
    epistola = [e["referencia"] for e in reg.get("extras", [])
                if e.get("tipo") == "Epístola" and e.get("referencia")]
    if epistola:
        out["2a"] = epistola
    return {t: v for t, v in out.items() if v}


def problemas_br(leituras: list, br: dict) -> list:
    out = []
    for leitura in leituras:
        brs = br.get(leitura["tipo"])
        if brs and not igual_br(leitura["ref"], brs) and not (
                leitura.get("refBreve")
                and igual_br(leitura["refBreve"], brs)):
            out.append(f"{leitura['tipo']}: `{leitura['ref']}` × "
                       f"`{' | '.join(brs)}`")
    # Faltando no app: a fonte tem a leitura e a tabela não.
    tipos = {l["tipo"] for l in leituras}
    for t in ("1a", "salmo", "evangelho"):
        if t in br and t not in tipos:
            out.append(f"{t}: falta × `{' | '.join(br[t])}`")
    return out


def conferir_br(tabela: dict, refs: Path, datas: Path):
    """Por chave: datas que conferem e datas que divergem (com o motivo)."""
    dias = json.loads(datas.read_text("utf-8"))
    confere, diverge, escolha = {}, {}, []
    for linha in refs.read_text("utf-8").splitlines():
        reg = json.loads(linha)
        if "status" in reg or reg["data"] not in dias:
            continue
        br = refs_br(reg)
        if not br:
            continue
        d = dias[reg["data"]]
        chave = d["usada"] or d["chave"]
        leituras = tabela.get(chave, {}).get("leituras", [])
        p = problemas_br(leituras, br)
        if not p:
            confere.setdefault(chave, []).append(reg["data"])
            continue
        # Dia de memória: a fonte pode ter escolhido a outra missa do dia
        # (do santo ou do dia de semana). Não é erro da tabela.
        outras = [d["chave"], d["reserva"], reg["data"][5:7] + reg["data"][8:],
                  *(["immaculateHeartOfMary"] if "immaculate_heart_of_mary"
                    in d["facultativas"] else [])]
        if any(k and k != chave and k in tabela
               and not problemas_br(tabela[k]["leituras"], br)
               for k in outras):
            escolha.append(f"{reg['data']} `{chave}`")
            continue
        diverge.setdefault(chave, []).append(
            (reg["data"], reg.get("liturgia") or "", p))
    return confere, diverge, escolha


def main(malbq: Path, lcapi: Path, refs: Path | None = None,
         datas: Path | None = None) -> None:
    fonte = json.loads((malbq / "data" / "pt_BR.json").read_text("utf-8"))
    tabela = {k: {"titulo": v["title"], "leituras": extrair(v)}
              for k, v in fonte.items()}
    for k, v in json.loads((AQUI / "faltantes.json").read_text("utf-8")).items():
        tabela[k] = v
    correcoes = json.loads((AQUI / "correcoes.json").read_text("utf-8"))
    decisoes = correcoes.get("_decisoes", {})
    sem_motivo = correcoes.get("_sem_2a_fonte", {})
    for k, corr in correcoes.items():
        if k.startswith("_"):
            continue
        if corr is None:  # chave errada na fonte
            del tabela[k]
        elif "leituras" in corr:
            tabela[k]["leituras"] = corr["leituras"]
        else:
            for leitura in tabela[k]["leituras"]:
                if leitura["tipo"] in corr:  # "_motivo" não é tipo
                    leitura["ref"] = corr[leitura["tipo"]]
    tabela = {k: v for k, v in tabela.items() if v["leituras"]}

    # Datas dos santos na segunda fonte.
    datas_santos = {}
    for p in (lcapi / "jsondata/sourcedata/rite/roman/missals").glob(
            "propriumdesanctis_*/propriumdesanctis_*.json"):
        if "_IT_" in p.name or "_US_" in p.name:
            continue
        for e in json.loads(p.read_text("utf-8")):
            # Só festas e solenidades (grau >= 4): memórias usam o dia de semana.
            datas_santos[e["event_key"]] = (e["month"], e["day"], e["grade"])
    segunda = {}
    base = lcapi / "jsondata/sourcedata/rite/roman/lectionary"
    for pasta in sorted(base.iterdir()):
        en = pasta / "en.json"
        if not en.exists():
            continue
        for k, v in json.loads(en.read_text("utf-8")).items():
            chave = chave_lcapi(pasta.name, k, datas_santos)
            r = refs_lcapi(v)
            if chave and r:
                segunda[chave] = r

    confere, diverge, sem, malformada = [], [], [], []
    for k in sorted(tabela):
        for leitura in tabela[k]["leituras"]:
            if not valida(leitura["ref"]):
                malformada.append(f"- `{k}` {leitura['tipo']}: `{leitura['ref']}`")
        outra = segunda.get(k)
        if not outra:
            sem.append(k)
            continue
        problemas = []
        for leitura in tabela[k]["leituras"]:
            ens = outra.get(leitura["tipo"])
            if ens and not igual(leitura["ref"], ens):
                problemas.append(
                    f"{leitura['tipo']}: `{leitura['ref']}` × `{' | '.join(ens)}`")
        (diverge if problemas else confere).append(
            (k, problemas) if problemas else k)

    confere_br, diverge_br, escolha_br = (
        conferir_br(tabela, refs, datas) if refs and datas else ({}, {}, []))
    lcapi_ok = set(confere)
    lcapi_div = dict(diverge)
    conferidas, decididas, abertas, sem_fonte = [], [], [], []
    for k in sorted(tabela):
        if k in diverge_br:
            (decididas if k in decisoes else abertas).append(k)
        elif k in confere_br or k in lcapi_ok:
            conferidas.append(k)
        elif k in lcapi_div:
            (decididas if k in decisoes else abertas).append(k)
        else:
            sem_fonte.append(k)

    def detalhe(k):
        partes = []
        if k in lcapi_div:
            partes.append("LiturgicalCalendarAPI: " + "; ".join(lcapi_div[k]))
        for data, nome, p in diverge_br.get(k, []):
            partes.append(f"Brasil {data} ({nome}): " + "; ".join(p))
        return partes

    SAIDA.write_text(json.dumps(tabela, ensure_ascii=False, indent=1) + "\n",
                     encoding="utf-8")
    linhas = [
        "# Conferência das referências das leituras",
        "",
        "Gerado por `tool/liturgia/leituras.py`. Compara livro, capítulo e 1º",
        "versículo de cada leitura com duas fontes: a liturgia diária",
        "brasileira (referências da CNBB por data, mapeadas para a chave pelo",
        "calendário do app) e a LiturgicalCalendarAPI (inglês). Só as",
        "referências; o texto nunca é guardado.",
        "",
        f"- Dias na tabela: {len(tabela)}",
        f"- Conferem com a liturgia brasileira: {len(confere_br)}",
        f"- Conferem com a LiturgicalCalendarAPI: {len(lcapi_ok)}",
        f"- Conferidos (ao menos uma fonte confere, nenhuma diverge sem"
        f" decisão): {len(conferidas)}",
        f"- Divergências decididas (motivo em `correcoes.json`):"
        f" {len(decididas)}",
        f"- Divergências sem decisão: {len(abertas)}",
        f"- Sem 2ª fonte: {len(sem_fonte)}",
        f"- Referências malformadas: {len(malformada)}",
        "",
        "## Divergências sem decisão",
        "",
        *[f"- `{k}`: " + " / ".join(detalhe(k)) for k in abertas],
        "",
        "## Divergências decididas",
        "",
        *[f"- `{k}`: **{decisoes[k]}** — " + " / ".join(detalhe(k))
          for k in decididas],
        "",
        "## Dias em que a fonte brasileira escolheu a outra missa do dia",
        "",
        "Memória ou dia com duas missas: a fonte usou a outra opção, que",
        "também está na tabela e confere. Não é erro.",
        "",
        *[f"- {x}" for x in escolha_br],
        "",
        "## Malformadas",
        "",
        *malformada,
        "",
        "## Sem 2ª fonte",
        "",
        *[f"- `{k}`: {sem_motivo.get(k, 'SEM MOTIVO')}" for k in sem_fonte],
        "",
    ]
    RELATORIO.write_text("\n".join(linhas), encoding="utf-8")
    print(f"{len(tabela)} dias; conferidos {len(conferidas)} (Brasil"
          f" {len(confere_br)}, LCAPI {len(lcapi_ok)}), decididas"
          f" {len(decididas)}, sem decisão {len(abertas)}, sem 2ª fonte"
          f" {len(sem_fonte)}, malformadas {len(malformada)}")
    for k in abertas:
        print("ABERTA", k, " / ".join(detalhe(k)))


if __name__ == "__main__":
    a = [Path(x) for x in sys.argv[1:]]
    main(*a)
