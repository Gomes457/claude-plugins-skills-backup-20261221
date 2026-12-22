# Estilo B — Talking head editado

Origem: a edição do vídeo "Who edited this? Claude" (7,3 s, 720×1280, 30 fps) — só o vídeo editado da
pessoa falando, não a moldura de antes/depois. Identidade visual vinda do guia de estilo do usuário
(abaixo). A ideia: cada coisa importante que a pessoa diz ganha um evento visual exatamente na palavra,
e o resto do tempo a pessoa fica limpa na tela.

## Guia de estilo (identidade)

| Item | Valor |
|---|---|
| Fundo / painéis | `#0A0A0A` |
| Destaque principal (lime) | `#D4F20A` |
| Destaque secundário (laranja-coral) | `#E8553A` |
| Texto claro / creme | `#F3EFE7` |
| Fonte de impacto | **Montserrat 900** |
| Fonte da palavra-chave | **Playfair Display itálico** |
| Ritmo | **corte no tempo da fala** |

Elementos gráficos do guia, para pílulas e cartões de interface: painel escuro `#0A0A0A` com cantos
arredondados e borda sutil; janela de terminal com as três bolinhas (coral, amarelo, lime) e título em
fonte mono; rótulos em mono caixa-alta pequenos ("03 · GUIA DE ESTILO"); selo numerado em quadrado lime
com número preto em Montserrat 900; barra de progresso segmentada em lime; o @ do usuário em mono
pequeno no canto superior direito; fundo com grade de pontos discreta. Palavra de destaque pode virar
coral ou lime; o restante em creme.

## Ritmo e cortes

| Medida | Alvo |
|---|---|
| Duração média de cena | **~1,5 s** (~40 cortes/min) |
| Onde cortar | nas pausas e nos inícios de frase da fala (tempos do Whisper) |
| Punch-in | a mesma tomada volta enquadrada **110–120 %**, com um whoosh, a cada 1–2 frases |
| B-roll | imagem de tela cheia no **nome próprio ou substantivo mais forte**, chegando ~0,1 s antes da palavra e durando ~0,9 s |
| Sincronia | todo evento visual cai na palavra que ilustra, nunca depois |

Na referência: cortes em 0 · 1,77 (punch-in) · 2,13 · 4,63 (B-roll "NVIDIA", falado em 4,72) · 5,50
(volta mais perto).

## Legenda de palavra-chave (o centro do estilo)

- **Uma palavra-chave por vez**, grande, em **Playfair Display itálico**, cor creme `#F3EFE7` (opcional:
  gradiente creme → prata para dar brilho).
- **Tamanho:** altura da maiúscula ~**5,5 %** da altura do vídeo.
- **Posição:** terço superior, **atrás da cabeça da pessoa** (a cabeça fica na frente do texto, recortada
  por máscara/segmentação).
- **Sobretítulo:** 1–3 palavras pequenas em Montserrat (~1,1 %), creme, coladas à palavra grande:
  "Os dias de" + **Pagar**, "tipo" + **Whisper**, "acabaram" + **Fim**.
- **Palavras por vez:** 1 grande + 1–3 pequenas. A frase inteira nunca aparece.
- **Entrada:** pop curto (blur → nítido em ~0,13 s) com um "pop" sonoro só nas palavras mais fortes; a
  palavra troca acompanhando a fala.
- Escolha das palavras: substantivos e verbos que carregam a ideia (produto, número, nome próprio,
  benefício). Pule artigos e conectivos.

## Título de gancho (opcional, primeiros 1–2 s)

Uma palavra gigante em **Montserrat 900** com gradiente cromado (prata, ou creme → lime), maiúscula
~**9,8 %** da altura e ~44 % da largura, no topo, com uma linha pequena acima e outra embaixo em Playfair
itálico ("Espera…" / **NOME** / "editou isso?"). Fundo do título: o `#0A0A0A` do guia.

## Elementos de interface (ilustram o substantivo falado)

Pílulas de vidro escuro na altura do peito com ícone + texto curto ("✱ Serviços de transcrição",
"✓ Acabou de sair"), barra de busca digitando o nome citado, barras de gráfico ou linha subindo em
lime, partículas discretas e um anel de traços em volta da cabeça numa palavra de virada. Um elemento
por vez, entrando e saindo com a fala.

## Narração e som

| Medida | Alvo |
|---|---|
| Fala | pessoa real, tom de apresentador; **~140 palavras/min** |
| Música | eletrônica discreta, **~17 dB abaixo da voz** (quase só textura); ganho da trilha sempre -12 dB |
| Efeitos | **1 por evento visual importante** (whoosh no punch-in, pop na palavra-chave forte, impacto no B-roll); ~3 em 7 s, nunca em toda palavra |

## Junto com motion (padrão)

O Estilo B não é só corte e legenda: vai sempre combinado com motion graphics, montados no raea
por cima da tomada da pessoa. Nada entra parado; cada elemento tem entrada, vida curta e saída no tempo
da fala.

- **Palavra-chave animada:** pop com blur → nítido, leve escala (95 → 100 %) e um respiro sutil
  enquanto fica na tela; sai com blur rápido quando a fala muda de ideia.
- **Pílulas e cartões de interface** (painel `#0A0A0A`, terminal, barra de busca, gráfico em lime)
  entram deslizando com mola curta e saem antes da próxima ideia; um por vez.
- **B-roll como motion:** em vez de imagem estática, card animado (zoom lento, máscara revelando,
  número contando só se tiver fonte) no substantivo forte.
- **Transições entre cortes:** punch-in com zoom-blur rápido ou whip curto, nunca dissolve longo.
- **Título de gancho** animado (letras subindo ou máscara revelando) nos primeiros 1–2 s.
- **Densidade:** ~1 evento de motion a cada 1,5–3 s; a pessoa precisa aparecer limpa entre eles.
  Os efeitos sonoros seguem a tabela acima (1 por evento importante).

## Color grading (quando o bruto vier cinza)

Se a imagem estiver lavada, sem contraste ou acinzentada, aplique color grading antes de montar o
motion, na composição do raea (filtro de cor da camada do vídeo); FFmpeg (`eq`, `curves`,
`colorbalance`) só se o raea não fizer — diga qual usou.

- **Como medir:** `ffmpeg -i bruto.mp4 -vf "fps=1,scale=270:480,signalstats,metadata=print" -f null -`
  e olhe `SATAVG` (saturação) e `YMIN`/`YMAX` (contraste). Sinal de cinza: `SATAVG` abaixo de ~18,
  preto acima de ~25 ou branco abaixo de ~220. Confira também a olho.
- **Alvo:** pretos firmes (`YMIN` ≤ 16), contraste em S suave, saturação +15–30 % sem estourar pele,
  leve calor nos tons médios para combinar com o creme `#F3EFE7` e o lime `#D4F20A` do guia.
- **Pele primeiro:** o tom de pele tem que continuar natural; se ficar laranja, recue a saturação.
- Mostre um quadro antes/depois no plano para o usuário aprovar o grade.

## Fluxo específico

1. Transcreva o bruto com tempo por palavra (`scripts/transcrever_palavras.py`) e meça a cor
   (seção "Color grading").
2. Marque as palavras-chave (1 a cada ~1,5 s de fala), o substantivo do B-roll e os pontos de
   punch-in; isso vira a lista de eventos com tempo.
3. Corte silêncios e erros; mantenha a fala contínua.
4. Recorte a pessoa (segmentação) para a palavra-chave ficar atrás da cabeça.
5. Aplique o color grading se o bruto vier cinza.
6. Monte palavra-chave, B-roll, pílulas, título e os motion graphics nos tempos das palavras, no
   raea; mixe música e os poucos efeitos.
