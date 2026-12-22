"""Audita um roteiro de narração contra as metas do pacote de nicho.

  python auditar_roteiro.py roteiro.txt --nicho e-se --formato longo
  python auditar_roteiro.py roteiro.txt --nicho historia --minutos 12
  python auditar_roteiro.py roteiro.txt --nicho personalizado --min 900 --max 1100

Código de saída 1 quando há FALHA.
"""
import argparse, re, sys

# palavras: (mín, máx, piso, teto). Ritmo: frase, reticências, perguntas, nas metas do formato longo.
METAS = {
    "e-se": {"longo": (900, 1050, 800, 1100), "frase": (4, 5), "retic": (18, 25), "perg": (15, 20)},
    "historia": {"longo": (900, 1200, 900, 1200), "frase": (7, 9), "retic": (10, 15), "perg": (8, 12)},
    "documentario": {"longo": (1000, 1300, 1000, 1300), "frase": (9, 12), "retic": (6, 12), "perg": (8, 12)},
    "geografia": {"longo": (900, 1100, 900, 1100), "frase": (6, 8), "retic": (10, 15), "perg": (10, 15)},
    "personalizado": {"longo": None, "frase": None, "retic": None, "perg": None},
}
CURTO = (140, 170, 140, 170)
VOCE = r"\b(você|vocês|seu|seus|sua|suas|you|your|yours)\b"
SIMBOLOS = r"[%&/+°×()\[\]{}—–:;\"“”*#_<>=~^|\\]"


def medir(texto):
    palavras = re.findall(r"[^\W\d_]+(?:[-'’][^\W\d_]+)*|\d+", texto)
    # Reticências contam como fim de frase porque na narração elas são uma pausa.
    corrido = re.sub(r"\b([ad])\.\s?C\.", r"\1C", texto.replace("…", "..."))
    frases = [f for f in re.split(r"[.!?]+", corrido) if re.search(r"\w", f)]
    tamanhos = [len(re.findall(r"\w+", f)) for f in frases]
    n = len(palavras) or 1
    return {
        "palavras": len(palavras),
        "frases": len(frases),
        "media": sum(tamanhos) / (len(tamanhos) or 1),
        "ate4": 100 * sum(t <= 4 for t in tamanhos) / (len(tamanhos) or 1),
        "longas": sum(t > 15 for t in tamanhos),
        "retic": len(re.findall(r"\.{3}|…", texto)),
        "perg": texto.count("?"),
        "voce100": 100 * len(re.findall(VOCE, texto, re.I)) / n,
        "datas": len(re.findall(r"\b\d{3,4}\b|\b\d+ [ad]\.\s?C\.|\bséculo\b|\bcentury\b", texto, re.I)),
    }


def problemas_de_formato(texto):
    falhas = []
    if len(texto.strip().splitlines()) > 1:
        falhas.append("mais de um parágrafo")
    achados = sorted(set(re.findall(SIMBOLOS, texto)))
    if achados:
        falhas.append("símbolos proibidos: " + " ".join(achados))
    numeros = [m.group() for m in re.finditer(r"\d+", texto)
               if not (2 < len(m.group()) < 5 or re.match(r"\s[ad]\.\s?C\.", texto[m.end():]))]
    if numeros:
        falhas.append("números que deveriam estar por extenso: " + ", ".join(sorted(set(numeros))))
    return falhas


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("arquivo")
    ap.add_argument("--nicho", default="e-se", choices=METAS)
    ap.add_argument("--formato", default="longo", choices=["longo", "curto"])
    ap.add_argument("--minutos", type=float)
    ap.add_argument("--min", type=int)
    ap.add_argument("--max", type=int)
    for campo in ("frase", "retic", "perg"):
        ap.add_argument(f"--{campo}-min", type=float)
        ap.add_argument(f"--{campo}-max", type=float)
    a = ap.parse_args()

    texto = open(a.arquivo, encoding="utf-8").read().lstrip("﻿")
    m, meta = medir(texto), METAS[a.nicho]

    faixa = CURTO if a.formato == "curto" else meta["longo"]
    if a.minutos:
        alvo = a.minutos * 150
        faixa = (round(alvo * 0.95), round(alvo * 1.05)) * 2
    if a.min and a.max:
        faixa = (a.min, a.max, a.min, a.max)

    # Reticências e perguntas foram definidas para cerca de mil palavras e acompanham o tamanho do roteiro.
    base = meta["longo"]
    escala = (faixa[0] + faixa[1]) / (base[0] + base[1]) if faixa and base else 1

    def alvo_de(campo, escalar):
        lo = getattr(a, f"{campo}_min")
        hi = getattr(a, f"{campo}_max")
        if lo is not None and hi is not None:
            return lo, hi
        if not meta[campo]:
            return None
        lo, hi = meta[campo]
        return (round(lo * escala), max(round(hi * escala), 1)) if escalar else (lo, hi)

    falhas, linhas = problemas_de_formato(texto), []

    def linha(nome, valor, alvo, grave=True):
        if alvo is None:
            linhas.append(f"{nome}: {valor:g} | sem meta")
            return
        ok = alvo[0] <= valor <= alvo[1]
        linhas.append(f"{nome}: {valor:g} | meta {alvo[0]:g} a {alvo[1]:g} | {'ok' if ok else 'FORA'}")
        if not ok and grave:
            falhas.append(f"{nome} fora da meta")

    linha("Palavras", m["palavras"], faixa[:2] if faixa else None)
    # Só avisa: as metas não dizem como a média foi medida, e as amostras de ritmo curtas também ficam fora dela.
    linha("Média de palavras por frase", round(m["media"], 1), alvo_de("frase", False), grave=False)
    linha("Reticências", m["retic"], alvo_de("retic", True))
    linha("Perguntas", m["perg"], alvo_de("perg", True))
    if a.nicho == "e-se":
        linha("Você/seu por cem palavras", round(m["voce100"], 1), (6, 8), grave=False)
        linhas.append(f"Frases com até quatro palavras: {m['ate4']:.0f}% | meta cerca de 50%")
        linhas.append(f"Frases acima de quinze palavras: {m['longas']}")
    if a.nicho == "historia":
        linha("Indicações de data", m["datas"], (max(1, m["palavras"] // 150), 999), grave=False)
    if a.nicho in ("documentario", "geografia"):
        linhas.append("Comparações visualizáveis: conferir manualmente, uma para cada número grande")
    linhas.append(f"Duração estimada: {m['palavras'] / 150:.1f} minutos a 150 palavras por minuto")

    print("\n".join(linhas))
    if falhas:
        print("\nFALHAS:")
        print("\n".join(f"- {f}" for f in falhas))
        sys.exit(1)
    print("\nSem falhas.")


if __name__ == "__main__":
    main()
