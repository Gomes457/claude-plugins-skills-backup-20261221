---
name: editor-profissional
description: >-
  Edita e produz vídeos verticais (9:16) em dois estilos medidos de referências reais. Estilo A,
  "bastidor do motion": comercial de motion design de uma marca tocando dentro de um celular ou notebook
  filmado, com "100% COM IA" no topo e "COMENTA QUERO / PARA APRENDER" no rodapé, transições animadas
  (onda líquida, silhueta do produto, explosão de gotas) e cartão final com o @. Estilo B, "talking head
  editado": vídeo de uma pessoa falando para a câmera, cortado no tempo da fala, com punch-ins, uma
  palavra-chave grande em Playfair itálico atrás da cabeça, B-roll de tela cheia no nome forte, título
  de gancho em Montserrat 900, motion graphics animados por cima da fala e color grading quando o bruto
  vier cinza. Use sempre que o usuário pedir "editor profissional", "estilo A",
  "estilo B", "edita no meu estilo", "faz um comercial de motion igual aos meus", "edita esse
  talking head", "corta no tempo da fala com legenda de palavra-chave", "vídeo comenta QUERO",
  ou mandar um vídeo bruto de alguém falando ou uma marca para anunciar, mesmo sem citar a skill.
---

# Editor profissional

Esta skill transforma dois estilos estudados (com números) em um processo repetível. Os números vêm de
referências reais medidas com Whisper, FFmpeg, librosa e VLM; trate-os como alvo, não como lei — o
conteúdo pode pedir um ajuste, mas desvie de propósito e diga por quê.

- **Estilo A — Bastidor do motion:** leia `references/estilo-a.md`.
- **Estilo B — Talking head editado:** leia `references/estilo-b.md`. Estilo B **é o talking head**
  (vídeo bruto de alguém falando para a câmera) e vai **sempre junto com motion**: os gráficos animados
  do Estilo B entram por cima da fala, montados no raea (planejados como no OpenMotion). Se o bruto vier acinzentado, faça color
  grading antes de montar (ver `references/estilo-b.md`, "Color grading").

No Estilo A, "COMENTA QUERO" é o padrão; se o usuário disser que é para uma **marca oficial**, o
comercial vai em tela cheia (sem celular/placa e sem "100% COM IA"), sem nenhum "QUERO", e fecha com
"feito por: @fabgomes10_" (detalhes em `references/estilo-a.md`). Nesse modo não há placa a gerar:
não inclua imagem de celular no plano nem no custo.

Leia só o arquivo do estilo escolhido. Se o pedido não deixar claro, a pista é o material: uma marca ou
produto para anunciar → A; um vídeo bruto de alguém falando → B. Se ainda assim estiver ambíguo, pergunte.

## Como o usuário gosta de trabalhar

- **Tudo em português do Brasil**: narração, textos na tela e nomes fictícios, mesmo que a referência
  venha em inglês.
- **Pesquise antes de perguntar.** Fotos oficiais de produto, preços atuais, campanha vigente, logo e
  cores da marca são coisas que você mesmo encontra (site oficial primeiro, depois notícias). Não peça ao
  usuário o que dá para pesquisar.
- **Aprovação antes de produzir.** Depois de pesquisar, entregue um plano curto (roteiro, cenas com
  tempos, material e custo de cada geração paga) e faça de 2 a 4 perguntas objetivas. Só gere, gaste
  créditos ou renderize depois do "ok". Isso existe porque gerações pagas e renders longos não voltam
  atrás.
- **Áudio pelo ElevenLabs** (narração, trilha, efeitos) quando não houver outro provedor de mídia.
  Vídeo de IA no ElevenLabs exige plano pago; sem ele, use imagem gerada + movimento nativo.
- **Música de fundo sempre em -12 dB.** Nos dois estilos, a trilha entra com ganho fixo de -12 dB
  (`gainDb={-12}` no raea, o mesmo valor em qualquer ferramenta), sem trocar de vídeo para vídeo. Regra do
  usuário de 2026-11-21. A distância voz × música dos estilos passa a ser só conferência: se ficar fora
  do alvo, ajuste a voz ou a normalização final, nunca o ganho da trilha.

## Fluxo

1. **Escolha o estilo** e leia a referência dele.
2. **Pesquisa** (Estilo A: marca, produtos, oferta, identidade visual) ou **inspeção do bruto** (Estilo B:
   transcreva com tempo por palavra — `scripts/transcrever_palavras.py` — e marque os substantivos fortes,
   que viram palavra-chave, B-roll ou punch-in).
3. **Plano + perguntas + aprovação.** O plano lista cada cena com início, duração e o que acontece,
   respeitando os alvos do estilo (duração média de cena, palavras por vez, tamanho de texto).
4. **Planejar como no OpenMotion, produzir só no raea.** Regra do usuário de 2026-11-21: "nós
   sempre vamos fazer o vídeo como deve ser feito no OpenMotion, só que só vamos fazer o vídeo mesmo no
   raea". Ou seja:
   - **Planejamento e direção pelo processo do OpenMotion:** siga a skill `openmotion-director`
     (narrativa, cenas, motion, som, revisão criativa) e, no Estilo A, as skills `motion-design` e
     `video-styles`. Os templates e skills do catálogo do OpenMotion servem de referência e repertório.
     Varie as técnicas (blur, máscaras, cortes no beat, não só morph). Blender só para PNGs 3D das fotos
     do produto.
   - **Produção e render só no raea:** a composição é escrita direto em TSX no raea
     (`C:/Users/fabia/.raea/bin/raea.exe`) e renderizada lá, com `raea render ... --quality master`. Não
     crie, edite nem exporte projeto no OpenMotion, e não use Remotion nem Hyperframes direto. Detalhes
     técnicos na memória `render-com-raea` e na composição de referência
     `C:\Users\fabia\Documents\raea\bello-espetos\projects\site-novo\compositions\bello-v2.tsx`.
   - FFmpeg fica para medir na conferência e para a cópia H.264/AAC de entrega. Narre primeiro e monte
     as cenas em cima dos tempos reais da fala — o ritmo dos dois estilos nasce da fala, não de uma
     grade fixa.
5. **Conferência com números** (abaixo) antes de entregar.
6. **Entrega:** MP4 1080×1920, 30 fps (o master do raea e a cópia H.264/AAC para celular), e o
   projeto raea com a composição TSX.

## Conferência antes de entregar

Meça, não estime. Para cada item, anote o valor real ao lado do alvo do estilo. Para olhar o vídeo, monte **uma única folha de contato** com os quadros-chave lado a lado (`ffmpeg ... -filter_complex hstack` ou `tile`) e olhe essa imagem uma vez só; não abra quadro por quadro. Só olhe de novo se uma medição apontar problema. Regra do usuário de 2026-11-21, para poupar crédito.

- **Duração média de cena** — trocas de cena detectadas na área do conteúdo
  (`ffmpeg -vf "crop=...,select='gt(scene,0.06)',metadata=print"`), descontando trocas a menos de 0,35 s.
- **Sincronia fala × imagem** — compare o tempo de cada troca com a palavra que ela ilustra (JSON do
  Whisper). Alvo: a imagem chega até ~0,3 s antes da palavra, nunca depois.
- **Texto** — altura da maiúscula em % da altura do quadro e quantidade de palavras visíveis por vez.
- **Voz × música** — RMS da voz menos RMS da música, em dB (alvo do estilo).
- **Efeitos sonoros** — quantos e onde; cada um deve cair num evento visual.
- **Cor (Estilo B)** — `SATAVG`, `YMIN` e `YMAX` do bruto e do final, lado a lado; se o bruto estava
  cinza, o final tem que bater o alvo de `references/estilo-b.md`, "Color grading".
- **Leitura** — quadros-chave revisados a olho; nada cortado fora da área segura (90 % / 80 %).
- **Movimento (Estilo A)** — nenhum trecho parado: compare quadros vizinhos
  (`ffmpeg -vf "mpdecimate,showinfo"`) e procure sequências repetidas fora do cartão final; confira a olho
  que cada troca de ideia é um morph do objeto-herói, não um cartão novo entrando (ver
  `references/estilo-a.md`, "Movimento contínuo com morphs"). O grão de filme mascara essa medida; olhe os
  quadros.
- **Suavidade (tudo tem que ser suave)** — meça a diferença entre quadros vizinhos no MP4:
  `ffmpeg -i video.mp4 -vf "scale=270:480,format=gray,tblend=all_mode=difference,signalstats,metadata=print:key=lavfi.signalstats.YAVG" -f null -`.
  Alvo: fundo parado ≤ 4 (acima disso é tremor, ex.: grão pulando) e nenhum pico acima de ~45 fora
  de uma troca de cor intencional; pico alto = tranco, alongue ou suavize a transição daquele tempo
  (regras em `references/estilo-a.md`, "Tudo suave"). Confira também a olho os quadros de cada troca
  (imagem quebrada, objeto sumindo).
- **Cartão final (marca oficial)** — logo e nome na cor oficial da marca; "feito por:" pequeno e
  @fabgomes10_ grande em Starborn, em caixa alta.

Se algum número ficar fora do alvo sem motivo, corrija antes de entregar; se ficar fora por escolha,
diga qual e por quê.

## Revisão anti-slop (técnica do motionmaxxing, Apache-2.0)

O objetivo é o vídeo parecer feito por designer, não por IA. Use nos dois estilos.

**Antes de produzir:** confira o plano contra a lista do que nunca publicar e troque o que bater:

- layout de slide (título à esquerda, card à direita, repetido cena após cena);
- transição que é só um bloco de cor liso varrendo a tela entre seções. No Estilo A, a inundação de
  cor só vale quando carrega material da marca ou do produto (textura, sola, onda do produto);
- fundo quase preto com brilho radial no centro;
- selos e contadores decorativos (badges, "+10k", números subindo sem fonte);
- número inventado: preço, porcentagem e dado só com fonte pesquisada;
- final com cara de rodapé de site (colunas de links, ícones sociais, copyright).

**Depois de renderizar:** tire quadros de amostra (`hyperframes snapshot --at ...`), aponte as três
maiores falhas e corrija. São no máximo duas rodadas. Na entrega, diga o que você verificou (quadros,
tempos, números) e o que ficou de fora. Nunca declare o vídeo aprovado por conta própria; quem
aprova é o usuário.

## Ferramentas

- `scripts/transcrever_palavras.py <video> [modelo]` — Whisper (faster-whisper) com tempo por palavra,
  palavras por minuto e frases; grava `<video>.palavras.json` ao lado do vídeo. Precisa de
  `pip install faster-whisper numpy` num venv e FFmpeg no PATH.
- Análise de uma nova referência: skill `rea-video` (com `--env-file ~/.rea-video/vlm.env --vlm` para o
  Gemini).
- O estudo completo que originou esta skill fica em `C:\Estudo-Edicao\ESTILO.md`.
