"""Põe a marca de demonstração nas páginas da cópia publicada (nunca nos arquivos-fonte do site)."""
import glob
import os
import re
import sys

pasta = sys.argv[1]

svg = (
    "<svg xmlns='http://www.w3.org/2000/svg' width='360' height='260'>"
    "<g transform='rotate(-28 180 130)' font-family='Arial,sans-serif' font-weight='700' text-anchor='middle'>"
    "<text x='180' y='118' font-size='34' fill='rgba(255,255,255,.55)' stroke='rgba(26,14,10,.5)' stroke-width='1.5'>DEMONSTRAÇÃO</text>"
    "<text x='180' y='156' font-size='17' fill='rgba(255,255,255,.55)' stroke='rgba(26,14,10,.45)' stroke-width='1'>NÃO É O SITE OFICIAL</text>"
    "</g></svg>"
)
uri = "data:image/svg+xml;charset=utf-8," + svg.replace("#", "%23").replace("<", "%3C").replace(">", "%3E").replace("'", "%27").replace(" ", "%20")

css = (
    "<style id=\"demo-marca\">"
    ".demo-wm{position:fixed;inset:0;z-index:2147483646;pointer-events:none;opacity:.55;"
    f"background-image:url(\"{uri}\");background-size:360px 260px;"
    "animation:demo-wm 40s linear infinite}"
    "@keyframes demo-wm{to{background-position:360px 260px}}"
    "@media (prefers-reduced-motion:reduce){.demo-wm{animation:none}}"
    ".demo-bar{position:relative;z-index:2147483647;background:#1a0e0a;color:#fef7ed;text-align:center;"
    "font:600 13px/1.4 Inter,system-ui,sans-serif;padding:8px 16px}"
    ".demo-bar b{color:#fbbf24}"
    "</style>"
)
bar = '<div class="demo-bar" role="note"><b>Site de demonstração.</b> Não é o site oficial do Bello Espetos.</div>'
wm = '<div class="demo-wm" aria-hidden="true"></div>'

for f in glob.glob(os.path.join(pasta, "*.html")):
    s = open(f, encoding="utf-8").read()
    if 'id="demo-marca"' in s:
        continue
    m = re.search(r"<body[^>]*>", s)
    assert m and s.count("</head>") == 1 and s.count("</body>") == 1, f
    s = s[: m.end()] + bar + s[m.end():]
    s = s.replace("</head>", css + "</head>").replace("</body>", wm + "</body>")
    open(f, "w", encoding="utf-8", newline="").write(s)
    print("marcado", os.path.basename(f))
