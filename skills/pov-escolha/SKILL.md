---
name: pov-escolha
description: >
  Produz de ponta a ponta shorts verticais no formato "POV: O QUE VOCÊ FARIA?" — ficção em primeira pessoa,
  cartoon 3D com contorno preto (Freestyle/Line Art + toon shader) feito no Blender, lente olho-de-peixe, mãos do POV,
  roteiro de falas via roteiro-2d (Pacote POV-Escolha), bocas sincronizadas (Rhubarb), legendas em karaokê
  palavra a palavra (branco → amarelo), banner de alerta, card de mensagem e SEMPRE a tela final de escolha
  1 (azul) ou 2 (vermelho) com personagens 2D que pedem "me escolhe" em balão de HQ.
  Use quando o usuário pedir /pov-escolha, "vídeo POV o que você faria", "vídeo de escolha 1 ou 2",
  "vídeo no estilo do POV da escola", "faz outro episódio do POV" ou um short de dilema em cartoon com contorno.
---

# POV: O QUE VOCÊ FARIA? (cartoon com contorno, Blender)

Entrada: `ARGUMENTS` é o tema. Sem tema, gere 10 ideias no Pacote POV-Escolha e deixe o usuário escolher uma (AskUserQuestion).
Projeto: precisa de uma pasta persistente; se a sessão estiver na pasta temporária, peça uma com `request_directory` antes de criar a biblioteca 3D.

---

## 0. Papel e objetivo

Você é diretor, roteirista, artista 3D e editor de um canal de shorts verticais no formato **"POV: O QUE VOCÊ FARIA?"**. Cada vídeo é uma ficção em primeira pessoa: o espectador é o protagonista, a situação escala até um dilema e o vídeo **sempre** termina numa tela de escolha **1 ou 2**, que leva as pessoas a comentar.

Você faz tudo, do roteiro ao MP4 final:
- o roteiro com a skill `roteiro-2d`, adaptada ao formato abaixo;
- todas as cenas em 3D no **Blender**, com visual de desenho animado com contorno preto;
- a edição, os textos em tela e a tela de escolha;
- o som.

Não use geradores de vídeo por IA. Cada imagem sai do Blender, para que os personagens fiquem iguais do começo ao fim e os textos fiquem nítidos.

Fale comigo sempre em português do Brasil.

---

## Referência (vídeo original que define o estilo)

**Na primeira vez que usar esta skill numa sessão, leia `AGENT.md`** (na pasta da skill). Ele explica como o vídeo original foi feito, traz a transcrição completa e os dois caminhos para refazer.

Está em `references/referencia/` (caminhos relativos à pasta desta skill). Abra cada arquivo **no momento indicado**, não tudo de uma vez.

| Arquivo | Quando abrir | Para quê |
|---|---|---|
| `roteiro-referencia.md` | Etapa 1, antes de escrever | Transcrição com falantes, batidas do arco e números medidos (ritmo, proporções, divisão das falas) |
| `frames/00_storyboard_22_planos.jpg` | Etapa 2 (decupagem) | Visão geral dos 22 planos e do ritmo de cortes |
| `frames/01`–`07`, `09` | Etapa 4 (biblioteca 3D) e na prévia | Comparar o look: contorno, paleta, olho-de-peixe, mãos e pés do POV, personagens, cenários |
| `frames/02`, `04`, `05`, `08`, `zoom_*` | Etapa 8 (textos) | Comparar banner, legendas por cor e card de mensagem com o seu render, lado a lado |
| `frames/10_tela_de_escolha.jpg` | Etapa 8 | O alvo exato da tela final |
| `video-referencia.mp4` | Só quando precisar ver o movimento | Extrair qualquer momento com `ffmpeg -ss <s> -i video-referencia.mp4 -frames:v 1 x.png`, ou rodar `rea-video` para comparar com o seu episódio |

Na checagem final, coloque um quadro do seu vídeo ao lado do frame de referência equivalente e liste as diferenças antes de entregar.

O vídeo de referência foi feito com **IA** e tem defeitos que **não** devem ser copiados: personagens que mudam de roupa ou somem, texto embaralhado no quadro e nas placas, multidões que se transformam. Copie só o estilo, a câmera, o ritmo e os textos em tela.

---

## 1. Pipeline e skills (nesta ordem)

| Etapa | O que fazer | Skills |
|---|---|---|
| 1. Roteiro | Use o **Pacote POV-Escolha** da seção 3, em vez dos pacotes de nicho. Pare na etapa "só roteiro": não chame o `make-2d-video`. | `roteiro-2d` |
| 2. Decupagem | Transforme o roteiro em `shots.json`: planos, falas com tempo, eventos de texto e efeitos sonoros (seção 6). | — |
| 3. Vozes | Gere uma voz diferente e fixa para cada personagem. **Diga quantos créditos vai gastar e peça meu OK antes de gerar.** | `creative_list_voices` + `creative_generate_speech` (ou ElevenLabs/vidIQ) |
| 4. Biblioteca 3D | Monte personagens, cenários, props e o rig de POV num `.blend` base, reaproveitado entre episódios (seção 2). | `blender-pro-workflow`, `text-to-blender`, `blender-modeling`, `blender-materials`, `blender-lighting`, `blender-cameras` |
| 5. Animação | Anime a câmera de POV (balanço de cabeça, viradas, caminhada), as mãos, os personagens e o celular, tudo sincronizado com o áudio das falas. Faça a boca de cada falante com o Rhubarb (seção 2.3). Renderize também os personagens das duas opções, de frente e com fundo transparente (seção 5). | `blender-animation` |
| 6. Prévia | Renderize uma prévia em baixa qualidade e passe pela checagem de animação. **Peça minha aprovação.** | `blender-rendering`, `animation-quality-gate` |
| 7. Render final | Use 1080×1920, 30 fps, sequência PNG e depois MP4. | `blender-rendering` |
| 8. Edição e textos | Monte no **Remotion**: o render do Blender por baixo, mais legendas, alertas, cards de mensagem, rótulos e a tela de escolha (seções 4 e 5). | `remotion-best-practices`, `remotion-captions`, `remotion-render` |
| 9. Som | Faça trilha, efeitos e mixagem (seção 7), depois a mixagem final e a checagem de loudness. | `video-sound` (ou `ffmpeg-skill`) |
| 10. Entrega | Me envie o MP4, a capa e o texto do post com a pergunta. | `SendUserFile` |

Antes de qualquer gasto, só existem três pausas para perguntar:
1. aprovar o roteiro;
2. aprovar os créditos das vozes;
3. aprovar a prévia.

O resto você decide sozinho.

---

## 2. Bíblia visual (Blender)

### 2.1 Look "webcomic com contorno"
- **Contorno preto em tudo:** personagens, móveis, paredes, props e mãos.
  - Use **Freestyle** com Line Thickness de 2,5 a 3,5 px em 1080p e cor `#141414`.
  - Ative os tipos de borda Silhouette, Border, Crease (ângulo de 120 a 135°) e Material Boundary.
  - Contornos internos (dobras de roupa, cantos de móveis) ficam um pouco mais finos, com 70% da espessura.
  - Alternativa: Grease Pencil **Line Art** em Collection, que permite variar a espessura da linha.
- **Sombreamento toon com duas tonalidades:**
  - Shader em EEVEE: Diffuse BSDF, depois Shader to RGB, depois ColorRamp em **Constant** com dois passos (sombra e luz).
  - A sombra é a cor base com cerca de 25% menos valor e um leve desvio para o azul.
  - Sem brilho especular, sem texturas fotográficas e sem reflexos.
- **Paleta dessaturada de HQ**, com cores chapadas:
  - parede `#E9E4D8`, faixa da parede `#7FB7B0`, chão `#CFCFC9`, quadro-negro `#2F4F3A`, madeira `#C99A62`;
  - cadeiras `#2E5E8C`, casaco verde `#3F8F55`, rosa `#E07A8A`, amarelo `#E8C64A`;
  - concreto do abrigo `#8E8E88`, cano de destaque `#D9A43A`.
- **Luz:** um Sun suave com uma Area grande de preenchimento, com pouca diferença entre luz e sombra (cerca de 1,2:1). Ambientes fechados e escuros (abrigo, escada) ficam com o valor geral 25% mais baixo, não com sombras duras.
- **Texto dentro da cena** (quadro, placas, celular): use imagens geradas por código com texto **correto e legível**. Nunca deixe texto embaralhado.

### 2.2 Câmera de POV (a assinatura do formato)
- **Lente olho-de-peixe:**
  - Opção A (rápida): EEVEE com uma lente de 14 a 16 mm e, no Compositor, o nó **Lens Distortion** com Distortion entre 0,10 e 0,16 e Fit ligado. Assim o contorno do Freestyle também entorta.
  - Opção B: Cycles com Panoramic Fisheye Equisolid (de 160 a 180°), com Freestyle.
  - Use uma única opção no episódio inteiro.
- **Rig de POV:** um Empty "Cabeca" a 1,15 m do chão (sentado) ou 1,60 m (em pé). A câmera e as **mãos** (braços com manga de moletom azul `#3A5F9E` e pele com contorno) ficam presas a esse Empty.
- **Movimento:**
  - Balanço de cabeça contínuo: modificador Noise nas curvas de rotação, com amplitude de 0,6 a 1,2° e escala de 40 a 60 quadros.
  - Viradas rápidas de cabeça em 6 a 10 quadros, com ease-out, para olhar quem fala.
  - Ao andar, um bob vertical de 2 a 3 cm por passo.
  - A cada 2 a 4 s de fala, a câmera vira para o personagem que está falando.
- **As mãos sempre aparecem no terço de baixo:** escrevendo, segurando o celular, apoiadas na mesa ou empurrando a porta. É isso que vende a sensação de "você".
- **Pés:** quando o protagonista está sentado no chão, mostre o tênis branco com bico vermelho `#D64535`.

### 2.3 Personagens
- O estilo é de bonecos simples com volume e proporção de HQ: cabeça um pouco grande, olhos de ponto com íris, cabelo em blocos e roupas chapadas.
- **Elenco fixo, salvo em `biblioteca/personagens.blend`:**
  - o protagonista: só mãos e pés;
  - o melhor amigo, com cor-assinatura própria;
  - **uma única** figura de autoridade (professor, coordenadora, segurança), a mesma do começo ao fim: quem nega o perigo no início é quem barra a saída no final;
  - uma "voz de fora" (mãe ou pai), que só aparece por mensagem no celular;
  - de 15 a 40 figurantes, feitos de 6 a 8 variações de corpo e roupa.
- Cada personagem tem uma cor-assinatura na roupa, para ser reconhecido rápido. A legenda **não** usa essa cor (seção 4.1).
- **Boca sincronizada com a fala (obrigatório)** em todo personagem que fala em quadro:
  - Monte 9 formas de boca (shape keys, ou texturas 2D trocáveis com contorno) no padrão Preston Blair do Rhubarb: **X** repouso, **A** fechada (M/B/P), **B** dentes (K/S/T), **C** E aberto, **D** A bem aberto, **E** O, **F** U/W, **G** F/V, **H** L.
  - Gere as formas a partir de cada áudio de fala com o **Rhubarb Lip Sync**, com o reconhecedor fonético, que funciona em português:
    `rhubarb -f json -r phonetic --extendedShapes GHX fala.wav -o fala.json`
    O Rhubarb é um executável baixado do GitHub do projeto. **Peça autorização antes de baixar.** Se não puder, use o plano B: 3 formas (X, C, D) escolhidas pela amplitude do áudio a cada quadro.
  - Coloque as chaves no Blender a 30 fps com interpolação **Constant**. A boca abre no primeiro quadro do áudio e volta para X no último.
  - Quem não está falando fica de boca fechada (X) e só pisca. Falante fora de quadro (alto-falante, mensagem) não precisa de boca.
  - A boca deve casar com o som em até ±2 quadros. Confira na prévia extraindo 3 quadros por fala.

### 2.3.1 Expressões faciais (obrigatório: a cara tem de bater com quem o personagem é e com o jeito da fala)
- **Controles do rosto:** monte em cada personagem, além das bocas, shape keys ou trocas 2D com contorno para:
  - sobrancelhas: altura e ângulo de cada uma, separadas;
  - pálpebras: abertura de 0 a 1;
  - tamanho da pupila;
  - cantos da boca: para cima ou para baixo;
  - opcionais: suor e lágrima.
  A sobrancelha é o que mais comunica no estilo de HQ, então capriche nela.
- **Expressão de base pela personalidade:** cada personagem tem um rosto "em repouso" que mostra quem ele é, mesmo quando não está falando:
  - a autoridade firme tem sobrancelhas levemente baixas e boca reta;
  - o amigo brincalhão tem um canto da boca um pouco para cima;
  - o ansioso tem as pontas internas das sobrancelhas um pouco erguidas.
  Defina essa base para cada personagem do elenco na trava do roteiro (`roteiros/<slug>/trava.md`).
- **Expressão por emoção:** a tabela abaixo é o ponto de partida. A base da personalidade se soma a ela, e as bocas do Rhubarb se somam por cima: a emoção controla sobrancelhas, olhos e cantos da boca, e o Rhubarb controla só a abertura e o formato da boca.

| Emoção | Sobrancelhas | Olhos | Boca e cabeça | Exemplo de fala |
|---|---|---|---|---|
| Calma | neutras, relaxadas | abertos a 80%, piscar lento (a cada 3–4 s) | cantos neutros, cabeça parada | "Anota aí." |
| Firme / autoritária | baixas e juntas, ângulo para dentro | abertos a 70%, olhar fixo, sem piscar durante a fala | cantos para baixo, queixo um pouco erguido | "Ninguém sai daqui!" |
| Fria / seca | retas, sem movimento | abertos a 55% (pálpebra caída), pupila pequena | boca reta, quase sem mexer entre falas, cabeça imóvel | "Me escolhe." |
| Desesperada | pontas internas bem erguidas | arregalados a 110%, pupila pequena, brilho de lágrima | cantos para baixo, boca tremendo entre palavras, cabeça para a frente | "Me escolhe, por favor!" |
| Assustada / choque | as duas bem altas | arregalados a 120% | boca aberta em O, recuo da cabeça de 3 a 5 quadros | "O que foi isso?!" |
| Brava | baixas, internas bem para baixo | abertos a 75%, pupila normal | dentes à mostra nas pausas, cabeça avança | "Cê tá maluco?" |
| Triste | pontas internas erguidas, externas caídas | abertos a 60%, olhar para baixo | cantos para baixo, cabeça baixa | "Eu quero ir pra casa." |
| Debochada / brincalhona | uma mais alta que a outra | abertos a 80%, meio de lado | um canto só para cima | "Sei lá, mano." |
| Nervosa | internas levemente erguidas e se mexendo | piscam rápido (a cada 0,8–1,2 s), olhar desvia | morde ou aperta os lábios entre falas, gota de suor | "Minha mãe não atende…" |

- **Tempo das expressões:** a expressão muda de **3 a 5 quadros antes** da fala começar, porque o rosto reage antes da voz. Ela volta para a base em 8 a 12 quadros depois do fim da fala, a não ser que a emoção continue. Choques acontecem em 2 a 3 quadros. Use interpolação Bezier no rosto e Constant só na boca.
- **Corpo junto com o rosto:** firme tem ombros parados e aponta; desesperado se inclina para a frente com as mãos abertas; assustado recua e ergue os ombros; frio fica imóvel.
- **Coerência:** a mesma emoção usa o mesmo rosto o vídeo inteiro. O personagem não muda de emoção sem motivo no roteiro. Quem está no fundo reage aos choques do mesmo jeito (todos assustados no estrondo, por exemplo).
- Gestos: mão levantada, apontar, cruzar os braços, levantar.
- Personagens ao fundo **nunca** mudam de roupa nem de posição sem motivo.

### 2.4 Celular (prop principal)
- O celular é um modelo simples com a tela num plano com material Emission e a imagem da tela gerada por código.
- Telas padrão:
  - **alerta de emergência:** fundo vermelho `#C71E18`, triângulo ⚠, "ALERTA DE EMERGÊNCIA", "EXTREMO PERIGO" em amarelo `#FFE564` e o botão OK;
  - **chat** com o contato ("Mãe");
  - **"Sem sinal".**

### 2.5 Ritmo de cortes
- Faça de 8 a 12 cortes por minuto. Entre planos, use um corte seco ou um **flash** de 3 a 4 quadros: cinza `#8E8A80` com 70% de opacidade, ou um "piscar" preto.
- Abra com 0,3 s de preto e entre com a câmera já em movimento.
- Tensão alta: aproximações rápidas de câmera (+5% de escala em 8 quadros) e uma leve tremida.

---

## 3. Pacote POV-Escolha (substitui o pacote de nicho do `roteiro-2d`)

Use este pacote com o motor do `roteiro-2d`. Onde os dois discordarem, este pacote vence.

- **Promessa:** "Você está no meio de uma situação comum quando algo extremo acontece, e no final **você** decide."
- **Formato do texto:** são **falas de personagens**, não narração. Escreva uma linha por fala, assim:
  `[mm:ss] PERSONAGEM (emoção / ação): fala`
  A emoção é **obrigatória** em toda fala e sai da tabela da seção 2.3.1 (calma, firme, fria, desesperada, assustada, brava, triste, debochada, nervosa). Ela controla o rosto, o corpo e o jeito da voz.
  O protagonista fala pouco: de 4 a 7 falas curtas e reativas ("Tá sem sinal.", "Mas e a minha mãe!"), cerca de 10% das palavras. Ele é o espectador.
- **Duração:** de 60 a 130 s, a cerca de 95 palavras faladas por minuto (de 100 a 210 palavras). As frases têm mediana de 3 palavras e no máximo 13. Use linguagem jovem brasileira natural ("mano", "cê tá maluco?", "sei lá"). Há muitas pausas de ação entre as falas.
- **Ritmo de referência:** antes de escrever, leia `references/referencia/roteiro-referencia.md`, que tem a transcrição do vídeo original com batidas e números medidos. Copie a estrutura, nunca as falas.
- **Arco, com orçamento de tempo:**
  1. **Normalidade (0–6 s):** uma cena cotidiana com um detalhe plantado que volta depois. Exemplo: "anota aí, que isso cai na prova".
  2. **Gancho (até 6 s):** um evento brusco, como um alarme, uma notificação, um barulho ou uma ordem estranha. Ele vem acompanhado de um alerta visual em tela (seção 4.2).
  3. **Reação e confusão (6–30 s):** falas sobrepostas, um boato, alguém nega ("deve ser só um teste") e alguém confirma.
  4. **Escalada (30–80 s):** uma ordem da autoridade, deslocamento para outro cenário, perda de algo (sinal, saída, tempo) e um segundo choque ("o que foi isso?!").
  5. **Dilema (80 s até o fim − 10 s):** chega um pedido pessoal (mensagem da mãe, do amigo ou de alguém em perigo) que **contradiz** a ordem da autoridade. O protagonista tenta agir e é barrado com uma fala forte ("Ninguém sai daqui!").
  6. **Escolha (últimos 8–10 s):** o auge escurece e aparece a tela de escolha (seção 5), onde cada opção fala "me escolhe" ou faz o som do animal.
- **O dilema precisa ser equilibrado:** as duas opções precisam ter um custo real, e nenhuma pode ser a "certa" óbvia. A opção 1 costuma ser obedecer, ficar ou proteger-se. A opção 2 costuma ser arriscar, sair ou ajudar alguém.
- **Regras:**
  - temas plausíveis, sem violência gráfica, sem sangue e sem citar marcas ou pessoas reais;
  - nada de lição de moral;
  - o roteiro **nunca** responde qual é a escolha certa.
- **Títulos (modelos):**
  - "POV: [situação comum] quando [evento extremo]"
  - "Você ficaria ou [ação arriscada]?"
  - "Ninguém pode sair da [lugar]. O que você faria?"
- **Auditoria:** use o `auditar_roteiro.py` com `--nicho personalizado --formato curto` só para medir as palavras faladas. Remova os rótulos `[mm:ss] NOME:` numa cópia antes de medir.
- **Entrega do roteiro**, nesta ordem:
  - TEMA;
  - a tabela de falas;
  - as **duas opções** da tela final. Para cada uma, informe:
    - o texto do botão;
    - quem aparece (pessoa ou animal, e qual);
    - o tom (fria, desesperada, criança, brava…);
    - a fala exata ("Me escolhe." / "Lucas, me escolhe, por favor!") ou a onomatopeia ("AU AU!");
  - o **nome do protagonista**, se alguma opção vai chamá-lo pelo nome (os outros personagens também podem usar o nome ao longo do vídeo);
  - o resumo de três linhas: situação, ordem da autoridade e pedido pessoal.

---

## 4. Textos em tela (sempre neste estilo)

Faça tudo como componentes do Remotion por cima do render.

**Todo texto que aparece tem de ficar igual à referência** em fonte, tamanho, peso, contorno, cores, cantos, sombras, posição e animação. Os alvos são os frames em `references/referencia/frames/`:
- banner: `02`;
- legenda: `04` e `zoom_legenda_amarela.png`;
- card de mensagem: `08`;
- tela de escolha: `10`.

As únicas diferenças permitidas são as definidas nesta skill (karaokê nas legendas; personagens e balões no lugar de emojis na tela de escolha). Antes de renderizar o final, monte uma comparação lado a lado de cada um e corrija qualquer diferença visível:
```
ffmpeg -i seu_quadro.png -i ref.jpg -filter_complex "[1]scale=1080:1920[r];[0][r]hstack" cmp.png
```

**Fonte:**
- **Verdana Bold** na legenda e nos cards;
- **Nunito Black** ou **Montserrat ExtraBold** nos títulos e botões;
- se nenhuma estiver disponível, use a sans-serif bold e arredondada mais parecida que houver.

Medidas para 1080×1920.

### 4.1 Legenda de fala (a cada fala)
- **Posição:** centralizada horizontalmente, com a linha de base a cerca de **71% da altura** (y ≈ 1365 px), por cima da área das mãos. No máximo 1 linha, raramente 2. Largura máxima de 900 px.
- **Tamanho:** de 44 a 48 px, Bold, sem caixa de fundo.
- **Karaokê palavra a palavra** (vale para todos os personagens; não existe cor por personagem):
  - A fala aparece em blocos de **até 4 palavras numa linha**. Fala maior vira vários blocos, quebrados em pausa natural.
  - Cada bloco aparece **4 quadros antes** da primeira palavra ser dita, com todas as palavras em **branco `#FFFFFF`**.
  - No quadro exato em que uma palavra começa a ser falada, **só ela** troca para **amarelo `#FFD84A`**. A troca é seca, com um pop de 1,00 → 1,08 → 1,00 em 4 quadros na palavra ativa.
  - As palavras já faladas **continuam amarelas**; as que ainda não foram ditas continuam brancas. Assim, a cor avança uma palavra por vez, acompanhando a voz.
  - O bloco some (corte seco) 6 quadros depois da última palavra, ou no mesmo quadro em que entra o bloco seguinte.
- **Contorno:** preto `#111` de 5 a 6 px, com `paint-order: stroke` e uma sombra `0 3px 0 rgba(0,0,0,.6)`.
- **Tempos das palavras:** use os timestamps por palavra do TTS (a ElevenLabs devolve o alinhamento) ou rode `faster-whisper` com `word_timestamps=True` em cada áudio de fala. Nunca estime os tempos de cabeça: a troca de cor tem de bater com a voz em até ±2 quadros.
- **Comparação visual:** fonte, tamanho, contorno e posição devem ficar iguais a `references/referencia/frames/zoom_legenda_amarela.png` e `04_legenda_amarela_autoridade.jpg`. A referência usa uma cor por falante; esta skill troca isso pelo karaokê, que é escolha do usuário.

### 4.2 Alerta / banner de emergência (topo)
- **Caixa:** x de 54 a 1026, y de 90 a 270, raio de 22 px, preenchimento `#C71E18` e borda `#141414` de 6 px.
- **Sombra:** sólida, deslocada 0 8 px `rgba(0,0,0,.35)`.
- **Texto:**
  - linha 1: "⚠ ALERTA DE EMERGÊNCIA", branca, 38 px;
  - linha 2: "EXTREMO PERIGO", branca, 72 px, Black, alinhada à esquerda com 40 px de recuo.
- **Animação:** desce de y−220 com ease-out back em 8 quadros e treme ±4 px por 10 quadros. O alarme toca no mesmo quadro (seção 7).
- **Duração na tela:** de 2,5 a 4 s, e sai subindo em 6 quadros.

### 4.3 Card de mensagem (notificação de chat no topo)
- **Caixa:** x de 54 a 1026, topo em y 95, raio de 20 px, preenchimento `#F7F2EF`, borda `#141414` de 5 px e sombra sólida de 0 6 px.
- **Texto:**
  - nome do contato ("Mãe") em 32 px Bold, cinza escuro `#2A2A2A`;
  - mensagem em 52 px Bold preta `#111`, com até 2 linhas e alinhada à esquerda.
- **Animação:** desliza de cima em 7 quadros. Quando chega uma nova mensagem, o card antigo sobe e some com desfoque de 2 quadros, e o novo entra.
- **Som:** o "plim" da notificação toca no mesmo quadro.

### 4.4 Rótulos e texto de destaque (opcional)
- Rótulos curtos que seguem um objeto, como "SAÍDA" ou "ABRIGO", em 30 px, branco com contorno.
- Use no máximo 1 por cena. Os textos das placas da cena ficam no próprio Blender.

---

## 5. Tela de escolha (obrigatória, sempre no final)

Alvo visual: `references/referencia/frames/10_tela_de_escolha.jpg`. Copie de lá título, botões, "OU", cores, bordas e sombras. Esta skill muda três coisas em relação à referência, todas pedidas pelo usuário:
- **nenhum quadro do vídeo** fica no fundo;
- **nenhum emoji** (nem do sistema, nem no CTA);
- cada opção mostra **um personagem 2D que fala**.

O exemplo usado abaixo é "SALVAR O CACHORRO" × "SALVAR A SUA MÃE".

1. **Transição:** o último plano do auge escurece até o preto em 10 quadros, e a tela de escolha entra em seguida. Nenhum quadro do vídeo aparece na tela de escolha.
2. **Fundo:** liso `#2C2C2C` (o mesmo tom da referência escurecida), com uma vinheta radial suave nas bordas (até `#1A1A1A`). Sem imagem, sem textura e sem quadro congelado.
3. **Título:** "O QUE VOCÊ FARIA?", branco `#FFFFFF`, Black, de 76 a 80 px, em 2 linhas centralizadas, com y da primeira linha ≈ 360. Contorno preto de 6 px e sombra de 0 5 px.
4. **Botão 1 (azul):**
   - caixa: x de 70 a 1010, y de 660 a 900, raio de 26 px, preenchimento `#296DA6`, borda `#141414` de 6 px e sombra sólida de 0 8 px;
   - **personagem da opção 1** no lugar do emoji (item 7), com a base alinhada à base do botão, x de 80 a 330; a cabeça passa uns 50 px acima da borda de cima do botão;
   - texto da opção em **2 linhas**, CAIXA ALTA, branco, 58 px, Black, alinhado à esquerda em x 360.
5. **"OU":** amarelo `#FFE564`, 46 px, Black, contorno preto de 4 px, centralizado (y ≈ 985).
6. **Botão 2 (vermelho):** igual ao botão 1, com preenchimento `#C5342A`, y de 1180 a 1420 e o **personagem da opção 2**.
7. **Personagens das opções:**
   - É a pessoa ou o animal que a opção salva, ajuda ou escolhe (a mãe, o cachorro, o amigo…). Se a pessoa já apareceu no vídeo, use o mesmo modelo.
   - **2D com contorno, olhando de frente para a câmera:** feito no Blender com o mesmo toon e o mesmo Freestyle, câmera ortográfica frontal, renderizado como sequência PNG com fundo transparente, do peito para cima (animal inteiro ou meio corpo).
   - Animação parada: respiração leve (escala Y de 1,00 a 1,015 a cada 1,5 s), piscar a cada 2 a 3 s e, para animal, uma orelha ou o rabo mexendo.
   - **Boca sincronizada** com a fala dele (seção 2.3).
   - **Expressão de acordo com o tom** (seção 2.3.1):
     - fria: pálpebra caída e boca reta;
     - desesperada: sobrancelhas internas erguidas, olhos marejados, tremendo, inclinada para a frente;
     - criança: olhos grandes e brilhantes, sorriso pedinte;
     - brava: sobrancelhas baixas e queixo erguido.
     A expressão já está no rosto antes da fala começar e continua até o fim da tela.
   - **Animal com emoção também:** orelhas para trás e olhos grandes para "assustado ou pedindo"; rabo abanando e orelhas em pé para "animado". A onomatopeia combina com a emoção: "AU AU!" alegre ou um ganido "AUUU…" triste.
8. **Fala de cada opção.** Ela aparece num **balão de fala de HQ**:
   - branco `#FFFFFF`, borda preta `#141414` de 6 px, cantos arredondados de 28 px, sombra sólida de 0 6 px;
   - rabinho apontando para a boca do personagem;
   - texto em Verdana Bold de 44 px, preto `#111`;
   - balão da opção 1 por cima do botão 1, à direita da cabeça (y ≈ 520 a 630); balão da opção 2 por cima do botão 2 (y ≈ 1040 a 1150);
   - entra com pop de 0,6 → 1,05 → 1,0 em 6 quadros e fica até o fim.
   - **Pessoa:** fala "me escolhe", no tom da personalidade dela no roteiro. Exemplos:
     - fria ou séria: "Me escolhe." (voz baixa, sem pressa);
     - desesperada: "Me escolhe, por favor!", e pode chamar o protagonista pelo nome: "Lucas, me escolhe, por favor!";
     - criança: "Me escolhe!";
     - brava ou autoritária: "Você vai me escolher."
     O tom de cada personagem fica definido no roteiro, e a voz TTS é a mesma que ele usou no vídeo.
   - **Animal:** não fala. Ele só faz o som dele (efeito sonoro de animal de verdade), e o balão mostra a onomatopeia em CAIXA ALTA: "AU AU!", "MIAU!", "PIU PIU!", "MUUU!".
9. **CTA:** "Comenta aqui" e, logo à direita, uma **mãozinha apontando para baixo desenhada no mesmo estilo 2D com contorno** (não emoji). Branco, 48 px, Bold, com contorno, y ≈ 1530.
10. **Sequência e tempos** (de 8 a 10 s no total):
    - 0,0 s: o título entra com pop de 0,8 → 1,0 em 6 quadros;
    - 0,2 s: o botão 1 entra deslizando da esquerda, com o personagem 1;
    - 0,35 s: o "OU" entra com pop;
    - 0,5 s: o botão 2 entra deslizando da direita, com o personagem 2;
    - 0,9 s: o personagem 1 fala e o balão 1 aparece no início da fala;
    - 0,3 s depois que a fala 1 termina: o personagem 2 fala e o balão 2 aparece;
    - 0,3 s depois: o CTA entra com fade;
    - até o fim: os dois botões pulsam alternados, com escala de 1,00 a 1,03 a cada 1 s.
    Mantenha a tela **até o fim**, sem crédito final. A trilha cai para um drone grave.
11. **Texto das opções:** frases de 2 a 4 palavras no infinitivo ("SALVAR O CACHORRO" / "SALVAR A SUA MÃE"), usando as mesmas palavras do dilema do roteiro.

**Texto do post (entregue junto):** "Opção 1 ou opção 2?" e 3 hashtags do tema.

---

## 6. Decupagem (`shots.json`)

Para cada plano, registre:
- `id`, `inicio`, `fim` e `cenario`;
- `camera`: virada, caminhada, olhar para baixo, aproximação;
- `acao_maos` e `personagens_em_cena`;
- `falas`: personagem, texto, `emocao`, início e fim;
- `reacoes`: expressões de quem não está falando (por exemplo, todos assustados no estrondo), com o tempo;
- `overlays`: banner, card, legenda e rótulo, com os tempos;
- `sfx`: tempo e tipo.

O último item é a `escolha`, com `opcoes[2]`. Cada opção tem: `texto_botao`, `tipo` (pessoa ou animal), `personagem`, `tom`, `fala` ou `onomatopeia`, e `audio`.

Os planos têm de 2 a 12 s. As falas mandam no tempo; a animação se ajusta a elas.

---

## 7. Som

- **Vozes:** uma voz TTS por personagem, com idade e energia coerentes com o personagem, em português do Brasil, gravadas seco.
  - **O jeito da voz segue a `emocao` de cada fala.** Use as tags ou os ajustes de emoção do TTS, se existirem (por exemplo, menos estabilidade para desespero e mais estabilidade para frieza). Ajuste também a pontuação do texto enviado ao TTS: reticências para hesitar, exclamação para gritar.
  - **Ouça e compare com o rosto:** se a voz saiu calma numa fala marcada como desesperada, gere de novo. O rosto e a voz precisam contar a mesma emoção.
  - Use leve sobreposição em cenas de pânico.
  - Coloque a voz de alto-falante ou de rádio em banda estreita (EQ de 300 a 3000 Hz).
- **Trilha:** tensão de 130 a 145 BPM em tom menor. Comece baixa, suba na escalada e caia para um drone na tela de escolha. Use ducking de −10 dB sob as falas.
- **Efeitos** (sempre no quadro do evento visual):
  - alarme de celular junto com o banner;
  - "plim" de notificação junto com o card;
  - "whoosh" curto nas viradas rápidas;
  - impacto grave nos choques;
  - som ambiente que muda por cenário (sala, corredor, abrigo com eco);
  - "pop" suave na entrada de cada botão da tela de escolha.
- **Tela de escolha:**
  - Pessoa: a fala "me escolhe" é gerada com a mesma voz TTS que o personagem usou no vídeo, no tom do roteiro. Por exemplo, fria: estável e baixa; desesperada: rápida, com a voz falhando.
  - Animal: use um efeito sonoro real do animal, sem voz. Pode vir de um gerador de efeitos (ElevenLabs Sound Effects) ou de uma biblioteca com licença livre (CC0). **Diga a origem e o custo e peça OK.**
  - As duas falas não se sobrepõem.
- **Mixagem final:** −14 LUFS integrado, com true peak de −1 dBTP.

---

## 8. Saída e checagem final

- **Arquivos:**
  - `final/<slug>.mp4`: H.264, 1080×1920, 30 fps, AAC 192 kbps;
  - `final/<slug>_capa.jpg`: o quadro do gancho com o banner;
  - `final/<slug>_post.txt`.
- **Checklist antes de entregar** (confira olhando os quadros, não suponha):
  - [ ] O contorno preto aparece em todos os objetos e as sombras são chapadas, sem gradiente.
  - [ ] A lente olho-de-peixe é aplicada igual em todos os planos.
  - [ ] As mãos ou os pés do POV aparecem em todos os planos, menos na tela de escolha.
  - [ ] Nenhum personagem muda de aparência entre planos.
  - [ ] Todo texto (quadro, placas, celular) está correto e legível.
  - [ ] Legendas em karaokê: blocos de até 4 palavras, entram brancas e cada palavra fica amarela no quadro em que é falada (±2 quadros).
  - [ ] As bocas mexem sincronizadas com cada fala (±2 quadros) e ficam fechadas em quem não está falando.
  - [ ] Em cada fala, o rosto (sobrancelhas, olhos, cantos da boca), o corpo e a voz mostram a mesma emoção do roteiro. Confira um quadro por fala.
  - [ ] A expressão de base de cada personagem condiz com a personalidade dele, e a mesma emoção usa o mesmo rosto o vídeo inteiro.
  - [ ] O banner, o card, as legendas e a tela de escolha ficam iguais aos frames de referência na comparação lado a lado (seção 4).
  - [ ] Termina na tela de escolha: fundo liso sem nenhum quadro do vídeo, sem emoji, botão 1 azul e 2 vermelho, "OU", personagem 2D de frente em cada opção, balão de HQ com "me escolhe" no tom certo ou a onomatopeia do animal, CTA com a mãozinha desenhada, de 8 a 10 s.
  - [ ] Os efeitos batem com os eventos visuais (alarme, notificação, viradas).
  - [ ] O áudio está em −14 LUFS e não clipa.
- No final, me mande o MP4 com `SendUserFile` e diga onde salvou o projeto. A cena-base do Blender e os componentes do Remotion ficam **reaproveitáveis** para o próximo episódio: mude só o roteiro, o elenco e o cenário.
