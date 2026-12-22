---
name: "cabecao-shorts"
description: "Cria shorts verticais de curiosidade no estilo \"boneco cabeção\": cenário com cara de 3D, bonecos 2D, narração e legenda palavra por palavra. Use quando pedirem um vídeo desses, um short faceless ou \"um vídeo igual o da cela rosa / dashcam\"."
---

# cabecao-shorts

Faz shorts de uns 60 segundos, em 9:16, no formato de dois vídeos de referência ("The Pink Prison Cell Experiment" e "Why Drivers Started Filming The Road"). O original foi feito com cenário 3D e bonecos animados no After Effects. Aqui ele é reproduzido por código: cenário em imagem estática, boneco desenhado em Python, câmera se aproximando devagar e legenda queimada no vídeo, tudo juntado com ffmpeg.

## Referências (medidas com o rea-video)

**Visual**
- 720x1280, 30 fps, de 60 a 65 segundos.
- Cenário com cara de jogo 3D estilizado e brilhante, com uma cor dominante por história (rosa chiclete na cela, azul e verde na rodovia). Profundidade de campo rasa e luz suave de frente.
- Bonecos: cabeça branca enorme e redonda, contorno preto grosso, olhos de bolinha, corpo de palito, camiseta lisa colorida (amarelo, verde, azul-marinho). Profissão só pelo acessório: quepe de guarda, chapéu de patrulheiro, crachá. Expressões exageradas: sorrisinho de canto, olhos arregalados, gota de suor.
- **A câmera nunca para**: 87-100% dos planos estão em movimento, com aproximação lenta de 5 a 10% e uma deriva lateral leve, inclusive durante a fala. O boneco faz parte da cena e acompanha o movimento da câmera; não fica colado por cima.
- **Contorno em tudo, mais grosso no boneco**: o cenário tem traço escuro fino nas bordas (cel-shading/toon shader: mesa, banco, grade, carro), e o boneco tem o contorno mais grosso da tela, que é o que faz ele saltar do fundo.
- De 11 a 17 cortes por minuto, com planos de 3 a 6 segundos e transição por dissolve curto.

**Texto**
- Legenda: uma palavra por vez, branca com contorno preto (cerca de 12% da altura da letra), no centro, a uns 66% da altura da tela, aparecendo e sumindo seco.
- Texto colorido torto, em amarelo ou azul, só pra detalhes-chave (código da tinta, placa, contador). Usar de 2 a 5 por vídeo, não mais.
- Detalhes dentro da cena com texto real: papel com a fórmula, carimbo "REC" de dashcam, calendário.

**Áudio**
- Narração em inglês, masculina e calma, com tom de conto, do começo ao fim. Sem música marcando o corte.

**Roteiro (a fórmula dos dois)**
1. **Gancho em 1 segundo:** abre já na ação estranha, sem introdução.
2. **Alguém descobre um truque** que funciona bem demais (a tinta rosa acalma os presos; o golpe do freio rende dinheiro).
3. **Escala:** o truque se espalha ou vira negócio ("em um ano, cadeias do país inteiro..."; "ele compra um carro melhor...").
4. **Um detalhe concreto e específico** que dá credibilidade (um número exato, o nome do tom, quantos minutos).
5. **Virada:** o truque vira contra o dono (o preso fica violento depois de 20 minutos; o carro da vítima tinha uma câmera).
6. **Revelação da origem de algo real**, na última frase ("e é assim que surgiu a dashcam").

São de 130 a 160 palavras, frases curtas, no presente e em terceira pessoa ("He picks...", "The guards are thrilled."). História real ou baseada em fato verificável: pesquise antes de afirmar, e marque como dramatização o que for inventado.

**Batidas dos dois originais** (só a estrutura, não copiar o texto):
- *Cela rosa:* cela pintada de um rosa exato → um cientista dá a fórmula e uma regra de tempo → o preso mais forte entra e sai sem força → as cadeias adotam → um guarda esquece um preso lá dentro → o efeito se inverte e o preso fica furioso.
- *Dashcam:* golpista freia do nada e finge lesão no pescoço → escolhe as vítimas a dedo → vira negócio → a seguradora desconfia → numa manhã de chuva, a vítima não reage e só aponta a câmera colada no para-brisa.

## Fluxo

1. **Tema e roteiro:** pega o tema (ou sugere 3 no formato "Why X started doing Y" / "The X experiment"), pesquisa os fatos e escreve o roteiro na fórmula acima. Mostra pra pessoa antes de gerar qualquer coisa paga.
2. **Divisão em cenas:** de 12 a 18 cenas, uma frase ou meia frase cada. Pra cada cena: `text`, `bg` (descrição do cenário) e `chars` (posição, camiseta, chapéu, expressão).
3. **Cenários:** gera uma imagem por cenário, de 9 a 12 no total (dá pra repetir entre cenas), com a ferramenta de imagem conectada (OpenArt, ElevenLabs). Prompt base: `stylized 3D cartoon game environment, cel-shaded with clean thin dark outlines on every object (toon shader), <lugar>, empty scene with no characters, glossy soft lighting, shallow depth of field, vibrant <cor dominante> palette, vertical 9:16, no text`. O contorno do cenário vem do prompt: filtro de borda por código em imagem gerada vira borrão (textura de folha e ruído de compressão), por isso não é feito no código. Os bonecos entram por código, então peça sempre cena **vazia**. Mostra o custo e confirma antes de gerar. Sem ferramenta de imagem, o renderizador usa um fundo liso de teste.
4. **Narração:** TTS com a ferramenta conectada (ElevenLabs `generate_speech`) e uma voz masculina calma. Confirma o custo antes. Salva como `voice.mp3`.
5. **Tempo:** `python3 timing.py draft.json voice.mp3 spec.json` espalha as palavras pela duração real do áudio.
6. **Prévia:** antes do render completo, extrai 2 ou 3 frames dos momentos mais cheios e olha com o Read (boneco tapando legenda, escala, contraste).
7. **Render:** `python3 render.py spec.json video.mp4`. Pra refazer uma cena só: `ONLY=3 python3 render.py spec.json video.mp4`.
8. Manda o mp4 com SendUserFile.

Escreve os dois scripts abaixo na pasta de trabalho na primeira vez. Ajuste o desenho do boneco em `draw_char` se a pessoa quiser outro visual. O padrão (`s` 1.7, `y` 0.97) deixa o boneco grande, ocupando a metade de baixo da tela, como nas referências.

### render.py

```python
#!/usr/bin/env python3
"""Render a 'cabeção' explainer short: background stills + code-drawn 2D characters
+ slow push-in + word-by-word captions. Usage: python3 render.py spec.json out.mp4
spec = {"size":[720,1280], "fps":30, "audio":"voice.mp3"(optional),
        "scenes":[{"bg":"bg1.png"|null, "dur":4.2, "zoom":[1.0,1.08], "pan":[dx,dy](optional),
                   "chars":[{"x":0.5,"y":0.78,"s":1.0,"shirt":"#f2c230","hat":"cop|cap|none",
                             "face":"smirk|happy|scared|angry|neutral","dx":0.0}],
                   "words":[[0.0,"He"],[0.3,"slams"],...]  # time relative to scene start
                  }]}"""
import json, math, os, subprocess, sys
from PIL import Image, ImageDraw, ImageFont

FONT = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
INK = (15, 15, 20)


def bg_image(path, W, H, i):
    if path and os.path.exists(path):
        im = Image.open(path).convert("RGB")
        r = max(W * 1.2 / im.width, H * 1.2 / im.height)
        return im.resize((int(im.width * r), int(im.height * r)), Image.LANCZOS)
    # fallback: simple room so the pipeline runs without generated art
    im = Image.new("RGB", (int(W * 1.2), int(H * 1.2)), (236, 120, 170) if i % 2 == 0 else (90, 140, 200))
    d = ImageDraw.Draw(im)
    d.rectangle([0, int(im.height * .7), im.width, im.height], fill=(200, 200, 205))
    return im


def draw_char(d, c, W, H, t, S=2):
    s = c.get("s", 1.7) * W / 720 * S
    x = (c.get("x", .5) + c.get("dx", 0) * t) * W * S
    y = c.get("y", .97) * H * S + math.sin(t * 6.0 + x) * 4 * s  # idle bob
    lw = max(3, int(7 * s))  # character outline: thicker than scene lines
    hr = 70 * s  # head radius
    hx, hy = x, y - 260 * s
    # legs + arms (stick)
    sway = math.sin(t * 3.0) * 12 * s
    for k in (-1, 1):
        d.line([(x + k * 18 * s, y - 120 * s), (x + k * 26 * s + sway * k * .3, y)], fill=INK, width=lw)
        d.line([(x + k * 45 * s, y - 175 * s), (x + k * 90 * s, y - 120 * s + sway * k)], fill=INK, width=lw)
    # torso (shirt)
    d.rounded_rectangle([x - 50 * s, y - 200 * s, x + 50 * s, y - 115 * s], radius=int(22 * s),
                        fill=c.get("shirt", "#f2c230"), outline=INK, width=lw)
    # head
    d.ellipse([hx - hr, hy - hr * 1.05, hx + hr, hy + hr * .95], fill=(246, 243, 238), outline=INK, width=lw)
    face = c.get("face", "neutral")
    blink = (t % 3.1) < 0.12
    ex, ey, er = 26 * s, hy - 8 * s, 9 * s
    for k in (-1, 1):
        cx = hx + k * ex
        if blink:
            d.line([(cx - er, ey), (cx + er, ey)], fill=INK, width=lw)
        elif face == "scared":
            d.ellipse([cx - er * 1.8, ey - er * 1.8, cx + er * 1.8, ey + er * 1.8], fill="white", outline=INK, width=lw)
            d.ellipse([cx - er * .6, ey - er * .6, cx + er * .6, ey + er * .6], fill=INK)
        elif face == "happy":
            d.arc([cx - er * 1.4, ey - er, cx + er * 1.4, ey + er * 1.4], 200, 340, fill=INK, width=lw)
        else:
            d.ellipse([cx - er, ey - er, cx + er, ey + er], fill=INK)
        if face in ("angry", "smirk"):  # brows
            tilt = 10 * s if face == "angry" else -6 * s * k
            d.line([(cx - 16 * s, ey - 22 * s - k * tilt), (cx + 16 * s, ey - 22 * s + k * tilt)], fill=INK, width=lw)
    my = hy + 35 * s
    if face == "happy":
        d.arc([hx - 28 * s, my - 22 * s, hx + 28 * s, my + 14 * s], 20, 160, fill=INK, width=lw)
    elif face == "scared":
        d.ellipse([hx - 12 * s, my - 8 * s, hx + 12 * s, my + 14 * s], fill=INK)
    elif face == "smirk":
        d.line([(hx - 18 * s, my), (hx + 22 * s, my - 8 * s)], fill=INK, width=lw)
    elif face == "angry":
        d.arc([hx - 24 * s, my - 4 * s, hx + 24 * s, my + 26 * s], 200, 340, fill=INK, width=lw)
    else:
        d.line([(hx - 16 * s, my), (hx + 16 * s, my)], fill=INK, width=lw)
    hat = c.get("hat", "none")
    if hat == "cop":
        d.chord([hx - hr * 1.02, hy - hr * 1.35, hx + hr * 1.02, hy - hr * .2], 180, 360, fill=(30, 40, 80), outline=INK, width=lw)
        d.rectangle([hx - hr * 1.1, hy - hr * .8, hx + hr * 1.1, hy - hr * .62], fill=(20, 25, 50), outline=INK, width=lw)
        d.ellipse([hx - 8 * s, hy - hr * 1.05, hx + 8 * s, hy - hr * .9], fill=(240, 200, 60))
    elif hat == "cap":
        d.chord([hx - hr, hy - hr * 1.25, hx + hr, hy - hr * .15], 180, 360, fill=(60, 60, 60), outline=INK, width=lw)


def draw_caption(im, word, W, H):
    if not word:
        return
    d = ImageDraw.Draw(im)
    size = int(H * 0.05)
    f = ImageFont.truetype(FONT, size)
    sw = max(2, int(size * 0.12))
    tw = d.textlength(word, font=f)
    d.text(((W - tw) / 2, H * 0.66), word, font=f, fill="white", stroke_width=sw, stroke_fill="black")


def current_word(words, t):
    w = None
    for ts, txt in words:
        if t >= ts:
            w = txt
    return w


def render_scene(sc, i, W, H, fps, path, S=2):
    bg = bg_image(sc.get("bg"), W, H, i)
    z0, z1 = sc.get("zoom", [1.0, 1.08])
    n = max(1, int(round(sc["dur"] * fps)))
    tmp = path[:-4] + ".part.mp4"
    p = subprocess.Popen(["ffmpeg", "-v", "error", "-y", "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", f"{W}x{H}",
                          "-r", str(fps), "-i", "-", "-c:v", "libx264", "-preset", "veryfast", "-crf", "18",
                          "-pix_fmt", "yuv420p", tmp], stdin=subprocess.PIPE)
    for f in range(n):
        t = f / fps
        z = z0 + (z1 - z0) * (f / max(1, n - 1))
        cw, ch = bg.width / z / 1.2 * 1.0, bg.height / z / 1.2
        u = f / max(1, n - 1)
        px, py = sc.get("pan", [(-1) ** i * 0.06, -0.03])  # camera never stops: push-in + drift
        cx = bg.width / 2 + px * (bg.width - cw) * (u - .5) + math.sin(t * 0.9 + i) * 3
        cy = bg.height / 2 + py * (bg.height - ch) * (u - .5) + math.cos(t * 0.7 + i) * 3
        # characters live in the scene: draw them into the background plate, then move the camera over both
        layer = Image.new("RGBA", (W * S, H * S), (0, 0, 0, 0))
        d = ImageDraw.Draw(layer)
        for c in sc.get("chars", []):
            draw_char(d, c, W, H, t, S)
        plate = bg.copy()
        small = layer.resize((W, H), Image.LANCZOS)
        plate.paste(small, ((bg.width - W) // 2, (bg.height - H) // 2), small)
        frame = plate.crop((int(cx - cw / 2), int(cy - ch / 2), int(cx + cw / 2), int(cy + ch / 2))).resize((W, H), Image.BICUBIC)
        draw_caption(frame, current_word(sc.get("words", []), t), W, H)
        p.stdin.write(frame.tobytes())
    p.stdin.close()
    if p.wait() != 0:
        sys.exit(f"ffmpeg failed on scene {i}")
    os.replace(tmp, path)


def main(spec_path, out):
    spec = json.load(open(spec_path))
    W, H = spec.get("size", [720, 1280])
    fps = spec.get("fps", 30)
    work = os.path.splitext(out)[0] + "_scenes"
    os.makedirs(work, exist_ok=True)
    only = os.environ.get("ONLY")  # e.g. ONLY=3 to re-render one scene
    files = []
    for i, sc in enumerate(spec["scenes"]):
        fp = os.path.join(work, f"s{i:03d}.mp4")
        if not only or str(i) in only.split(","):
            if only or not os.path.exists(fp):
                render_scene(sc, i, W, H, fps, fp)
        files.append(fp)
    lst = os.path.join(work, "list.txt")
    open(lst, "w").write("".join(f"file '{os.path.abspath(f)}'\n" for f in files))
    silent = os.path.join(work, "silent.mp4")
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-f", "concat", "-safe", "0", "-i", lst, "-c", "copy", silent], check=True)
    if spec.get("audio"):
        subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", silent, "-i", spec["audio"], "-map", "0:v", "-map", "1:a",
                        "-c:v", "copy", "-c:a", "aac", "-shortest", out], check=True)
    else:
        os.replace(silent, out)
    print(out)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
```

### timing.py

```python
#!/usr/bin/env python3
"""Spread a scene list's narration over the real audio length -> fills dur + words.
Usage: python3 timing.py draft.json voice.mp3 spec.json
draft = {"audio":"voice.mp3","scenes":[{"bg":...,"chars":[...],"text":"He slams the brakes."},...]}"""
import json, re, subprocess, sys
d = json.load(open(sys.argv[1])); audio = sys.argv[2]
total = float(subprocess.check_output(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", audio]))
wt = lambda w: len(w) + 2 + (6 if re.search(r"[.!?]$", w) else 3 if w.endswith(",") else 0)
scenes = d["scenes"]; allw = [[w for w in s["text"].split()] for s in scenes]
unit = total / sum(wt(w) for ws in allw for w in ws)
for s, ws in zip(scenes, allw):
    t, words = 0.0, []
    for w in ws:
        words.append([round(t, 2), w]); t += wt(w) * unit
    s["words"], s["dur"] = words, round(t, 3)
d["audio"] = audio
json.dump(d, open(sys.argv[3], "w"), indent=1, ensure_ascii=False)
print(f"{len(scenes)} scenes, {total:.1f}s")
```

## Cuidados

- É formato de referência, não cópia: história, roteiro e cenários próprios. Nada de reaproveitar o texto ou o frame dos vídeos originais.
- Não gera imagem nem voz paga sem a pessoa confirmar o custo.
- Fato histórico ou científico sem confirmação vira "dizem que" ou sai do roteiro: canal de curiosidade que inventa fato toma comentário de correção.