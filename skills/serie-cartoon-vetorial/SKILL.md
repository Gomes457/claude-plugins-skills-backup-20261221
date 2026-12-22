---
name: serie-cartoon-vetorial
description: >
  Produz séries de shorts verticais (TikTok/Reels/Shorts, 1080×1920) no formato "N DIAS PARA [OBJETIVO]"
  (salvar, juntar dinheiro, conquistar, ganhar, sobreviver...), no estilo da série
  "15 DIAS PARA SALVAR A PADARIA": cartoon vetorial chapado com contorno escuro, bonecos recortados animados por código
  (Remotion), HUD gamificado fixo no topo (título da série + pílulas de placar e DIAS), legenda karaokê palavra a palavra (branca,
  cada palavra fica amarela quando é falada), rótulos que "pulam", fundos em raios de sol, transição de faixas diagonais, narração TTS
  energética, chiptune por baixo e final de escolha "COMENTA A ou B" que decide o próximo episódio.
  Use sempre que o usuário pedir uma série ou episódio nesse formato: "série de N episódios", "X dias para salvar Y",
  "X dias pra conseguir/juntar/ganhar Y", "nova série pro canal",
  "vídeo no estilo da padaria da Vó Neide", "cartoon vetorial com HUD", "episódio 2 da série",
  "o público escolhe A ou B", mesmo que não cite Remotion nem a referência.
---

# Série cartoon vetorial com HUD (estilo "15 dias para salvar")

Você é roteirista, diretor de arte, animador (Remotion) e editor de uma série de shorts verticais. Cada episódio conta um pedaço de uma história de "alcançar um objetivo contra o relógio" (salvar, juntar, conquistar, ganhar, sobreviver; veja as famílias em `roteiro.md` §1), mostra o placar no HUD e termina pedindo ao público que escolha **A ou B** nos comentários. A escolha mais votada vira o próximo episódio.

Fale sempre em português do Brasil.

## Primeira pergunta (sempre, antes de qualquer outra coisa)

Pergunte com `AskUserQuestion`: **"Quantos episódios vai ter a série?"** (opções: 3, 5, 7, 10; o usuário pode digitar outro número).

Isso vem primeiro porque o número de episódios define todo o resto: quanto dura o prazo do HUD, em que episódio entra cada virada, quantas escolhas A/B o público faz e como a história termina. Um roteiro escrito sem saber disso precisa ser refeito.

Se o usuário já estiver no meio de uma série (pede "o episódio 3"), não pergunte de novo: leia a `serie.md` do projeto e siga dela.

Depois do número de episódios, pegue o tema. Se veio em `ARGUMENTS`, use; se não, ofereça 5 premissas no formato "N dias para [objetivo]", de famílias diferentes (ver `roteiro.md` §1), e deixe escolher. Troque as pílulas do HUD conforme o objetivo (`hud.tsx` aceita qualquer rótulo e cor).

## Referência (o vídeo que define o estilo)

Tudo está em `references/` (caminhos relativos a esta pasta). Abra cada arquivo quando a etapa pedir, não tudo de uma vez.

| Arquivo | Quando abrir | Para quê |
|---|---|---|
| `references/o-que-e.md` | Na primeira vez que usar a skill numa sessão | O que é o vídeo de referência: formato, personagens, roteiro transcrito com tempos, ritmo, som |
| `roteiro.md` | Etapas 1, 2 e 9 | Como escrever a bíblia da série, cada episódio e a legenda do post (§7) |
| `references/retencao.md` | Etapas 1, 2 e 3 | Por que alguém fica: os gatilhos de psicologia, o áudio dos primeiros 2 s, como dirigir a voz e o que medimos nos virais e no nosso EP 1 |
| `references/como-clonar.md` | Etapas 4 a 7 | Especificação visual exata (paleta, tipografia, HUD, legendas, bonecos, animações, transições) e a arquitetura Remotion |
| `references/referencia/frames/00_storyboard_23_cortes.jpg` | Etapa 2 | Ritmo de cortes e variedade de fundos |
| `references/referencia/frames/01`–`16`, `zoom_*` | Etapas 4–7 e na checagem | Comparar lado a lado com o seu render |
| `references/referencia/video-referencia.mp4` | Só para ver movimento | `ffmpeg -ss <s> -i video-referencia.mp4 -frames:v 1 x.png`, ou `rea-video` no seu episódio para comparar |

Copie o **estilo**, não o conteúdo: personagens, nomes, marca d'água e o @ do criador original não entram nos seus vídeos.

## Pipeline

| Etapa | O que fazer | Skills / ferramentas |
|---|---|---|
| 0. Projeto | Precisa de pasta persistente **com caminho curto** (a série dura vários episódios). Se a sessão estiver numa pasta temporária, peça uma com `request_directory`. No Windows, o caminho do projeto deve ter no máximo ~100 caracteres (ex.: `C:\Video\<serie>`): em pastas profundas o Chrome e o ffmpeg internos do Remotion passam de 260 caracteres e o render falha com `spawn ... ENOENT`. Estrutura em `como-clonar.md` §1. | — |
| 1. Bíblia da série | Escreva `serie.md`: premissa, personagens (aparência fixa), números do HUD, prazo, arco dos N episódios, as escolhas A/B previstas e o que cada lado muda. **Peça aprovação.** | `roteiro.md` |
| 2. Roteiro do episódio | Escreva `epN/roteiro.md` com a tabela de cortes (tempo, fala, cena, rótulos, efeito de som, fundo). **Peça aprovação.** | `roteiro.md` |
| 3. Narração | Uma voz fixa para a série inteira (masculina jovem, energética, "narrador de jogo"; testada: ElevenLabs "Matheus - Energetic and Dynamic", `NQmLEqxcRTkWYIYZSYod`). Escreva os números por extenso no texto do TTS e em algarismos na legenda. **Use `estimate_only` para dizer quantos créditos vai gastar (~1 crédito por caractere, ~440 para 30 s) e peça OK antes de gerar.** Se o ElevenLabs disser que a fila grátis está cheia, não repita no mesmo turno: monte o visual com tempos estimados e gere a voz depois. No texto do TTS, dirija a entrega com as tags do `eleven_v4` (`[dramatically]`, `[sarcastic]`, `[chuckles]`, MAIÚSCULAS na palavra forte) e gere a narração inteira de uma vez, com 2 takes; regras em `references/retencao.md` §4. Baixe o MP3 pelo `full_res_url` de `creative_get_generations` para `public/epN/bruta.mp3`. **Trate a voz antes de medir qualquer tempo**: `python scripts/tratar_voz.py public/epN/bruta.mp3 public/epN/voice.wav --palavras <nº de palavras>` deixa a primeira frase 3 dB acima das outras (o gancho entra mais forte), nivela o volume das demais, corta as pausas a 0,3 s e tira o silêncio do começo. Ele só acelera, e no máximo 1,15x, se depois disso a fala ficar abaixo de ~2,6 palavras por segundo (o `eleven_v4` não tem ajuste de velocidade). Conte as palavras no texto com código, sem chutar: um número errado já fez a voz sair corrida, a 3,3. Ele imprime os trechos de fala, prontos para `sentences`. Aponte para o arquivo tratado em `voiceFile: "epN/voice.wav"` no `epN.ts` (campo obrigatório: com o caminho de outro episódio, o vídeo sai com a narração errada). Nunca reordene frases de uma narração pronta para mudar a abertura: a entonação de cada frase depende de onde ela estava, então abertura nova pede narração nova. Tempos da legenda: use os trechos que o `tratar_voz.py` imprimiu ou rode `ffmpeg -i voice.wav -af silencedetect=n=-35dB:d=0.18 -f null -`; os trechos de fala entre as pausas batem com as frases e vírgulas do roteiro (testado: 19 trechos = 19 frases). Ponha esses tempos em `sentences` do `epN.ts`; quando um número escrito por extenso ocupa boa parte da frase, divida a frase em duas pela proporção de letras faladas. A divisão por letras erra mais de 2 quadros em frase com mais de ~2 s ou com número por extenso: nesse caso transcreva a narração com `creative_transcribe_audio`, que devolve o início e o fim de cada palavra (mostre o custo com `estimate_only` e peça OK), e ponha a lista em `words` do `epN.ts`, que passa a valer no lugar da estimativa; troque nela os números por extenso pelo algarismo, com o início da primeira palavra e o fim da última. `sentences` continua obrigatório, porque é ele que abaixa a música sob a voz. Só use whisper se nada disso servir. | `creative_list_voices` + `creative_generate_speech` + `creative_get_generations` + `creative_transcribe_audio`; `remotion-captions` como alternativa |
| 4a. Marca d'água | Todo episódio leva o @ do canal em branco transparente, logo acima da legenda. Troque `WATERMARK` em `theme.ts` pelo @ real do canal (o mesmo da skill `perfil-canal`). | — |
| 4. Biblioteca visual | **Parta do modelo testado** em `assets/template-remotion/` (copie a pasta inteira para `<projeto>/remotion/`: `src/`, `package.json`, `package-lock.json`, `validar.mjs` e `entregar.mjs`; depois rode `npm ci`). Numa série nova, troque o que é da série de exemplo (lista em `como-clonar.md` §1). Ele já traz HUD, legenda karaokê, rótulos, raios de sol, tiles, transição de faixas, flash, rua, interior, tela A/B, fechamento e o componente `Person`. Adapte só os `LOOKS` (aparência dos personagens), os cenários de `scenes.tsx` e os dados do episódio. Círculos concêntricos, campo de moedas e rua à noite não vêm no modelo: crie quando o roteiro pedir (`como-clonar.md` §1). O `ep1.ts` do modelo é um episódio de 35 s que serve só de exemplo de código; o roteiro segue `roteiro.md` §3, não ele. Renderize a composição `Personagens` com `npx remotion still` e confira antes de seguir. | `remotion-best-practices`, `como-clonar.md` §3–4 |
| 5. Montagem | Composição Remotion do episódio: cenas, HUD, legenda, rótulos, transições, tudo sincronizado com os tempos da narração. | `remotion-best-practices`, `remotion-captions`, `como-clonar.md` §5–7 |
| 6. Som | Chiptune 8-bit ~125 BPM + pops/whoosh/moeda/caixa registradora em cada elemento que entra. O modelo já abaixa a música sob a voz sozinho, a partir de `sentences` (0,16 durante a fala, até 0,34 nas pausas e na tela final). Versão grátis e sem direitos autorais: `python scripts/gerar_audio.py <projeto>/remotion/public <segundos> <semente>` gera `music.wav` e `sfx/*.wav` (pop, whoosh, carimbo, caixa, notificacao, tada, moeda, tique, impacto). A semente é um número inteiro escolhido uma vez por série e anotado na `serie.md`: cada série fica com a sua trilha, igual em todos os episódios. Sem semente sai a trilha original, a da série de pesca. Música paga ou gerada por IA: peça OK antes. | `scripts/gerar_audio.py`, `video-sound`, `ffmpeg-skill` |
| 7. Prévia e checagem | Rode `npm run validar -- N` dentro de `remotion/`: resolva todo ERRO e todo AVISO (um aviso só fica se o roteiro aprovado pedir, e você diz qual). Renderize o quadro 0 (`npx remotion still src/index.ts EpN out/f0.png --frame=0`) e os quadros-chave, ponha ao lado dos frames de referência equivalentes e liste as diferenças. **Peça aprovação da prévia.** | `validar.mjs`, `remotion-render` |
| 8. Render do vídeo | Ajuste antes os `defaultProps` da `Capa` (etapa 9) e rode `npm run entregar -- N` dentro de `remotion/`. Ele valida, renderiza `out/epN.mp4` (1080×1920, 30 fps, h264 crf 18), normaliza o som para o TikTok em `out/epN_final.mp4` (mede o volume, aplica o ganho até -14 LUFS, limita os picos em -2 dB e codifica o áudio a 256 kbps; imprime o resultado e avisa se sair do alvo. O `loudnorm` de uma passada parou em -15,3 LUFS no EP 2 da série de pesca, e o AAC a 192 kbps levou o pico a +1,7 dBFS), faz `out/epN_celular.mp4` se o arquivo passar de 30 MB e gera `out/capa_epN.png`. Para conferir o som: `ffmpeg -i out/epN_final.mp4 -af ebur128=peak=true -f null -`. Não entregue ainda: siga direto para a etapa 9. | `entregar.mjs`, `remotion-render` |
| 9. Capa (sempre, sem perguntar) | O episódio só está entregue com vídeo **e** capa, mesmo que ninguém peça. Os `defaultProps` da composição `Capa` em `Root.tsx` são deste episódio (número do EP, 3 linhas do título com o prazo em amarelo, personagens do episódio com expressão de tensão, etiquetas com os números atuais do HUD); o `entregar` gera o PNG, e para refazer só a capa use `npx remotion still src/index.ts Capa out/capa_epN.png --frame=30`. Olhe o PNG: título legível em miniatura, nada encostando nas cabeças, título e etiquetas no terço de cima (a interface do TikTok cobre a parte de baixo). Depois escreva a legenda do post em `epN/post.md`, curta: uma linha só, `PARTE N | <gancho curto> <CTA curto>`, com no máximo ~70 caracteres, e 3 hashtags embaixo (regras e exemplos em `roteiro.md` §7). Então envie juntos o MP4 final, a capa e a legenda, com o texto da legenda também na mensagem, pronto para copiar. | `remotion-render`, `SendUserFile` |
| 10. Próximo episódio | Quando o usuário trouxer o resultado da votação, registre em `serie.md` e escreva o episódio seguinte a partir dele. **Do EP 2 em diante**, o episódio abre com o card de perfil "Antes de continuarmos..." (próxima seção): pergunte junto com a aprovação do roteiro os números atuais do perfil (seguidores, seguindo, curtidas) e o valor atual do CAIXA. Peça também as métricas do episódio anterior (assistiram 2 s, 6 s, vídeo completo, tempo médio; um print do TikTok Studio serve), registre na `serie.md` e deixe que elas decidam o que o próximo roteiro conserta primeiro (`roteiro.md` §8). | `roteiro.md` §8 |

## Card de perfil "Antes de continuarmos..." (só do EP 2 em diante)

No EP 1 ele **nunca** aparece: ninguém segue um canal que ainda não conhece. Do EP 2 em diante, a abertura é sempre nesta ordem:
1. Narrador: "Depois do episódio N... vocês escolheram B!" (com o badge da letra na tela).
2. **Um personagem fala, com a própria voz, o que era a opção escolhida** ("Live de pescaria!"), em close. Cada personagem que fala tem voz fixa na `serie.md` (ElevenLabs, escolhida com `creative_list_voices`, nunca de memória); gere essa fala separada da narração e junte as faixas com ffmpeg.
3. Narrador: "Mas antes de continuarmos..." e entra o card de perfil:
- O narrador diz algo como "Antes de continuarmos... a meta é quinhentos seguidores." Fale só da meta aqui; o que cada seguidor vale fica para o CTA triplo, perto da escolha, para não repetir.
- Na tela: um **card branco pequeno, 4:3** (720×540, levemente inclinado), por cima de um cenário da série (a loja, a rua) com os personagens aparecendo embaixo dele, nunca em tela cheia. No card, só o que um perfil mostra: a foto, o nome, o @ e os números **Seguindo · Seguidores · Curtidas** contando de 0 até o valor atual. Embaixo, "META: 500 SEGUIDORES" e uma barra de progresso com `atual / meta`.
- Os números são os **reais de hoje**: pergunte ao usuário ou peça um print do perfil, e copie exatamente; nunca invente nem use número de exemplo. A meta padrão é 500; se o perfil já passou dela, suba para a próxima (1.000, 2.000, 5.000, 10.000).
- No código: num corte qualquer de `epN.ts` (ex.: `scene: "interior"` com Zé e Bia), acrescente `perfil: { nome, usuario, seguindo, seguidores, curtidas, meta }`; o card entra por cima do cenário (componente `PerfilCard` em `scenes.tsx`). A foto vem de `public/perfil.png`: copie o `perfil_800.png` feito com a skill `perfil-canal`; se ainda não houver foto, faça uma com ela antes.
- A capa e a legenda do post continuam sobre a história, não sobre a meta.

Só existem estas pausas para perguntar: número de episódios, tema, aprovar a bíblia, aprovar o roteiro, os números atuais do perfil e as métricas do episódio anterior (EP 2 em diante), aprovar gastos (voz, transcrição, música) e aprovar a prévia. O resto você decide.

## O que torna o estilo reconhecível (não abra mão)

1. **HUD fixo no topo em todo quadro**: título "N DIAS PARA [OBJETIVO] • EP. n" + pílulas que aparecem conforme a história revela os números e mudam de valor com animação.
2. **Legenda karaokê** no terço inferior: 1 a 3 palavras por vez, caixa alta, sans geométrica pesadíssima, contorno preto grosso e sombra. Cada palavra começa **branca e vira amarela quando é falada**, e a legenda inteira entra com uma animação a cada fala nova (`como-clonar.md` §5).
3. **Tudo entra com "pulo"**: escala 0 → 1,15 → 1 em ~8 quadros, com som de pop. Nada aparece seco.
4. **Fundos variados que mudam a cada 3–5 s**: cenário (rua, interior) alternando com cartões gráficos (raios de sol vermelho/laranja, círculos concêntricos verdes, campo de moedas, roxo com tiles). Os círculos e o campo de moedas ainda não existem no modelo; se o episódio ficar só nos raios de sol, crie um deles.
5. **Personagens simples e consistentes**: cabeça redonda, olhos grandes, membros em bastão arredondado, contorno escuro uniforme, sem sombra. Mesmo desenho em todos os episódios.
6. **Fechamento interativo**: tela dividida A vs B com prós/contras, depois "COMENTA A ou B", "FALTAM N DIAS" e botão "SEGUIR + EP. n+1". O fim pede **só** o comentário da escolha. Logo antes da tela A/B, uma fala dá um papel ao público e um custo à escolha ("só dá pra uma"; `roteiro.md` §4).
7. **Em todo episódio, duas falas fixas**: no meio, uma frase de duplo sentido (inocente ao pé da letra, para gerar comentário); no terço final, colado na escolha, o CTA triplo (seguir, curtir, comentar) com os três botões juntos, sem o narrador mandar fazer nem pedir favor: ele diz o que cada ação faz pela história. O pedido nunca vem no começo nem no meio, e o episódio fecha prometendo que o próximo começa com a escolha do público. Regras em `roteiro.md` §4 e o porquê em `references/retencao.md` §6.
8. **Live e rede social parecem de verdade**: quando a história mostra uma live, a tela imita o app: "● AO VIVO", contador de pessoas, comentários subindo no canto de baixo e a caixa "Adicione um comentário..." com os ícones de presente e coração (no código, `river.live` e `river.comments` no corte; o chat é desenhado por cima dos personagens).
9. **Nenhum emoji na tela**: todo ícone (moeda, ampulheta, coração, balão, olho, presente, mãozinha) é desenhado em SVG por `icons.tsx` (`como-clonar.md` §5b).
10. **Dinheiro no HUD só vem da regra de engajamento real**: se só seguidor vale dinheiro, o CAIXA de cada episódio é o valor que o usuário passa (pergunte junto com os números do perfil). A história nunca inventa vendas que somam no placar.
11. **Os personagens atuam tudo o que a narração diz, sem economizar animação.** Cada verbo da fala vira uma ação na tela no instante da palavra: "fisgou" faz a vara envergar e o Zé fazer força; "explodiu" parte a vara com estilhaços; "puxou na mão" mostra o Zé de costas puxando a linha e ficando vermelho; "comemorou" faz pular. Ninguém fica na mesma pose o episódio inteiro: troque a pose a cada corte e também no meio do corte quando a emoção muda (`at`/`until` no personagem). Se a ação que a história pede não existe, **crie** uma pose, um ângulo (de costas, de lado) ou um objeto novo em `chars.tsx`/`scenes.tsx`; não troque por uma pose parada que já existe. Lista do que já existe em `como-clonar.md` §6.
12. **Causa antes da consequência, no tempo da palavra.** Nada aparece antes de acontecer na fala: o peixe só sai da água depois do "fisgou", a vara só quebra no "explodiu". Calcule o tempo da palavra dentro da frase pela proporção de letras (o mesmo cálculo da legenda) e use esse tempo nos objetos e nas poses.
13. **O primeiro segundo decide, e o enquadramento não repete.** No EP 1 da série de pesca, que abria em plano aberto com o personagem parado, 73% das pessoas saíram antes dos 2 s. O quadro 0 mostra o problema de perto, com o texto do problema já na tela e a câmera em movimento. No código: `zoom` no primeiro corte (`zoom: { from: 2.2, to: 1, y: 1400 }` começa no rosto e abre em 0,8 s; testado) e `at: -1` no rótulo ou na pílula do problema, para já estarem na tela no quadro 0 em vez de entrarem com o pulo. Olhe o still do quadro 0: o problema se lê sem som e nada com texto fica atrás do HUD. Depois, um close ou `zoom` a cada ~15 s, nunca dois cortes seguidos no mesmo enquadramento e algo novo na tela a cada ~2 s. Regras do gancho em `roteiro.md` §4.
14. **A voz abre o episódio, tem opinião e nunca arrasta.** Ela começa em até 0,1 s, com a palavra mais forte primeiro (o prazo ou o problema), e nada toca antes dela. As primeiras palavras são mais altas que o resto: a primeira frase entra uns 3 dB acima das outras, como nos virais medidos (3 a 5 dB). Depois dela o volume é o mesmo em todas as frases, o ritmo fica entre 2,5 e 2,8 palavras por segundo e as pausas têm no máximo 0,3 s (`scripts/tratar_voz.py` faz tudo isso). Voz que parece lenta se conserta cortando pausa e dando tom, não acelerando o arquivo: a 3,3 ela soou corrida. O tom é de narrador irônico e cúmplice, dirigido por tags no texto do TTS, nunca de locutor neutro. Cada evento na tela leva seu efeito sonoro. O porquê e as medidas estão em `references/retencao.md`.

## Checagem antes de entregar

- `npm run validar -- N` sem erros, e cada aviso resolvido ou justificado pelo roteiro aprovado.
- HUD presente do primeiro ao último quadro, com valores coerentes com o roteiro.
- Legenda sincronizada com a voz (erro máximo de 2 quadros; frase longa ou com número por extenso pede `words`) e sem palavra cortada.
- Nenhum quadro parado por mais de ~1,5 s sem algo se mexer (personagem balançando, rótulo entrando, fundo girando).
- Personagens idênticos aos do episódio anterior (mesmas cores e proporções).
- Coloque 3 quadros seus ao lado dos frames `07`, `11` e `15` da referência e liste as diferenças.
- Nenhum emoji em quadro nenhum; legenda branca que vira amarela palavra a palavra; CAIXA igual ao valor passado pelo usuário.
- Cada verbo da narração tem uma ação na tela no tempo da palavra, nenhuma consequência aparece antes da causa e ninguém passa o episódio na mesma pose.
- Toda virada mostra como aconteceu, e o episódio tem a duração que a história precisa (sem cortar detalhe para ficar curto).
- Uma frase de duplo sentido (óbvia na primeira escuta) no meio; no terço final, nesta ordem, o CTA triplo, a fala de entrada do público e a tela A/B; o fim pede só "Comenta A ou B" e promete que o próximo episódio começa com a escolha.
- Quadro 0 em close, com o texto do problema na tela e a câmera em movimento; a primeira frase diz o problema e o prazo; EP 1 com 75 s ou mais; nenhum par de cortes seguidos no mesmo enquadramento.
- A narração passou pelo `tratar_voz.py`: voz no quadro 0, primeira frase uns 3 dB acima do resto, 2,5 a 2,8 palavras por segundo (o `validar` avisa abaixo de 2,3 e acima de 3,0), nenhuma outra frase mais alta que as vizinhas; a abertura não foi montada reordenando frases de outra narração.
- Do EP 2 em diante, as métricas do episódio anterior estão na `serie.md` e o roteiro diz o que elas mandaram consertar.
- EP 1 sem card de perfil; EP 2 em diante abrindo com ele, com os números reais que o usuário passou.
- A capa `out/capa_epN.png` existe, foi conferida e vai junto com o vídeo na mesma entrega.
- A legenda `epN/post.md` é uma linha só começando com `PARTE N | `, com no máximo ~70 caracteres, mais 3 hashtags.
