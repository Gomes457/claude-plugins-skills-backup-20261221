"""Checa se @handles estão livres no YouTube e no TikTok e se o formato vale nas três redes.

Uso: python -I checar_handles.py nome1 nome2 ... [--json saida.json]
Instagram bloqueia consultas anônimas: o script só valida o formato e lista as URLs
para checar no navegador (título "Profile não está disponível" / "Page Not Found" = livre).

Métodos (testados em 2026-11-08):
  YouTube  GET https://www.youtube.com/@h              404 = livre, 200 = ocupado
  TikTok   GET https://www.tiktok.com/oembed?url=...@h  400 = livre*, 200 = ocupado
  * conta banida ou removida também dá 400: confirme ao criar.
"""
import json, re, sys, time, urllib.error, urllib.request
from concurrent.futures import ThreadPoolExecutor

UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0 Safari/537.36"

RULES = {
    "youtube": (r"^[a-z0-9._-]{3,30}$", "3–30 caracteres: letras, números, . _ -"),
    "tiktok": (r"^[a-z0-9._]{2,24}$", "2–24 caracteres: letras, números, . _ (não termina com .)"),
    "instagram": (r"^[a-z0-9._]{1,30}$", "1–30 caracteres: letras, números, . _ (sem .. nem . no início/fim)"),
}


def fmt_ok(net, h):
    pat, _ = RULES[net]
    if not re.match(pat, h):
        return False
    if net in ("tiktok", "instagram") and (h.endswith(".") or ".." in h):
        return False
    if net == "instagram" and h.startswith("."):
        return False
    return True


def status(url):
    req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept-Language": "pt-BR"})
    try:
        with urllib.request.urlopen(req, timeout=20) as r:
            return r.status
    except urllib.error.HTTPError as e:
        return e.code
    except Exception:
        return None


def check(h):
    h = h.lower().lstrip("@")
    res = {"handle": h}
    if fmt_ok("youtube", h):
        code = status(f"https://www.youtube.com/@{h}")
        res["youtube"] = {404: "livre", 200: "ocupado"}.get(code, f"incerto ({code})")
    else:
        res["youtube"] = "formato inválido"
    time.sleep(0.4)
    if fmt_ok("tiktok", h):
        code = status(f"https://www.tiktok.com/oembed?url=https://www.tiktok.com/@{h}")
        res["tiktok"] = {400: "livre", 200: "ocupado"}.get(code, f"incerto ({code})")
    else:
        res["tiktok"] = "formato inválido"
    res["instagram"] = "checar no navegador" if fmt_ok("instagram", h) else "formato inválido"
    res["instagram_url"] = f"https://www.instagram.com/{h}/"
    return res


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    args = sys.argv[1:]
    out = None
    if "--json" in args:
        i = args.index("--json")
        out = args[i + 1]
        args = args[:i] + args[i + 2:]
    if not args:
        sys.exit(__doc__)
    with ThreadPoolExecutor(max_workers=4) as ex:
        rows = list(ex.map(check, args))
    w = max(len(r["handle"]) for r in rows) + 2
    print(f"{'@handle'.ljust(w)}{'YouTube'.ljust(18)}{'TikTok'.ljust(18)}Instagram")
    for r in rows:
        print(f"{('@' + r['handle']).ljust(w)}{r['youtube'].ljust(18)}{r['tiktok'].ljust(18)}{r['instagram']}")
    if out:
        with open(out, "w", encoding="utf-8") as f:
            json.dump(rows, f, ensure_ascii=False, indent=2)
