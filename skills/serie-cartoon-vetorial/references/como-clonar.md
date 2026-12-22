# Como clonar o estilo (especificação técnica)

Tudo é feito em **Remotion** (React → vídeo). Nenhum gerador de vídeo por IA: os personagens precisam ficar idênticos em todos os episódios, e só desenho vetorial em código garante isso. Antes de codar, carregue `remotion-best-practices`.

Medidas tiradas do vídeo de referência (576×1024) e convertidas para **1080×1920** (×1,875). As cores foram medidas em quadros comprimidos do TikTok: trate como ±8 em cada canal e ajuste olhando os frames lado a lado.

## 1. Estrutura do projeto (uma pasta por série)

```
<serie>/
  serie.md                  bíblia (roteiro.md §2), atualizada a cada votação
  ep1/roteiro.md            roteiro do episódio (roteiro.md §5)
  ep1/post.md               legenda do post (roteiro.md §7)
  remotion/                 cópia de assets/template-remotion
    src/
      index.ts              registerRoot
      Root.tsx              uma <Composition> por episódio (Ep1, Ep2...) + Personagens + Capa: 1080×1920, 30 fps
      theme.ts              paleta (C), fonte, FPS, sec(), WATERMARK (§2)
      anim.ts               pop, bob, isBlinking, countUp, slideIn (§6)
      hud.tsx               Hud e as pílulas (PillSpec)
      text.tsx              Label (rótulos) e Caption (legenda karaokê)
      icons.tsx             Icon (§5b)
      bg.tsx                Sunburst, TileField, StripeWipe, Flash
      chars.tsx             LOOKS (aparência de cada personagem) e Person (um componente só para todos, §4)
      scenes.tsx            Street, Interior, Burst, Split, Finale, PerfilCard, CtaTriplo, Prop, LiveChat, River
      Capa.tsx              capa do episódio
      episodes/ep1.ts       dados do episódio: lista de cortes (§7)
      Episode.tsx           desenha qualquer episódio a partir dos dados
    validar.mjs             confere os dados do episódio antes do render (npm run validar -- N)
    entregar.mjs            valida, renderiza, normaliza o som e gera a capa (npm run entregar -- N)
    public/music.wav, sfx/*.wav, perfil.png, ep1/voice.mp3
```

A biblioteca (`hud`, `text`, `bg`, `chars`, `scenes`) vem pronta do modelo e só cresce depois. Cada episódio novo é praticamente só um arquivo de dados em `episodes/`, uma `<Composition>` nova em `Root.tsx` e a narração.

**O que o modelo não traz e precisa ser criado quando o roteiro pedir** (as cores já estão na §2): círculos concêntricos verdes e campo de dinheiro, em `bg.tsx`; rua à noite, em `scenes.tsx`. Cada cenário novo entra também na lista `scene` do tipo `Shot` e no `SceneView`, em `Episode.tsx`.

**O que é da série de exemplo (pesca) e precisa ser trocado numa série nova:**

| Onde | O que é do exemplo | O que fazer |
|---|---|---|
| `chars.tsx`, `LOOKS` | `ze`, `bia`, `paulo` | Trocar pelos personagens da `serie.md` |
| `Root.tsx` | Folha `Personagens`, `defaultProps` da `Capa`, composição `Ep1` | Apontar para os personagens e episódios novos |
| `scenes.tsx`, `Street` | Placa "PESCA DO ZÉ", "DESDE 1981", varas e boias na vitrine | Redesenhar a fachada |
| `scenes.tsx`, `Interior` | Prateleiras com varas e boias; caixa padrão "R$ 37,00" | Redesenhar o interior e passar `caixa` |
| `scenes.tsx`, `Split` | Sem `custom`, desenha a Bia, a caixa de isca e o celular, com os prós e contras do EP 1; os fundos (areia, rio, azulejo) também são do exemplo | Passar sempre `custom: true`, `prosA` e `prosB`, pôr os personagens pelo corte e trocar os fundos |
| `scenes.tsx`, `Prop` e `River` | Vara, linha, peixe e estilhaços; a beira do rio | Trocar pelos objetos e cenários da série (o selo "AO VIVO", o relógio e o `LiveChat` servem para qualquer live) |
| `episodes/ep1.ts` | O episódio de 35 s | Exemplo de código, não de roteiro |
| `package.json`, `name` | `serie-loja-ze` | Renomear |

O resto é base e serve para qualquer série: HUD, legenda, rótulos, ícones, fundos, transições, `Person`, `Finale`, `PerfilCard`, `CtaTriplo`, `Episode.tsx`, `validar.mjs` e `entregar.mjs`.

## 2. Paleta e tipografia (`theme.ts`)

| Uso | Cor |
|---|---|
| Contorno de tudo | `#1E1E28` |
| Céu / nuvem | `#80C8F8` / `#F8F8F8` |
| Asfalto / faixa / calçada | `#383840` / `#F8F8F8` / `#C0C0C8` |
| Parede interior / azulejo / madeira | `#F8E0B0` / `#D0E8E0` / `#A06038` |
| Pílula CAIXA (verde) | `#20B058`, moeda `#F8C830` |
| Pílula DÍVIDA (vermelha) | `#E0343C` |
| Pílula DIAS (laranja) | `#F89A1C` |
| Raios de sol "problema" | `#580820` e `#380010` alternados |
| Raios de sol "sonho" | `#F8A018` e `#F8C030` alternados |
| Círculos "apresentação" | `#189870` → `#28B888` |
| Campo de dinheiro | `#189050` / `#107840` |
| Fechamento roxo | `#5028B0` / `#402098`, tiles `#7050D0` |
| Noite | `#281850` / `#382060`, janelas `#F8E060` |
| Legenda: texto / destaque | `#FFFFFF` / `#FFD23F` |
| Rótulo de nome (fundo) | `#1E1E3C` com texto branco |
| Faixas da transição | `#1E1E3C`, `#F8C830`, `#E0343C` |

**Fonte**: sans geométrica pesadíssima, caixa alta. A mais próxima é **Montserrat 900 (Black)**, carregada com `@remotion/google-fonts/Montserrat`. Compare com `referencia/frames/zoom_legenda.png` e `zoom_hud.png`; se a sua parecer fina ou larga demais, teste Poppins 900.

## 3. HUD (topo, em todo quadro)

- Título: y = 60 px, Montserrat 900, 34 px, branco, contorno `#1E1E28` de 6 px (`paint-order: stroke`), espaçamento 1 px. Texto: `N DIAS PARA SALVAR X • EP. n`.
- Pílulas: y = 110 px, altura 64 px, raio 32 px, borda `#1E1E28` 5 px, sombra sólida 0 5 px `#1E1E28`; texto branco 30 px; ícone à esquerda (moeda, ampulheta) de ~32 px, desenhado em SVG por `icons.tsx`. Centralizadas como grupo, 16 px entre elas.
- Uma pílula **entra com `pop()`** no quadro em que a narração diz o número, e o valor muda com `to: { at, label }` na pílula (troca o texto e pulsa) + som de moeda.
- Nos cenários claros (rua, interior) o HUD fica sobre uma faixa da cor do céu/parede que já existe no cenário. Não ponha tarja escura atrás.

## 4. Personagens (componentes SVG)

Todos os personagens saem de um componente só, `Person` (`chars.tsx`), com os braços em grupos que giram no ombro. O que muda de um para o outro é a entrada em `LOOKS`: `skin`, `hair` (`grisalho`, `rabo`, `careca`), `hairColor`, `shirt`, `pants`, `shoes` e os opcionais `vest`, `hat`, `mustache`, `glasses`, `tie`, `phone`. Personagem novo é uma linha nova em `LOOKS`; cabelo ou acessório que ainda não existe, acrescente em `Person`.

Regras de desenho (o que dá o "jeito" da referência):
- Cabeça oval grande (~30% da altura), olhos brancos enormes (~18% da largura da cabeça cada) com pupila preta pequena e centralizada, boca em traço curto.
- Tronco em trapézio arredondado; braços e pernas em bastões com pontas redondas (`stroke-linecap: round`), mãos em círculo.
- Contorno `#1E1E28` com 7 px em 1080 de largura, `stroke-linejoin: round`, em todas as formas. Sem sombra, sem gradiente.
- Props de `Person`: `who` (chave de `LOOKS`), `expr` (lista na §6), `x`, `base` (y dos pés), `scale`, `flip`, `back`, `flush`. A piscada é automática. Não existe expressão `chorando`: crie se a cena pedir.
- Personagens não mexem a boca com a fala. Quem fala é o narrador.
- Figurantes da fila: mesmo esqueleto em 40% do tamanho, cores lisas sortidas.

Ajuste primeiro a folha de personagens (composição `Personagens` em `Root.tsx`: todos lado a lado, com as expressões), renderize um PNG com `npx remotion still` e compare com `referencia/frames/09_nome_seu_jorge.jpg` antes de seguir.

## 5. Legenda karaokê (`Caption.tsx`)

- Fonte dos tempos: as pausas da narração, medidas com `silencedetect` (comando em `SKILL.md`, etapa 3). Cada trecho de fala vira uma linha `[início, fim, frase]` em `sentences`, e `wordsOf` (`Episode.tsx`) divide o tempo da frase entre as palavras pela proporção de letras. Whisper (`remotion-captions`) só se as pausas não baterem com as frases.
- Agrupe em blocos de 1 a 3 palavras (até ~14 caracteres). Um bloco por vez, centralizado, y ≈ 1420 px (74% da altura). Se o bloco for largo demais, quebre em 2 linhas.
- Montserrat 900, 84 px, caixa alta, branco, contorno `#1E1E28` de 12 px + sombra sólida 0 7 px `#1E1E28`.
- **Karaokê de cor**: toda palavra começa **branca** e vira **amarela** `#FFD23F` no instante em que o narrador a fala, com um pulinho (escala +10% que some em 6 quadros; 32 px entre palavras para o pulo não encostar na vizinha). Não marque palavras com `*asteriscos*` em `sentences`: eles apareceriam na legenda.
- **Tempos por palavra**: frase com mais de ~2 s ou com número por extenso erra mais de 2 quadros na divisão por letras. Nesse caso ponha em `words` do `epN.ts` a lista `{ text, start, end }` vinda da transcrição (`SKILL.md`, etapa 3); ela substitui a estimativa, e a legenda agrupa as palavras do mesmo jeito.
- **Toda fala nova anima a legenda inteira**: o bloco entra com mola (escala 0,6 → 1, sobe 40 px e endireita de -4°), em ~8 quadros. Sem saída animada, o próximo bloco substitui.

## 5b. Ícones: nunca emoji

Nada na tela usa emoji (nem no HUD, botões, chat, banner ou capa): emoji muda de desenho em cada aparelho e foge do estilo. Todo ícone é desenhado em SVG no estilo da série (contorno escuro, cor chapada) pelo componente `Icon` de `icons.tsx`: `coin`, `ampulheta`, `mais`, `coracao`, `balao`, `olho`, `presente`, `ponto`, `mao`. Precisou de outro, acrescente lá. Textos de rótulo também não levam símbolos como ✓; comentários de live sem emoji.

## 6. Animações (`anim.ts`)

| Função | O que faz | Valores |
|---|---|---|
| `pop(frame, start)` | Entrada de rótulos, badges, pílulas, props | escala 0 → 1,15 → 1 em 8 quadros (`spring` damping 9, stiffness 220); som de pop no quadro `start` |
| `bob(frame, seed)` | Balanço contínuo do personagem parado | translateY 4 px em seno de ~1,1 s; escalaY 1 ± 0,012; cada personagem com fase diferente |
| `isBlinking(frame, seed)` | Piscada | olhos fechados por 3 quadros a cada 2,5–4 s (aleatório com semente fixa) |
| `countUp(frame, start, from, to)` | Número contando (card de perfil) | 12 quadros, easing out |
| `slideIn(frame, start, dx)` | Personagem entrando em cena (`enter` no personagem) | 10 quadros, easing out back |

**Repertório de atuação** (não se limite a ele: se a cena pede outra ação, crie):

| Onde | O que existe | Como usar |
|---|---|---|
| `Person` `expr` | `neutro`, `sorriso`, `preocupado` (sobrancelha + gota de suor), `pensando` (mão no queixo), `acenando`, `esforco` (treme, dentes cerrados, suor; braços na posição neutra para a vara continuar na mão), `comemorando` (braços para cima e pulando), `chocado` (mãos na cabeça, boca aberta) | uma pose por momento da fala |
| `Person` `back` | personagem de costas, braços para cima puxando mão sobre mão | olhar o que o personagem olha (o rio, o peixe) |
| `Person` `flush: [início, fim]` | a pele vai ficando vermelha; no fim sai vapor da cabeça | força, vergonha, raiva |
| personagem com `at`/`until` | troca de pose no meio do corte | ex.: `neutro` até a fisgada, `esforco` depois |
| corte com `zoom: { from, to, dur?, x?, y? }` | câmera que abre ou fecha sobre o cenário, os personagens e os objetos; rótulos, HUD e legenda não se mexem | `from: 2.2, to: 1` abre a partir de um close em 0,8 s (o gancho); `from: 1, to: 1.3, dur: 4` aproxima devagar numa emoção; `x`, `y` é o ponto que fica parado (padrão: o centro da tela) |
| rótulo ou pílula com `at` negativo | já está na tela no primeiro quadro, sem o pulo | o texto do problema no quadro 0 |
| `Prop` | `vara` (`bend` enverga, `shake` treme), `varaQuebrada`, `estilhacos` (estrela + lascas que somem), `linha`, `peixe` (`shake` = se debatendo) | `cut: true` troca sem "pulo" (vara reta → vara envergada) |
| `River` | `live.steps` (contador subindo em etapas), `timer` (relógio 0:00 → 5:00), `fishAt` (peixe saltando), chat da live | lives e esperas longas |

Fundos animados que o modelo traz: raios de sol girando 6°/s (`Sunburst`) e tiles A/B flutuando no roxo (`TileField`). A criar quando o roteiro pedir (§1): círculos concêntricos expandindo devagar; campo de dinheiro com moedas, notas e pães caindo e girando (40 partículas com semente fixa).

## 7. Transições e dados do episódio

- **Faixas diagonais** (`StripeWipe`): três faixas inclinadas 20° (`#1E1E3C`, `#F8C830`, `#E0343C`) atravessam a tela da esquerda para a direita em 10 quadros, cobrindo tudo. O corte acontece no quadro em que a tela está toda coberta, e as faixas saem pela direita em mais 6 quadros. Som de whoosh. Use só nas viradas de bloco.
- **Flash branco**: 2 a 4 quadros brancos entre cortes do mesmo bloco.
- **Corte seco**: o padrão.

`episodes/epN.ts` espelha a tabela do roteiro:

```ts
export const ep1: EpisodeData = {
  title: "10 DIAS PARA SALVAR A LOJA DO SEU ZÉ • EP. 1",
  duration: 35.2,
  sentences: [[0.05, 1.27, "Esse é o Seu Zé."], [1.69, 3.07, "67 anos,"] /* ... */],
  pills: [
    { at: 0.2, label: "CAIXA R$ 37,00", color: C.green, icon: "coin", pulseAt: 17.66 },
    { at: 13.9, label: "DÍVIDA R$ 8.900", color: C.red, icon: "none" },
  ],
  shots: [
    { from: 0, to: 6.4, scene: "street", transition: "cut",
      zoom: { from: 2.2, to: 1, y: 1400 },
      chars: [{ who: "ze", expr: "sorriso", x: 540, base: 1820, scale: 2.4 }],
      labels: [{ at: 0.6, kind: "nome", text: "SEU ZÉ", x: 540, y: 330 }] },
    // ...
  ],
  sfx: [{ at: 0.6, file: "pop" }],
  voice: true,
  voiceFile: "ep1/voice.mp3",
};
```

- Todos os tempos são segundos absolutos do episódio, inclusive os de dentro de um corte.
- `scene`: `street`, `interior`, `interiorCounter`, `burstRed`, `burstOrange`, `split`, `finale`, `river`. `transition`: `cut`, `flash`, `stripe`.
- `kind` do rótulo: `nome`, `badge`, `tag`, `titulo`, `valor`, `msg`.
- Pílula que muda de valor: `to: { at, label }`.
- `zoom` no corte é o movimento de câmera (§6); `words` no episódio são os tempos por palavra (§5).
- `npm run validar -- N` confere tudo isso antes do render: cortes sem buraco, tempos dentro do corte, arquivos de som que existem, e avisa o que foge das regras de gancho e ritmo.
- `voiceFile` é obrigatório e aponta para a narração **deste** episódio (`"epN/voice.mp3"`). `voice: false` monta o episódio sem narração, com a música mais alta.
- O exemplo completo e testado é `assets/template-remotion/src/episodes/ep1.ts`; o tipo é `EpisodeData`, em `Episode.tsx`.

Os tempos (`from`, `at`) vêm das pausas da narração (§5), não de estimativa. Gere a narração antes de fechar os tempos.

## 8. Som

- Voz: uma só para a série inteira, masculina jovem e energética. Guarde o `voice_id` em `serie.md`. Toda narração passa pelo `scripts/tratar_voz.py` antes de qualquer medição de tempo (primeira frase 3 dB acima das outras, volume nivelado no resto, pausas de até 0,3 s, 2,5 a 2,8 palavras por segundo, fala começando no quadro 0), e nenhum efeito sonoro toca antes da primeira palavra.
- Música: chiptune / 8-bit de jogo de celular, ~125 BPM, sem voz, em loop durante o episódio, com fade out de 1 s no final. Cada série tem a sua: `gerar_audio.py <public> <segundos> <semente>`, com a mesma semente em todos os episódios.
- Ducking: o `Episode.tsx` abaixa a música sob a voz a partir de `sentences`. O volume é 0,16 durante a fala e sobe até 0,34 quando a frase mais próxima está a 0,45 s ou mais (pausas longas e tela final). Sem narração (`voice: false`), fica em 0,4.
- Efeitos (curtos, secos), pelo nome do arquivo em `sfx/`: `pop` (todo rótulo), `moeda` (HUD subindo, lista de recompensas), `caixa` (caixa registradora), `carimbo`, `impacto`, `notificacao` (prazo), `whoosh` (faixas), `tique` (relógio), `tada` (troféu, escolha).
- Mixagem final em -14 LUFS integrado, feita pelo `entregar.mjs`: mede, aplica o ganho, limita em -2 dB com sobreamostragem e codifica a 256 kbps (medido no EP 2 da série de pesca: -14,4 LUFS, pico -1,8 dBFS).

## 9. Render

`npm run entregar -- N` dentro de `remotion/` (valida, renderiza em 1080×1920 a 30 fps, normaliza o som e gera a capa; `SKILL.md`, etapa 8). Antes, `npm run validar -- N` e uma prévia com `npx remotion still` no quadro 0 e nos tempos dos frames `02`, `07`, `11`, `13` e `15` da referência, montada lado a lado com eles.
