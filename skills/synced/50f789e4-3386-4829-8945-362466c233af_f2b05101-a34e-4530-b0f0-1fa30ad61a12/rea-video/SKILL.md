---
name: "rea-video"
description: "Desmonta um vídeo plano a plano com o rea-video (github.com/JuneYaooo/rea-video): diz se é real, IA, 3D, 2D ou código e puxa legendas, ritmo, som e um plano pra copiar. Use quando mandarem vídeo ou pedirem /rea-video."
---

# rea-video: desmontar como um vídeo foi feito

A ferramenta é o CLI open-source `rea-video`. Ele faz a parte que dá pra medir: cortes, legendas, estilo de texto, ritmo e separação de voz e música. Você entra como a VLM: olha os frames e corrige o que a estatística de pixel erra. Sem chave de API.

## 1. Instalar (a cada sessão nova)

```bash
mkdir -p ~/ext && cd ~/ext && git clone -q --depth 1 https://github.com/JuneYaooo/rea-video && cd rea-video
pip install -q -e ".[ocr]" --break-system-packages
pip uninstall -y -q opencv-python --break-system-packages
pip install -q --force-reinstall --no-deps "opencv-python-headless>=4.8,<5" --break-system-packages
rea-video --help
```

O fluxo oficial completo (em chinês) fica em `~/ext/rea-video/skills/rea-video/SKILL.md`, e as consultas em `references/` (taxonomy.md, review.md, audio.md). Leia só a parte que precisar.

## 2. Desmontar

Copia o vídeo pra pasta de trabalho e roda um processo por vídeo, em paralelo:

```bash
rea-video decompose video.mp4 -o out/NOME --lang en   # pt não é suportado: gera em en e responde em pt
rea-video summary out/NOME/breakdown.json
```

Na primeira vez ele baixa um modelo de uns 67 MB, e cada vídeo de uns 60 segundos leva de 3 a 4 minutos. Rode em primeiro plano com timeout longo, e se a pessoa interromper, confira com `pgrep -af decompose` o que morreu antes de rodar de novo.

## 3. Revisar olhando (obrigatório)

O resultado bruto erra muito em vídeo reenviado pelo YouTube ou TikTok: a compressão apaga o ruído do sensor, e animação vira "gravação real" com cerca de 40% de confiança. Então:

1. Abre `out/NOME/storyboard.jpg` com o Read e depois alguns `shots/shot_XXX.jpg` (quadros do começo, meio e fim de cada plano).
2. Classifica cada plano: `live_action`, `ai_video`, `cg_3d`, `anim_2d`, `code_render`, `screen_capture`, `still_motion` etc.
   - Fantasma ou sobreposição entre frames costuma ser só **dissolve** entre clipes, não deformação de IA. Só chama de IA se o objeto muda de forma dentro do mesmo plano, sem transição.
   - Texto perfeitamente legível dentro da cena (placas, papéis, carimbo de data) pesa contra vídeo de IA e a favor de 3D, After Effects ou código.
   - Boneco 2D chapado em cenário 3D estável: em geral é cena 3D (Blender, Three.js ou código) com personagem animado e composto no After Effects.
3. `rea-video review out/NOME`, depois preenche `review_answers.json` com `label_probs`, `evidence`, `description` e `cast.style` (por script, não à mão), e roda `rea-video apply-review out/NOME --by claude --lang en`.
4. Se a fusão ainda puxar pro rótulo errado, força com `rea-video correct out/NOME --shots 1,2,3 --label cg_3d --real no --note "motivo"`.
5. Se a pessoa disser como o vídeo foi feito ("ele usa Claude + After Effects"), confronta com os frames: se bater, corrige os relatórios. Seja honesto sobre o que o pixel prova e o que ele não prova.

## 4. Roteiro sem transcrição

O download do modelo de transcrição (Hugging Face) costuma ser bloqueado aqui. Quando o vídeo tem legenda palavra por palavra, reconstrói o roteiro pelo OCR:

```python
import json
t = json.load(open('out/NOME/packaging/timeline.json'))['text']
w = sorted([i for i in t if i['kind'] == 'label' and 0.55 < i['bbox'][1] < 0.8], key=lambda i: i['t0'])
print(' '.join(i['text'] for i in w))
```

Ajusta a faixa de `bbox[1]` (altura da legenda na tela) olhando o storyboard. Avisa que pode ter uma palavra ou outra torta.

## 5. Entregar

O `report.html` puxa as imagens de caminhos relativos e quebra no celular. Embute as imagens em base64 (troca cada `src="x.jpg"` por um data URI) e manda o HTML com SendUserFile.

Resposta curta, em português:
- Uma linha dizendo como foi feito
- A fórmula: gancho do primeiro segundo, estrutura do roteiro, cortes por minuto, estilo da legenda, áudio
- Com vários vídeos, o que eles têm em comum (geralmente é isso que a pessoa quer copiar)
- O que ficou sem confirmar

Não gera nada pago (`remake-run`) sem a pessoa confirmar antes.