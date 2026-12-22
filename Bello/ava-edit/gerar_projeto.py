"""Gera o projeto OpenMotion (HyperFrames HTML) da edição Estilo B da Ava.

Os tempos de evento estão em segundos do BRUTO (Whisper) e são convertidos para o tempo da
edição por o(), que desconta os três respiros cortados. O mesmo index.html é aberto no
OpenMotion (editável) e renderizado pelo raea (`raea render index.html`).

Uso: python gerar_projeto.py <pasta_saida> <bruto_gradeado.mp4> <recorte.webm> <ids de áudio em JSON>
"""
import json
import sys
from pathlib import Path

W, H, FPS = 1080, 1920, 30
LIME, CORAL, CREME, FUNDO = "#D4F20A", "#E8553A", "#F3EFE7", "#0A0A0A"

# Trechos contínuos do bruto (início, fim). Entre eles ficam os respiros removidos.
RUNS = [(0.00, 14.12), (14.40, 26.10), (26.40, 38.25), (38.42, 41.00)]

# Punch-ins: (início no bruto, escala). Alterna aberto e fechado a cada frase.
PUNCH = [(0.00, 1.00), (5.15, 1.14), (7.73, 1.00), (11.12, 1.16), (14.40, 1.00), (17.72, 1.14),
         (21.90, 1.00), (26.40, 1.16), (29.15, 1.00), (33.32, 1.14), (36.20, 1.00), (38.42, 1.18)]


def o(t):
    """Segundo do bruto -> segundo da edição."""
    cut = 0.0
    for i, (a, b) in enumerate(RUNS):
        if t < b or i == len(RUNS) - 1:
            return round(max(t, a) - a + cut, 3)
        cut += b - a
    raise AssertionError


DUR = round(sum(b - a for a, b in RUNS), 3)
assert o(0) == 0 and o(14.40) == 14.12 and o(41.0) == DUR


# Palavra-chave atrás da cabeça: (início, fim, sobretítulo, palavra, tamanho px, som)
KW = [
    (3.55, 5.12, "social media marketing", "Agency", 150, None),
    (8.22, 9.32, "we're looking for", "Editors", 150, "pop"),
    (9.75, 11.10, "our clients'", "Short-form", 140, None),
    (12.35, 14.10, "you're doing the editing", "Test", 180, "pop"),
    (20.80, 21.88, "a lot of", "Content", 150, None),
    (21.92, 23.15, "who is this", "Job for?", 140, None),
    (24.08, 26.05, "talented", "Editors", 150, None),
    (30.50, 31.36, "someone looking for", "Consistency", 120, None),
    (31.36, 32.46, "someone looking for", "Security", 140, None),
    (32.46, 33.30, "and a", "Long-term", 140, None),
    (34.50, 36.20, "turns their work in", "On time", 150, None),
    (36.36, 37.62, "is", "Dependable", 130, None),
    (37.62, 38.25, "and very", "Organized", 130, "pop-high"),
    (38.50, 39.24, "is this", "You?", 180, None),
]

# Efeitos sonoros: (segundo do bruto, chave do áudio, volume). Um por evento visual importante.
SFX = [
    (0.10, "whoosh-soft", 0.55), (5.13, "whoosh", 0.45), (6.30, "tick", 0.5), (7.00, "tick", 0.5),
    (7.92, "tick", 0.5), (11.10, "whoosh-fast", 0.4), (14.40, "whoosh", 0.45), (15.60, "whoosh-soft", 0.5),
    (16.98, "tick", 0.5), (18.50, "tick", 0.5), (19.62, "tick", 0.5), (23.26, "pop", 0.55),
    (26.40, "thud", 0.6), (27.36, "whoosh-fast", 0.5), (28.42, "pop-high", 0.45), (29.28, "pop", 0.55),
    (33.52, "pop", 0.55), (38.46, "whoosh-soft", 0.5), (39.28, "tick", 0.45), (40.30, "pop-high", 0.5),
]
# Os sons de palavra-chave vêm da coluna "som" de KW.
SFX += [(a - 0.02, s, 0.5) for a, _, _, _, _, s in KW if s]


def media(out, graded, cutout):
    bg, fg = [], []
    for i, (a, b) in enumerate(RUNS, 1):
        st, du = o(a), round(b - a, 3)
        bg.append(f'<video id="bruto-{i}" class="clip" src="{graded}" data-start="{st}" data-duration="{du}" '
                  f'data-media-start="{a}" data-track-index="1" data-has-audio="true" data-volume="1" '
                  f'data-fade-in="0.02" data-fade-out="0.02" playsinline data-hf-id="bruto-{i}"></video>')
        fg.append(f'<video id="recorte-{i}" class="clip" src="{cutout}" data-start="{st}" data-duration="{du}" '
                  f'data-media-start="{a}" data-track-index="4" muted playsinline data-hf-id="recorte-{i}" '
                  f'data-layout-allow-occlusion></video>')
    return "\n      ".join(bg), "\n      ".join(fg)


def punch_js():
    lines = []
    for i, (t, s) in enumerate(PUNCH):
        ot = o(t)
        if i == 0:
            lines.append(f'tl.set(cams, {{scale: {s}}}, 0);')
        else:
            lines.append(f'tl.fromTo(cams, {{scale: {round(s * 1.035, 3)}}}, {{scale: {s}, duration: 0.32, ease: "expo.out"}}, {ot});')
    return "\n    ".join(lines)


def index_html(graded, cutout, audio):
    bg, fg = media(None, graded, cutout)
    sfx = []
    for n, (t, key, vol) in enumerate(sorted(SFX), 1):
        p = audio[key]
        sfx.append(f'<audio id="sfx-{n}" class="clip" src="{p["path"]}" data-start="{o(t)}" data-duration="{p["dur"]}" '
                   f'data-track-index="{8 + n % 2}" data-volume="{vol}" data-hf-id="sfx-{n}"></audio>')
    music = audio["trilha"]
    hosts = "".join(
        f'\n    <div id="{cid}" data-composition-id="{cid}" data-composition-src="compositions/{cid}.html" '
        f'data-start="0" data-duration="{DUR}" data-track-index="{ti}" data-track-kind="graphics" '
        f'data-width="{W}" data-height="{H}" style="z-index:{z}" data-hf-id="host-{cid}"></div>'
        for cid, ti, z in [("palavras", 3, 3), ("interface", 5, 5), ("broll", 6, 6)])
    return f"""<!doctype html>
<html lang="en"><head><meta charset="utf-8"><title>Ava — Estilo B</title>
<script src="assets/gsap.min.js"></script>
<style>
  body{{margin:0;background:{FUNDO}}}
  #main{{position:relative;width:{W}px;height:{H}px;overflow:hidden;background:{FUNDO}}}
  .cam{{position:absolute;inset:0;transform-origin:50% 34%}}
  .cam video{{position:absolute;left:0;top:0;width:{W}px;height:{H}px;object-fit:cover}}
  #cam-bg{{z-index:1}} #cam-fg{{z-index:4}}
  #escurecer{{position:absolute;inset:0;z-index:2;pointer-events:none;
    background:linear-gradient(180deg,rgba(10,10,10,.80) 0%,rgba(10,10,10,.55) 26%,rgba(10,10,10,0) 52%)}}
</style></head>
<body><div id="main" data-composition-id="main" data-start="0" data-duration="{DUR}" data-width="{W}" data-height="{H}" data-fps="{FPS}" data-hf-id="main">
    <div id="cam-bg" class="cam" data-hf-id="cam-bg">
      {bg}
    </div>
    <div id="escurecer" data-hf-id="escurecer"></div>
    <div id="cam-fg" class="cam" data-hf-id="cam-fg">
      {fg}
    </div>{hosts}
    <audio id="trilha" class="clip" src="{music['path']}" data-start="0" data-duration="{DUR}" data-media-start="0" data-track-index="7" data-volume="0.094" data-fade-in="0.6" data-fade-out="1.2" data-hf-id="trilha"></audio>
    {chr(10).join('    ' + s for s in sfx).strip()}
</div>
<script>
  window.__timelines = window.__timelines || {{}};
  const tl = gsap.timeline({{paused: true}});
  const cams = ["#cam-bg", "#cam-fg"];
  {punch_js()}
  tl.set({{}}, {{}}, {DUR});
  window.__timelines["main"] = tl;
</script></body></html>
"""


FONTS = ("@import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@600;800;900"
         "&family=Playfair+Display:ital,wght@1,500&family=JetBrains+Mono:wght@500&display=swap');")


def palavras_html():
    els, js = [], []
    # Gancho: "my name is / AVA / CEO · Personal Brand Launch", atrás da cabeça.
    els.append(f'''<div id="pw-gancho" class="clip" data-start="0.1" data-duration="{o(3.2) - 0.1}" data-hf-id="pw-gancho">
      <div id="pw-g-sobre" class="pw-sobre" data-hf-id="pw-g-sobre">my name is</div>
      <div id="pw-g-nome" data-hf-id="pw-g-nome"><span id="pw-g-nome-t" data-hf-id="pw-g-nome-t">AVA</span></div>
      <div id="pw-g-sob" class="pw-italico" data-hf-id="pw-g-sob">CEO · Personal Brand Launch</div>
    </div>''')
    js.append('tl.fromTo("#pw-g-nome-t", {yPercent: 110}, {yPercent: 0, duration: 0.55, ease: "expo.out"}, 0.12);')
    js.append('tl.fromTo("#pw-g-sobre", {opacity: 0, y: 16}, {opacity: 1, y: 0, duration: 0.4, ease: "power3.out"}, 0.2);')
    js.append(f'tl.fromTo("#pw-g-sob", {{opacity: 0, filter: "blur(10px)"}}, {{opacity: 1, filter: "blur(0px)", duration: 0.3, ease: "power3.out"}}, {o(1.90)});')
    js.append(f'tl.to("#pw-gancho", {{opacity: 0, filter: "blur(12px)", duration: 0.22, ease: "power2.in"}}, {o(3.2) - 0.32});')
    for n, (a, b, over, word, size, _) in enumerate(KW, 1):
        st, en = o(a), o(b)
        els.append(f'''<div id="pw-{n}" class="clip pw" data-start="{st}" data-duration="{round(en - st, 3)}" data-hf-id="pw-{n}">
      <div id="pw-{n}-in" class="pw-in" data-hf-id="pw-{n}-in">
        <div id="pw-{n}-sobre" class="pw-sobre" data-hf-id="pw-{n}-sobre">{over}</div>
        <div id="pw-{n}-p" class="pw-grande" style="font-size:{size}px" data-hf-id="pw-{n}-p"><span id="pw-{n}-pt" data-hf-id="pw-{n}-pt">{word}</span></div>
      </div>
    </div>''')
        js.append(f'tl.fromTo("#pw-{n}-in", {{opacity: 0, scale: 0.95, filter: "blur(14px)"}}, '
                  f'{{opacity: 1, scale: 1, filter: "blur(0px)", duration: 0.14, ease: "power3.out"}}, {st});')
        js.append(f'tl.fromTo("#pw-{n}-p", {{scale: 1}}, {{scale: 1.03, duration: {round(en - st - 0.14, 3)}, ease: "none"}}, {st + 0.14});')
        js.append(f'tl.to("#pw-{n}-in", {{opacity: 0, filter: "blur(10px)", duration: 0.12, ease: "power2.in"}}, {round(en - 0.12, 3)});')
    return f"""<template>
  <style>
    {FONTS}
    #root{{position:absolute;inset:0}}
    #pw-gancho,.pw{{position:absolute;left:0;top:250px;width:100%;text-align:center}}
    .pw-in{{transform-origin:50% 60%}}
    .pw-sobre{{font:600 38px/1 Montserrat,sans-serif;color:{CREME};letter-spacing:.02em;margin-bottom:6px}}
    .pw-grande{{font-family:'Playfair Display',serif;font-style:italic;font-weight:500;line-height:1.05;transform-origin:50% 60%}}
    .pw-grande span,#pw-g-nome-t{{background:linear-gradient(180deg,{CREME} 30%,#B9B7B0 100%);-webkit-background-clip:text;background-clip:text;color:transparent}}
    #pw-g-nome{{overflow:hidden;font:900 262px/1 Montserrat,sans-serif;letter-spacing:-.02em;padding-top:6px}}
    #pw-g-nome-t{{display:inline-block;background:linear-gradient(180deg,{CREME} 20%,#C9C6BE 55%,{LIME} 100%);-webkit-background-clip:text;background-clip:text}}
    .pw-italico{{font-family:'Playfair Display',serif;font-style:italic;font-weight:500;font-size:46px;color:{CREME};margin-top:10px}}
  </style>
  <div id="root" data-composition-id="palavras" data-width="{W}" data-height="{H}" data-layout-allow-overlap data-hf-id="pw-root">
    {chr(10).join('    ' + e for e in els).strip()}
  </div>
  <script>
    const tl = gsap.timeline({{paused: true}});
    {chr(10).join('    ' + j for j in js).strip()}
    window.__timelines["palavras"] = tl;
  </script>
</template>
"""


def interface_html():
    els, js = [], []
    # 1. Checklist (talented / hardworking / committed), na altura do peito.
    itens = [(6.30, "Talented"), (7.00, "Hardworking"), (7.92, "Committed")]
    a0, fim = o(6.22), o(8.18)
    pills = "".join(f'<div id="if-ck-{i}" class="pill" data-hf-id="if-ck-{i}"><i class="ck">✓</i>{t}</div>'
                    for i, (_, t) in enumerate(itens, 1))
    els.append(f'<div id="if-check" class="clip" data-start="{a0}" data-duration="{round(fim - a0, 3)}" data-hf-id="if-check">{pills}</div>')
    for i, (t, _) in enumerate(itens, 1):
        js.append(f'tl.fromTo("#if-ck-{i}", {{opacity: 0, x: -70}}, {{opacity: 1, x: 0, duration: 0.42, ease: "back.out(1.6)"}}, {o(t) - 0.04});')
    js.append(f'tl.to("#if-check .pill", {{opacity: 0, x: 50, duration: 0.2, stagger: 0.04, ease: "power2.in"}}, {round(fim - 0.3, 3)});')

    # 2. Cartão "position info" (terminal), linhas no tempo de cada fato dito.
    a0, fim = o(15.60), o(20.55)
    linhas = [(16.98, "Remote job"), (18.50, "5–8 hours a day"), (19.62, "Monday – Friday")]
    ls = "".join(f'<div id="if-pi-{i}" class="linha" data-hf-id="if-pi-{i}"><i class="sq"></i>{t}</div>'
                 for i, (_, t) in enumerate(linhas, 1))
    els.append(f'''<div id="if-pos" class="clip" data-start="{a0}" data-duration="{round(fim - a0, 3)}" data-hf-id="if-pos">
      <div id="if-pos-card" class="card" data-hf-id="if-pos-card">
        <div class="bar"><i style="background:{CORAL}"></i><i style="background:#F2C94C"></i><i style="background:{LIME}"></i><span>position_info.txt</span></div>
        <div class="rot">02 · POSITION INFO</div>{ls}
      </div></div>''')
    js.append(f'tl.fromTo("#if-pos-card", {{opacity: 0, y: 90, scale: 0.96}}, {{opacity: 1, y: 0, scale: 1, duration: 0.5, ease: "back.out(1.3)"}}, {a0});')
    for i, (t, _) in enumerate(linhas, 1):
        js.append(f'tl.fromTo("#if-pi-{i}", {{opacity: 0, x: -30}}, {{opacity: 1, x: 0, duration: 0.3, ease: "power3.out"}}, {o(t) - 0.04});')
    js.append(f'tl.to("#if-pos-card", {{opacity: 0, y: 60, duration: 0.24, ease: "power2.in"}}, {round(fim - 0.26, 3)});')

    # 3. Rastreador "who it's for" 01/02/03 com barra segmentada.
    a0, fim = o(23.24), o(38.22)
    els.append(f'''<div id="if-trk" class="clip" data-start="{a0}" data-duration="{round(fim - a0, 3)}" data-hf-id="if-trk">
      <div id="if-trk-in" class="trk" data-hf-id="if-trk-in">
        <div class="selo"><span id="if-n1" data-hf-id="if-n1">01</span><span id="if-n2" data-hf-id="if-n2">02</span><span id="if-n3" data-hf-id="if-n3">03</span></div>
        <div class="trk-tx"><div class="rot">WHO IT'S FOR</div>
          <div class="seg"><i id="if-s1" data-hf-id="if-s1"></i><i id="if-s2" data-hf-id="if-s2"></i><i id="if-s3" data-hf-id="if-s3"></i></div></div>
      </div></div>''')
    js.append(f'tl.fromTo("#if-trk-in", {{opacity: 0, x: -60}}, {{opacity: 1, x: 0, duration: 0.45, ease: "back.out(1.5)"}}, {a0});')
    for i, t in enumerate([23.26, 29.28, 33.52], 1):
        ot = o(t)
        js.append(f'tl.fromTo("#if-s{i}", {{scaleX: 0}}, {{scaleX: 1, duration: 0.4, ease: "expo.out"}}, {ot});')
        js.append(f'tl.fromTo("#if-n{i}", {{yPercent: 100, opacity: 0}}, {{yPercent: 0, opacity: 1, duration: 0.32, ease: "back.out(2)"}}, {ot});')
        if i > 1:
            js.append(f'tl.to("#if-n{i - 1}", {{yPercent: -100, opacity: 0, duration: 0.22, ease: "power2.in"}}, {ot});')
    js.append(f'tl.to("#if-trk-in", {{opacity: 0, x: -40, duration: 0.2, ease: "power2.in"}}, {round(fim - 0.22, 3)});')

    # 4. "+ way more"
    a0, fim = o(28.42), o(29.12)
    els.append(f'<div id="if-mais" class="clip" data-start="{a0}" data-duration="{round(fim - a0, 3)}" data-hf-id="if-mais"><div id="if-mais-in" class="pill coral" data-hf-id="if-mais-in">+ way more</div></div>')
    js.append(f'tl.fromTo("#if-mais-in", {{opacity: 0, scale: 0.6}}, {{opacity: 1, scale: 1, duration: 0.3, ease: "back.out(2.2)"}}, {a0});')
    js.append(f'tl.to("#if-mais-in", {{opacity: 0, scale: 0.9, duration: 0.14, ease: "power2.in"}}, {round(fim - 0.16, 3)});')

    # 5. Anel de traços em volta da cabeça na virada "Is this you?"
    a0, fim = o(38.46), o(39.30)
    els.append(f'''<div id="if-anel" class="clip" data-start="{a0}" data-duration="{round(fim - a0, 3)}" data-hf-id="if-anel">
      <svg id="if-anel-svg" width="760" height="760" viewBox="0 0 760 760" data-hf-id="if-anel-svg"><circle cx="380" cy="380" r="350" fill="none" stroke="{LIME}" stroke-width="6" stroke-dasharray="26 20" stroke-linecap="round"/></svg></div>''')
    js.append(f'tl.fromTo("#if-anel-svg", {{opacity: 0, scale: 0.8, rotation: -40}}, {{opacity: 1, scale: 1, rotation: 0, duration: 0.45, ease: "expo.out"}}, {a0});')
    js.append(f'tl.to("#if-anel-svg", {{rotation: 30, duration: {round(fim - a0, 3)}, ease: "none"}}, {a0});')
    js.append(f'tl.to("#if-anel-svg", {{opacity: 0, scale: 1.08, duration: 0.16, ease: "power2.in"}}, {round(fim - 0.18, 3)});')

    # 6. CTA: barra digitando "submit your test edit" + botão lime.
    a0 = o(39.26)
    frase = "submit your test edit"
    chars = "".join(f'<span class="c">{c if c != " " else "&nbsp;"}</span>' for c in frase)
    els.append(f'''<div id="if-cta" class="clip" data-start="{a0}" data-duration="{round(DUR - a0, 3)}" data-hf-id="if-cta">
      <div id="if-cta-in" class="cta" data-hf-id="if-cta-in"><div id="if-cta-tx" class="cta-tx" data-hf-id="if-cta-tx">{chars}<i id="if-cur" class="cur" data-hf-id="if-cur"></i></div>
      <div id="if-btn" class="btn" data-hf-id="if-btn">Submit</div></div></div>''')
    js.append(f'tl.fromTo("#if-cta-in", {{opacity: 0, y: 70}}, {{opacity: 1, y: 0, duration: 0.4, ease: "back.out(1.4)"}}, {a0});')
    js.append(f'tl.fromTo("#if-cta-tx .c", {{opacity: 0}}, {{opacity: 1, duration: 0.01, stagger: 0.034}}, {round(a0 + 0.12, 3)});')
    js.append(f'tl.fromTo("#if-btn", {{scale: 1}}, {{scale: 1.1, duration: 0.14, yoyo: true, repeat: 1, ease: "power2.out"}}, {o(40.30)});')
    return f"""<template>
  <style>
    {FONTS}
    #root{{position:absolute;inset:0}}
    #if-check{{position:absolute;left:110px;top:1150px;display:flex;flex-direction:column;gap:22px;align-items:flex-start}}
    .pill{{display:flex;align-items:center;gap:20px;padding:20px 36px 20px 22px;border-radius:999px;background:rgba(10,10,10,.82);
      border:1.5px solid rgba(243,239,231,.18);font:800 54px/1 Montserrat,sans-serif;color:{CREME};backdrop-filter:blur(18px)}}
    .pill.coral{{background:{CORAL};border-color:transparent;color:{FUNDO}}}
    .ck{{display:inline-flex;align-items:center;justify-content:center;width:56px;height:56px;border-radius:14px;background:{LIME};color:{FUNDO};font-style:normal;font-weight:900;font-size:36px}}
    #if-pos{{position:absolute;left:100px;top:1090px;width:880px}}
    .card{{background:rgba(10,10,10,.9);border:1.5px solid rgba(243,239,231,.16);border-radius:28px;padding:0 44px 40px;backdrop-filter:blur(20px)}}
    .bar{{display:flex;align-items:center;gap:12px;height:76px;border-bottom:1px solid rgba(243,239,231,.12);margin:0 -44px 30px;padding:0 30px}}
    .bar i{{width:18px;height:18px;border-radius:50%;display:block}}
    .bar span{{font:500 26px JetBrains Mono,monospace;color:rgba(243,239,231,.6);margin-left:14px}}
    .rot{{font:500 26px JetBrains Mono,monospace;color:{LIME};letter-spacing:.08em;margin-bottom:22px}}
    .linha{{display:flex;align-items:center;gap:22px;font:800 62px/1.25 Montserrat,sans-serif;color:{CREME};margin-top:8px}}
    .sq{{width:24px;height:24px;background:{LIME};display:block;border-radius:5px}}
    #if-trk{{position:absolute;left:84px;top:236px}}
    .trk{{display:flex;align-items:center;gap:22px}}
    .selo{{position:relative;width:104px;height:104px;border-radius:18px;background:{LIME};overflow:hidden}}
    .selo span{{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;font:900 58px/1 Montserrat,sans-serif;color:{FUNDO}}}
    .trk-tx .rot{{margin-bottom:14px;color:{CREME}}}
    .seg{{display:flex;gap:10px}}
    .seg i{{display:block;width:92px;height:14px;border-radius:4px;background:{LIME};transform-origin:0 50%}}
    .seg{{background:none}}
    #if-mais{{position:absolute;left:0;top:1180px;width:100%;display:flex;justify-content:center}}
    #if-anel{{position:absolute;left:160px;top:270px;width:760px;height:760px}}
    #if-cta{{position:absolute;left:70px;top:1230px;width:940px}}
    .cta{{display:flex;align-items:center;gap:14px;padding:14px 14px 14px 40px;border-radius:999px;background:rgba(10,10,10,.88);border:1.5px solid rgba(243,239,231,.2);backdrop-filter:blur(18px)}}
    .cta-tx{{flex:1;display:flex;align-items:center;font:600 46px/1 Montserrat,sans-serif;color:{CREME};white-space:nowrap}}
    .cur{{display:block;width:4px;height:52px;background:{LIME};margin-left:6px}}
    .btn{{padding:28px 44px;border-radius:999px;background:{LIME};font:900 48px/1 Montserrat,sans-serif;color:{FUNDO}}}
  </style>
  <div id="root" data-composition-id="interface" data-width="{W}" data-height="{H}" data-hf-id="if-root">
    {chr(10).join('    ' + e for e in els).strip()}
  </div>
  <script>
    const tl = gsap.timeline({{paused: true}});
    {chr(10).join('    ' + j for j in js).strip()}
    window.__timelines["interface"] = tl;
  </script>
</template>
"""


def broll_html():
    # Cartões de nome em tela cheia no nome próprio (sem fotos): corte seco no início do trecho 3.
    cards = [(26.40, 27.36, "STYLE REFERENCE · 01", "Ali", "Abdaal", LIME),
             (27.36, 28.30, "STYLE REFERENCE · 02", "Cody", "Sanchez", CORAL)]
    els, js = [], []
    for n, (a, b, rot, l1, l2, cor) in enumerate(cards, 1):
        st, en = o(a), o(b)
        els.append(f'''<div id="br-{n}" class="clip br" data-start="{st}" data-duration="{round(en - st, 3)}" data-hf-id="br-{n}">
      <div id="br-{n}-in" class="br-in" data-hf-id="br-{n}-in">
        <div class="br-rot">{rot}</div>
        <div class="br-nome"><div id="br-{n}-l1" data-hf-id="br-{n}-l1">{l1}</div><div id="br-{n}-l2" data-hf-id="br-{n}-l2">{l2}</div></div>
        <i id="br-{n}-sub" class="br-sub" style="background:{cor}" data-hf-id="br-{n}-sub"></i>
      </div></div>''')
        if n == 1:
            js.append(f'tl.fromTo("#br-1-in", {{scale: 1.08}}, {{scale: 1, duration: {round(en - st, 3)}, ease: "power2.out"}}, {st});')
        else:
            js.append(f'tl.fromTo("#br-2-in", {{xPercent: 100, filter: "blur(18px)"}}, {{xPercent: 0, filter: "blur(0px)", duration: 0.22, ease: "power3.out"}}, {st});')
        js.append(f'tl.fromTo(["#br-{n}-l1", "#br-{n}-l2"], {{yPercent: 100, opacity: 0}}, {{yPercent: 0, opacity: 1, duration: 0.4, stagger: 0.07, ease: "expo.out"}}, {st + 0.02});')
        js.append(f'tl.fromTo("#br-{n}-sub", {{scaleX: 0}}, {{scaleX: 1, duration: 0.5, ease: "expo.out"}}, {st + 0.12});')
    return f"""<template>
  <style>
    {FONTS}
    #root{{position:absolute;inset:0}}
    .br{{position:absolute;inset:0}}
    .br-in{{position:absolute;inset:0;background:{FUNDO};display:flex;flex-direction:column;justify-content:center;padding:0 110px;
      background-image:radial-gradient(rgba(243,239,231,.10) 2px,transparent 2px);background-size:44px 44px}}
    .br-rot{{font:500 30px JetBrains Mono,monospace;color:rgba(243,239,231,.6);letter-spacing:.08em;margin-bottom:30px}}
    .br-nome{{font:900 190px/0.98 Montserrat,sans-serif;color:{CREME};letter-spacing:-.02em;text-transform:uppercase}}
    .br-nome div{{overflow:visible}}
    .br-sub{{display:block;width:560px;height:18px;border-radius:6px;margin-top:40px;transform-origin:0 50%}}
  </style>
  <div id="root" data-composition-id="broll" data-width="{W}" data-height="{H}" data-hf-id="br-root">
    {chr(10).join('    ' + e for e in els).strip()}
  </div>
  <script>
    const tl = gsap.timeline({{paused: true}});
    {chr(10).join('    ' + j for j in js).strip()}
    window.__timelines["broll"] = tl;
  </script>
</template>
"""


if __name__ == "__main__":
    out, graded, cutout, audio = Path(sys.argv[1]), sys.argv[2], sys.argv[3], json.loads(Path(sys.argv[4]).read_text(encoding="utf-8"))
    (out / "compositions").mkdir(parents=True, exist_ok=True)
    (out / "index.html").write_text(index_html(graded, cutout, audio), encoding="utf-8")
    (out / "compositions" / "palavras.html").write_text(palavras_html(), encoding="utf-8")
    (out / "compositions" / "interface.html").write_text(interface_html(), encoding="utf-8")
    (out / "compositions" / "broll.html").write_text(broll_html(), encoding="utf-8")
    print(f"duração {DUR}s, {len(KW)} palavras-chave, {len(SFX)} efeitos -> {out}")
