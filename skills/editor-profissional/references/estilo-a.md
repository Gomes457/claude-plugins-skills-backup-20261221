# Estilo A — Bastidor do motion

Origem: dois vídeos do @leandrosilva.design (Cacau Show, 33 s; McDonald's, 28 s), 720×1280 a 30 fps.
A ideia do formato: mostrar um comercial de motion de uma marca rodando numa tela real, provando
"100% com IA" e puxando comentário ("Comenta QUERO") — o vídeo é ao mesmo tempo anúncio e isca de
engajamento para quem quer aprender.

## Dois modos

- **Normal (padrão):** tudo deste arquivo, com a isca "COMENTA QUERO / PARA APRENDER" no rodapé e o
  cartão final "Comenta QUERO".
- **Marca oficial:** quando o usuário disser que o vídeo é para uma marca oficial (cliente, anúncio da
  própria marca), o comercial vai **em tela cheia 1080×1920**: **sem placa (sem celular/notebook
  filmado), sem "100% COM IA", sem "FEITO SÓ NO CELULAR" e sem coluna de prova do processo** — as camadas
  1, 3 e 4 abaixo saem, fica só o comercial e o cartão final. Também **tire tudo que for "QUERO"**: sem
  "COMENTA QUERO / PARA APRENDER", sem pílula "QUERO", sem "pra aprender a fazer motion assim". O fecho
  vira o encerramento da marca (logo, oferta, chamada para a loja) seguido da assinatura
  **"feito por:"** pequeno + **@fabgomes10_** grande em Starborn (detalhes no cartão final abaixo). O
  "bastidor" e a isca de comentário só fazem sentido no conteúdo do
  próprio usuário; num anúncio oficial eles tiram o foco da marca. Ritmo, transições, tipografia,
  narração e som continuam iguais.

O @ do usuário é **@fabgomes10_** nos dois modos.

## Camadas (de baixo para cima)

1. **Placa de fundo — filmagem real, câmera parada.** Uma tela num ambiente escuro e quente:
   - celular num suporte de mesa, luzes laranja desfocadas e monitores ao fundo; ou
   - notebook com o teclado em primeiro plano.
   Zero zoom e zero movimento de câmera na placa. Grade quente e saturada, pretos normais.
2. **Tela inserida** com o comercial, encaixada em perspectiva na tela real. Ocupa ~60 % da largura
   (x 10–70 % no celular; x 22–84 % no notebook) e y 13–78 %.
3. **Prova do processo (opcional, deixa mais crível)** numa coluna à direita, x 76–99 %:
   pílula amarela "⏩ ACELERADO" (~160×34 px em 720 de largura, texto preto em negrito), gravação de tela
   acelerada (~163×340 px) e a câmera do criador em PiP (~163×170 px). Bordas brancas de 2 px,
   raio ~10 px.
4. **Camada fixa de texto**, o vídeo inteiro (tabela abaixo).
5. **Cartão final em tela cheia**, sem a placa: 6–7 s, ~20 % do vídeo.

## Ritmo e cortes (dentro do comercial)

| Medida | Alvo |
|---|---|
| Duração total | 25–35 s; o comercial ocupa 75–80 % |
| Duração média de cena | **1,5–1,7 s** (faixa real 0,7–3,3 s; nunca acima de 3,3 s) |
| Trocas por minuto | ~36–38 |
| Cena por quê | uma por produto ou ideia, uma frase da narração por cena |
| Sincronia | a imagem troca **0,1–0,45 s antes** da palavra que ilustra (mediana ~0,35 s) |

Quase não há corte seco: cada troca é uma **transição animada de forma**. Corte seco só para entrar numa
cena realista (pessoa comendo, família, mãos).

## Movimento contínuo com morphs (obrigatório)

O usuário rejeitou como "sem sal, cru demais" um comercial feito de cartões que entram, param e saem
entre cenas separadas. O comercial é **um plano contínuo**:

- **Objeto-herói que se transforma.** Um mesmo objeto atravessa o filme mudando de forma, tamanho, cantos
  e cor de uma ideia para a próxima (ex.: relógio vira convite, convite vira planilha, planilha vira PDF,
  balão vira a caixa do produto, botão vira o logo, barras viram linhas, linha vira slide, slides viram
  caneca, caneca vira o logo final). Quando um objeto "sai", ele se descola como cópia e continua em
  cena (num canto, flutuando) até ser reaproveitado num morph seguinte.
- **Câmera sempre viva.** Aproximação lenta e contínua do início ao fim (escala ~1,00 → 1,07), leve
  balanço de rotação (±0,7°) e um "punch" de ~3 % em cada palavra forte da narração.
- **Cor nasce do objeto.** A troca de fundo é uma inundação circular que sai do objeto-herói, não um
  bloco liso varrendo a tela.
- **Nada parado.** Em toda pausa há movimento secundário: objeto flutuando, cópias derivando, ponteiro
  girando, fundo de texto rolando, manchas de luz suaves se movendo e grão de filme.
- **Texto cinético.** Cada frase entra e sai por máscara (sobe de dentro de uma faixa e sai por cima).

Na produção, isso pede **uma composição só** para o filme inteiro (os objetos precisam existir de uma
cena para a outra); morph de silhueta em SVG funciona com GSAP básico interpolando caminhos com o mesmo
número de pontos.

## Variedade de técnica e outras skills (obrigatório)

O morph é a espinha, não a única ferramenta. O usuário pediu para **não usar só morph** e **não usar
só o OpenMotion**: misture técnicas e traga outras skills para fabricar partes do vídeo.

- **Repertório de transições/movimento** (use de 4 a 6 por vídeo, cada um com motivo): morph do
  objeto-herói; blur (whip/chicote com desfoque de movimento, zoom blur, desfoque de foco entre
  cenas); corte seco no beat; máscara de forma (o produto vira a janela da próxima cena); zoom através
  (a câmera entra no objeto); parallax 2,5D em camadas; divisão de tela; tipografia cinética. Pesquise
  efeitos novos quando quiser variar.
- **Outras skills só para planejar:** use skills de direção (`motion-design`, `video-styles`,
  `openmotion-director`) para desenhar o filme e escolher técnicas. **Blender não** — exceção única:
  transformar as fotos do produto em PNGs com aparência 3D (giro, sombra, profundidade), quando ajudar.
  Os efeitos (blur, máscaras etc.) são feitos na composição do raea.
- **Planejar como no OpenMotion, montar e exportar no raea** (regra de 2026-11-21, ver `SKILL.md`,
  passo 4). Não usar Remotion nem chamar Hyperframes direto. As "Lições técnicas no OpenMotion" abaixo
  continuam valendo como lições de motion; a parte de ferramenta agora é no raea.

## Tudo suave (obrigatório)

O usuário pediu que **tudo seja suave**: nenhum tranco, pulo ou piscada. Regras de produção:

- **Inundação de cor e onda:** ~0,9–1,1 s com `sine.inOut` (nunca 0,5 s com `power3`); a cor nova
  entre cores muito diferentes (creme ↔ marrom) dá o maior tranco do filme se for rápida.
- **Morph e silhueta:** entrada ≥ 0,25 s e saída ≥ 0,4 s; `back.out` no máximo 1,3–1,6 (sem
  quique exagerado). Troca de elemento (`set` de opacidade) só no pico da silhueta, quando os dois
  estão idênticos.
- **Punch de câmera:** ≤ 2 %, subida ~0,18 s e volta ~0,4 s em `sine`.
- **Luzes, brilho e piscas:** fade em `sine` (nada de `steps(1)` liga-desliga).
- **Grão de filme:** textura parada, opacidade ≤ 0,05. Grão que pula a cada quadro vira tremor na
  tela inteira.
- **Texto por máscara:** entrada ~0,4 s `power3.out`, saída ~0,28 s.
- **Imagem:** cada `<img>` usa o próprio arquivo. A mesma foto em dois elementos (caixa grande e
  miniatura) fez o render mostrar a imagem quebrada e a caixa sumir no meio da troca; para a
  miniatura, importe uma cópia reduzida (arquivo diferente).

## Referência aprovada: Cacau Show Chocofriday v3 (20/11/2026)

Primeiro vídeo do modo marca oficial **aprovado pelo usuário**. Use como modelo de ritmo e mistura de
técnicas (25 s, narração de 19 s + cartão final de 6 s; cada troca ~0,3 s antes da palavra):

| Tempo | Técnica | O que acontece |
|---|---|---|
| 0–2,4 s | morph | gota cai e vira a etiqueta da oferta (balança presa num cordão) |
| 2,4 s | whip com blur | etiqueta sai num chicote desfocado (blur ~26 px, 0,42 s); produto 1 entra pelo outro lado saindo do desfoque |
| 2,9–4,4 s | splash em camadas | ingredientes do próprio produto explodem do topo da caixa e flutuam: fundo com blur 6 px, meio 2 px, frente nítida e grande |
| 4,4 s | máscara de círculo | produto 2 nasce de um `clip-path: circle()` que cresce do centro da caixa (0,85 s, `sine.inOut`) |
| 8,1 s | zoom através | cena sai em escala 3× com blur; a próxima entra **vindo de perto** (escala 1,45 → 1, blur 18 → 0); entrar pequena mostra a borda da cena |
| 9,5 s | morph de volta | caixa gira (scaleX → 0) e volta como a etiqueta, agora com o preço; ingredientes saem desfocados; nova cor de fundo nasce do alto |
| 10,8–12,6 s | número rolando | preço antigo riscado primeiro; o dígito rola como caça-níquel (faixa de dígitos com `yPercent`, blur na rolagem) até o preço novo na palavra falada |
| 14,4 s | selo | selo oficial da oferta ("Exclusivo Cacau Lovers") gira e entra |
| 16,3 s | barras | três colunas na cor de cada produto sobem atrás das miniaturas; texto da chamada por máscara |
| 19 s | onda | onda de chocolate (caminho SVG oscilando) cobre tudo; logo oficial sai do blur; "feito por:" + @ em Starborn |

Fundo vivo o filme todo: fita diagonal com a oferta rolando na base, luzes com fade, neve, câmera com
drift e punch leve. Medida de suavidade dessa versão: fundo 2,6 de média, pico 46 só no whip.

## Transições (use 3–6 tipos por vídeo, cada uma causada pelo produto)

- **Onda líquida** de creme, chocolate, molho ou cor cobrindo a tela.
- **Inundação de cor** do fundo (um tom da marca por cartão: vermelho → amarelo → branco → marrom).
- **Silhueta do produto**: o produto vira contorno com brilho, enche de cor e revela o próximo.
- **Explosão de gotas/respingos** em volta do produto na troca de sabor.
- **Anel de gotas ou pétalas** que cresce do centro.
- **Produto explodido em camadas** (separa na vertical e reagrupa) para mostrar o recheio.
- **Etiqueta de preço pendurada** que cai e balança.

Fundo de texto em movimento (opcional, muito característico): 6–8 linhas com o nome do produto ou o
slogan ("COISA NOVA • COISA NOVA…") rolando na horizontal, linhas alternando de direção, metade
preenchida e metade só contorno, ocupando a tela inteira atrás do produto.

## Zoom e escala

- Placa: nenhum.
- Produto: entra com escala **60 % → 100 % em 0,2–0,3 s (6–9 quadros a 30 fps)**, com leve
  passagem do ponto (overshoot), e ocupa 45–60 % da largura da tela inserida.
- Cena realista (imagem/vídeo de IA): empurrão de câmera lento para frente.

## Tipografia

**Camada fixa** (medida em 1280 px de altura; em 1920 multiplique por 1,5):

| Texto | Fonte | Altura da maiúscula | Posição Y | Cor |
|---|---|---|---|---|
| "100% COM IA" | grotesca condensada leve (Barlow Condensed / Oswald Light) | ~3,9 % | 5–9 % | branco, sombra suave |
| "FEITO **SÓ NO CELULAR**" (opcional) | mesma, Regular + Bold no destaque | ~3,0 % | 11–14 % | branco; destaque só pelo peso |
| "COMENTA **QUERO**" | mesma, Regular + Bold | ~3,9 % | 79–83 % | branco; "QUERO" em negrito |
| "PARA APRENDER" | mesma, Regular | ~2,6 % | 85–88 % | branco |

A camada fixa nunca muda e **não há legenda da fala**. No modo marca oficial, as duas linhas do rodapé
saem.

**Dentro do comercial:** 1–4 palavras por cartão — nome do produto, oferta ("40% OFF", "R$ 59,99") ou
pergunta ("Qual é o seu time?"). Fonte display da própria marca:
- marca de doce/chocolate: serifada pesada arredondada (Recoleta / Cooper Black) + sobretítulo pequeno
  espaçado em caixa-alta (~1/4 do tamanho, ex. "PANETONE");
- marca de fast-food: geométrica superpesada (Poppins Black / Archivo Black), cores invertidas entre
  cartões, marcador "•" entre palavras.
Preço: etiqueta com "R$" pequeno e centavos sobrescritos.

**Cartão final — modo normal** (6–7 s, entra com pop): "MOTION FEITO POR" pequeno espaçado (~1,5 %),
**@fabgomes10_** em bold (~3 %), um filete, "Comenta" (~5 %) com ícone de balão, **"QUERO" dentro de
uma pílula** na cor de destaque da marca (~8 %), "PRA APRENDER A FAZER MOTION ASSIM", selo com contorno
"100% COM IA • SÓ NO CELULAR", partículas/estrelinhas discretas. Cores da marca.

**Cartão final — modo marca oficial** (3–5 s): logo da marca centralizado, **na cor oficial da marca**
(confira na marca; ex.: asterisco e "Claude" em branco sobre terracota, nunca preto), oferta ou chamada
final ("Corre pra loja"), e embaixo a assinatura em duas linhas:
- **"feito por:"** pequeno (~1,5 % da altura), cor neutra da paleta;
- **@fabgomes10_** grande (~4,5 % da altura) na fonte **Starborn**, em branco ou na cor de maior contraste.
  Escreva em **caixa alta** (ou `text-transform: uppercase`): na Starborn o "a" minúsculo é uma
  estrela. O "@" da fonte é arredondado (lembra um "C"); é o desenho dela.

A Starborn está instalada em `C:\Users\fabia\AppData\Local\Microsoft\Windows\Fonts\Starborn.ttf` (licença
em `Downloads\Starborn.zip`, `license.txt`). É grátis só para uso pessoal; em anúncio comercial, avise o
usuário que a licença comercial é paga (US$ 20+ com o autor). Nada de "Comenta", "QUERO" ou "pra aprender".

## Narração e som

| Medida | Alvo |
|---|---|
| Velocidade | **135–155 palavras/min** |
| Frases | uma por cartão, 0,7–4 s; a primeira palavra já em 0,0–0,1 s (sem respiro) |
| Tom | locutor(a) de comercial animado; TTS serve |
| Música | pop festivo ou funk/hip-hop, **105–120 BPM**, de 4 a 12 dB abaixo da voz; ganho da trilha sempre -12 dB |
| Efeitos | whoosh/pop em troca de cartão, **no máximo 1 a cada 2 s**; pop na entrada do cartão final; ding no fecho |

**Fórmula do roteiro:**
1. Gancho de novidade ou oferta (~2 s): "É oficial! Começou a…", "Chegou coisa nova…".
2. Um cartão por produto: nome + 1 detalhe sensorial (~3 s cada).
3. Preço ou pergunta de escolha ("Cada um por só R$ 59,99", "Escolheu?").
4. Chamada para a loja ("Corre pra loja ou compra pelo site!").
5. Modo normal: cartão "Comenta QUERO". Modo marca oficial: logo + "feito por: @fabgomes10_".

## Cores

Comercial: só a paleta da marca pesquisada. Camada fixa: sempre branca sobre a placa escura e quente.

## Material

Fotos oficiais dos produtos (PNG recortado do site da marca), logo, preços e oferta vigentes — tudo
pesquisado. Cenas realistas: imagem gerada + movimento nativo, ou vídeo de IA com plano pago (a partir
da foto do produto, para manter a embalagem fiel). A placa de fundo e a gravação de tela podem ser do
usuário ou, sem elas, uma foto de celular num suporte em ambiente escuro.

Peça com marca de terceiros sem autorização = peça conceitual/portfólio; avise o usuário uma vez.

Pesquise a oferta **no site oficial da marca** (banner da home e página da campanha): nome dos
produtos, preço de/por, condição (ex.: "exclusivo Cacau Lovers") e a foto PNG recortada de cada
produto. Se não achar a validade da promoção, diga ao usuário.

## Lições técnicas no OpenMotion (aprendidas no Cacau Show)

- **Uma composição só** para o filme inteiro; cada cena é um container de tela cheia com fundo
  próprio, e as transições animam o container (posição, escala, blur, `clip-path`).
- `fromTo` posterior no mesmo elemento: use `immediateRender:false`, senão ele aparece antes da
  hora (ex.: gotas paradas sobre a caixa desde o início).
- Seletor com vírgula numa string (`"#a, #b"`) não animou nada; passe uma lista `["#a","#b"]`.
- Fonte com glifos especiais (Starborn): `text-transform: uppercase` no CSS.
- Logo da marca em SVG: defina um `<symbol>` com `fill="currentColor"` e reutilize com `<use>`
  (uma cópia só dos caminhos; a cor muda por CSS).
- **Export que falha em segundos** com "render falhou" e log vazio: reenvie com novo `requestId`.
  Depois de um export a rodada de trabalho fecha (`WORK_CLOSED`), então reenvie sem `workId` ou
  abra outra rodada. Acompanhe o estado em `data/jobs/<jobId>/job.json` com um monitor que avise
  `completed` e `failed`; nunca diga ao usuário que "está terminando" sem conferir esse estado.
