---
name: short-evolutivo
description: Use when the user asks for a vertical 3D low-poly "survival challenge that evolves" short (PT-BR, soldier character, "se..." hook, MORTO failure stamps, word-by-word captions, pop SFX, no music), a video "no estilo do soldado", "short evolutivo", "desafio de sobrevivência", "se você...", "like the bamboo/fridge short", or hands over a Claude challenge prompt such as "me dá um desafio de sobrevivência pro meu Short 3D".
---

# Short 3D evolutivo — desafio de sobrevivência no estilo soldado low-poly

Formato medido em três vídeos de referência (dois Shorts + um making-of do próprio criador). A bíblia de estilo completa, com todos os números medidos, está em `estilo.md` — leia antes de produzir.

Referência é material de estudo privado: nunca publique os arquivos dos vídeos originais nem copie roteiro, personagem ou planos ao pé da letra. O formato é replicável; a história é sempre nova.

## A fórmula (todo vídeo do estilo)

1. A primeira palavra falada/legendada é **"SE"** — hipótese absurda de sobrevivência, em segunda pessoa ("se você...").
2. O herói tenta uma solução; a tentativa **falha de forma visível** (carimbo **MORTO** com caveira).
3. Cada falha gera uma **melhoria** — é o núcleo do formato. O prompt original do criador: *"Me dá um desafio de sobrevivência pro meu Short 3D e conta como uma evolução: cada vez que o buraco falha, ele fica melhor."*
4. **Números escalam** como prova (4 metros, 700 mil por ano, 84% menos, 1/1000 vezes, 1 metro).
5. Fecha com a solução que funciona (**SOBREVIVEU**), um twist curto e CTA "COMENTA".

Estrutura de beats: hipótese → tentativa → MORTO → correção → nova tentativa → MORTO/odds → ... → solução final → twist/CTA.

## Pipeline

### 1. Roteiro (Claude)
- Use o prompt canônico, trocando o tema: *"Me dá um desafio de sobrevivência [tema] pro meu Short 3D e conta como uma evolução: cada vez que [elemento] falha, ele fica melhor."*
- Peça: 8–10 beats, ~150 palavras para 50–60 s, segunda pessoa, e a marcação dos "gatilhos" (onde entra SFX a cada evento).
- Cada beat = 1 falha + 1 melhoria. Sem melhoria, o beat não entra.

### 2. Planos
- 45–55 planos para 50–65 s; corte médio de 1,0–1,3 s (45–57 cortes/min).
- Cada beat vira 3–6 planos: demonstração, reação, insert (top-down, cutaway de terreno, close no objeto).
- Corte sempre na palavra da narração.

### 3. Blender (low-poly)
- 3–4 cenários por vídeo, assets repetidos de propósito (árvores-bolha, tufos de grama, bambu cilíndrico, geladeira retrô).
- Soldado low-poly riggado: caminhar, deitar, levantar, segurar. Rato, cobra e props simples.
- Câmera virtual com dolly/truck/tilt/orbit — movimento suave, sem handheld. Sol CG + céu; noite com key única.
- Cutaway de terreno em camadas quando o tema enterra algo (terra + grama + objeto).

### 4. Voz e legendas
- Narração PT-BR em segunda pessoa; voz tende a TTS (medido 0,64 TTS contra 0,27 humana — a confirmar).
- Legendas palavra a palavra, fonte pixelada, terço inferior, sincronizadas à fala.
- Cores: branco padrão; amarelo para ênfase e números; verde para solução/ganho; vermelho para morte/perigo.

### 5. Embalagem e som
- Carimbo **MORTO** (badge caveira vermelha + texto) em cada falha; **SOBREVIVEU** + confete no fecho.
- Contadores de odds ("1/8", "1/64", "1/1000") e rótulos pequenos ("1 METRO").
- Callouts verdes animados, placas de madeira com fato, sublinhado vermelho de pincel.
- **Sem música.** SFX pop/ding em quase todo corte (37 efeitos em 64 s no vídeo medido), um por evento visual.

### 6. QA
- Abre com "SE"? Cada falha gera melhoria visível? Números na tela? MORTO antes do SOBREVIVEU?
- Legendas sincronizadas palavra a palavra? Pop em cada corte? Sem música?
- 9:16, 1080×1920, 30 fps? Fecho com twist + CTA?

## Armadilhas
- Não deixar o personagem "morrer" sem explicação visual: o MORTO precisa ser legível em 1 plano.
- A melhoria tem que aparecer na tela, não só na narração.
- Sem música: o pulso é o pop no corte; trilha quebra o formato.
- Reuso de assets é parte do estilo (e do custo baixo); não "melhorar" o cenário com detalhe novo a cada plano.
- Legenda sem timing por palavra vira legenda de frase e mata o formato.
