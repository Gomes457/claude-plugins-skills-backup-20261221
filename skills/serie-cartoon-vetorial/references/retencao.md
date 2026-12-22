# Retenção: por que alguém fica (psicologia, áudio e o que medimos)

Abra este arquivo ao escrever a bíblia (etapa 1), o roteiro (etapa 2) e a narração (etapa 3). Ele explica **por que** as regras de `roteiro.md` existem, para você conseguir aplicá-las em situações que elas não previram. Não é uma lista de frases prontas: de outros canais se tira o princípio, nunca a frase, a piada ou a cena.

## 1. O que medimos

Dois virais do mesmo formato foram ouvidos com a skill `watch` em 09/11/2026 (o terceiro não pôde ser ouvido); o nosso EP 1 foi medido com ffmpeg e com os números do TikTok.

| | Virais ouvidos | Nosso EP 1 original |
|---|---|---|
| Quando a voz começa | Em 0,0 s; a primeira palavra é o prazo ("Trinta...", "Sete...") | Em 0,05 s, com "Esse é o..." |
| Ritmo da fala | 2,0 a 2,5 palavras por segundo no vídeo inteiro (contagem aproximada pelas legendas); rajadas de 2,5 a 3,5 dentro das frases | 2,4, com pausas de 0,3 a 0,6 s entre frases curtas |
| Tom | Irônico, debochado, animado; aponta para o personagem | Neutro, informativo |
| Volume no começo | O primeiro meio segundo fica 3 a 5 dB acima dos segundos seguintes (medido nos três): as primeiras palavras entram mais fortes | As primeiras palavras no mesmo volume do resto |
| Volume no resto | Constante de frase para frase | Uma frase solta no meio ("Ou paga,") 5 dB acima das vizinhas |
| Efeitos sonoros | Um para cada evento visual (zoom, brilho, notificação); nada antes da voz | Só nos rótulos |
| Música | Baixa ou ausente nos primeiros 10 s | Presente o tempo todo |
| Retenção no TikTok | (não temos) | 27,2% aos 2 s, 10,8% aos 6 s, 1,2% até o fim |

## 2. Os gatilhos e como cada um entra na série

| Gatilho | O que é | Como usar | Quão firme é a base |
|---|---|---|---|
| Lacuna de curiosidade (Loewenstein, 1994) | A curiosidade aparece quando a pessoa percebe um buraco entre o que sabe e o que quer saber | A primeira frase abre a pergunta do episódio ("como alguém paga R$ 8.900 em 10 dias com R$ 37?"). O buraco tem tamanho certo: pequeno demais é banal, grande demais parece impossível | Teoria clássica; o efeito em retenção de vídeo vem da prática de criadores, não de estudo |
| Laço aberto (efeito Zeigarnik) | O que ficou inacabado continua na cabeça | A cada ~10 s, abra um laço pequeno antes de fechar o anterior ("E no caixa?" ... "37 reais."). O laço grande da série só fecha no último episódio | Efeito clássico com replicação irregular; use como ferramenta de roteiro |
| Quebra de padrão (resposta de orientação) | Uma mudança brusca de movimento ou de som puxa a atenção antes de a pessoa decidir | Movimento e voz no quadro 0; depois, uma quebra a cada ~5 s (corte, zoom, efeito, troca de fundo, música que para) | Mecanismo bem estabelecido; a aplicação a vídeo curto é prática |
| Aversão à perda e viés de negatividade (Kahneman e Tversky, 1979; Baumeister e outros, 2001) | Perder pesa mais que ganhar, e o ruim prende mais que o bom | O gancho fala do que vai ser perdido ("a loja fecha"), não do que se ganha ("salvar a loja"). O HUD mostra o que falta e o prazo acabando | Literatura sólida |
| Vítima identificável e azarão (Small e Loewenstein, 2003; Vandello e outros, 2007) | Uma pessoa com nome e rosto comove mais que um número, e a gente torce por quem está em desvantagem | Um protagonista, um detalhe concreto da vida dele e um adversário maior (o banco, o prazo). Nunca "muitas famílias" | Literatura sólida |
| Violação benigna (McGraw e Warren, 2010) | Tem graça o que está errado mas é inofensivo | Zoar o defeito do personagem com um detalhe específico, mantendo ele querido e a salvo; logo depois, um gesto que faz torcer. Zoar sem carinho vira crueldade e o público sai | Teoria aceita de humor |
| Progresso já começado e gradiente de meta (Nunes e Drèze, 2006) | Quem vê o progresso já iniciado se esforça mais para completar, e o esforço cresce perto do fim | O placar mostra o que já tem e o que falta; a barra da meta de seguidores aparece com o valor atual; nos episódios finais, "falta só X" | Estudo com cartão-fidelidade; em vídeo é analogia |
| Participação (efeito IKEA, Norton, Mochon e Ariely, 2012) | Quem põe a mão valoriza mais e volta para ver o resultado | A escolha A/B tem custo, e o episódio seguinte abre mostrando o que a escolha do público causou | Literatura sólida; em vídeo é analogia |
| Pico e fim (Kahneman) | A lembrança guarda o ponto mais forte e o final | O episódio termina no ponto mais tenso (a escolha), não numa explicação | Literatura sólida |
| Ritmo da fala (Miller e outros, 1976; Conrad e outros, 2012) | Fala moderadamente rápida passa mais credibilidade; rápida demais ou lenta demais piora. Em inglês, o melhor ficou perto de 3,5 palavras por segundo | Em português as palavras são mais longas: 2,5 a 2,8 palavras por segundo, com pausas curtas. A 3,3 a nossa narração soou corrida | Estudos de persuasão por telefone e em laboratório, não de vídeo |

## 3. O áudio do gancho (primeiros 2 s)

- A voz começa no quadro 0 (até 0,1 s). Nada toca antes dela, e nenhum efeito sonoro disputa a primeira palavra.
- **As primeiras palavras são mais altas que o resto.** A primeira frase entra uns 3 dB acima das outras, com a palavra mais forte na frente: o prazo ou o problema ("DEZ dias."). É o som que faz a pessoa parar o dedo. O `scripts/tratar_voz.py` faz isso sozinho (`--gancho 3`).
- Do gancho em diante, o volume é constante: nenhuma frase fica mais de 2 dB acima ou abaixo das vizinhas. Uma frase solta mais alta no meio soa como erro, e a primeira mais alta soa como chamada. O mesmo script nivela.
- Mais alto não é gritado: o volume sobe, a entonação continua a do narrador. Não use `[shouting]` no gancho.
- Ritmo de 2,5 a 2,8 palavras por segundo, contadas no texto, e pausas de no máximo 0,3 s, exceto a pausa de uma revelação. O que faz uma voz parecer lenta são pausas longas entre frases curtas e tom sem variação; acelerar o arquivo não conserta isso e deixa a fala corrida.
- O narrador tem opinião: é irônico, cúmplice de quem assiste e aponta para o que está na tela. Não é locutor de notícia.
- Cada coisa que acontece na tela (zoom, rótulo, mensagem) leva um efeito sonoro, no quadro em que acontece.
- **Não reordene frases de uma narração pronta para montar outra abertura.** A entonação e o volume de cada frase dependem de onde ela estava no texto. Foi isso que pôs um "Ou paga!" gritado no segundo 2 da primeira versão B do EP 1. Abertura nova pede narração nova, gerada inteira.

## 4. Como dirigir a voz (ElevenLabs `eleven_v4`)

- O modelo não tem ajuste de velocidade. O ritmo vem do `scripts/tratar_voz.py`, depois de gerar.
- A entrega vem de tags entre colchetes, postas logo antes do trecho: `[excited]`, `[sarcastic]`, `[dramatically]`, `[mischievously]`; sons: `[sighs]`, `[chuckles]`, `[gasps]`. Uma tag vale até a próxima, então troque de tag onde a entrega muda, não a cada frase.
- Ênfase: MAIÚSCULAS em poucas palavras-chave. Pausa: reticências ou `[pause]`; travessão para uma batida curta.
- Trechos longos rendem mais que frases soltas: gere a narração inteira de uma vez, com as tags, e peça 2 takes para escolher.
- Exemplo no universo da nossa série: `[dramatically] DEZ dias. [sarcastic] É o que o banco deu pro Seu Zé pagar oito mil e novecentos reais. [chuckles] No caixa? Trinta e sete.`

## 5. Roteiro em laços

- Entre duas batidas cabe "mas" ou "por isso", nunca "e aí". Se só cabe "e aí", a segunda batida é lista, não história: corte ou ligue.
- Mapa de um episódio: o gancho abre o laço grande; cada bloco abre um laço pequeno e fecha o anterior; o fim fecha os pequenos e deixa o grande, junto com a escolha.
- Todo laço aberto fecha, no episódio ou no seguinte (e aí o narrador avisa). Laço que nunca fecha quebra a confiança, e o público não volta.

## 6. Como pedir (o CTA)

O que os três virais analisados fazem, lido nas legendas:

| | Viral do jovem sem dinheiro | Viral do encontro | Viral da formatura |
|---|---|---|---|
| Quando pede | Dos 75 s aos 115 s, de 119 s | Últimos 10 s, de 92 s | Últimos 12 s, de 77 s |
| Como entrega a vez | "É aí que você entra" | "Agora entra você" | "Agora é com você" |
| O que a voz pede | Comentar uma letra | Comentar uma palavra | Comentar uma palavra |
| Custo da escolha | Uma opção pode perder tudo | Só uma das duas acontece hoje | Só uma das duas acontece amanhã |
| Promessa de volta | O prazo que falta | O próximo dia começa com a escolha | O próximo dia começa com a escolha |
| Seguir | Botão na tela, sem fala | Não aparece | Botão na tela, sem fala |

Os princípios (as frases acima são deles; as nossas saem do universo da série):

- **O pedido é um poder, não um favor.** Quem assiste recebe um papel na história. "Se gostou, curte" pede caridade; "quem decide é você" entrega a vez. É o gatilho de participação da §2.
- **Só no terço final.** Ninguém age por um personagem que ainda não conhece. O pedido vem depois do momento mais tenso, colado na escolha.
- **A voz pede uma coisa só no fim: o comentário.** O seguir aparece como botão na tela enquanto o narrador fala da escolha. Dois pedidos falados no mesmo instante disputam entre si.
- **A escolha tem custo e data.** Só uma das duas acontece, e o resultado tem lugar marcado: o próximo episódio começa com ela. É o laço aberto que traz a pessoa de volta.
- **Comentar é fácil.** Uma letra. Quanto menor o esforço, mais gente faz.
- **Cada ação pode ter um preço dentro da história.** Num dos virais, uma lista dá valor a seguir, curtir, salvar, compartilhar e comentar. Na nossa série isso é a regra de engajamento da `serie.md`: diga só o que ela diz. Salvar e compartilhar só entram se a regra der valor a elas.

## 7. Limites

- Isso tudo serve para contar bem uma história de ficção. Não invente urgência sobre coisas reais, não prometa o que a regra de engajamento da série não cumpre e não humilhe grupo de pessoas.
- Os números de blogs de marketing sobre "os 3 primeiros segundos" variam e não têm fonte primária. O que decide são as métricas do nosso episódio anterior (`roteiro.md` §8).

## Fontes

Achadas na pesquisa de 09/11/2026:
- Ritmo da fala e persuasão: revisão de 2024 no Journal of Nonverbal Behavior (https://link.springer.com/article/10.1007/s10919-024-00477-6), Miller e outros, 1976 (https://typeset.io/pdf/speed-of-speech-and-persuasion-48bx24hl8s.pdf) e o estudo de chamadas telefônicas (https://www.cbsnews.com/detroit/news/study-looks-at-persuasive-speech).
- Progresso já começado: Nunes e Drèze, 2006 (https://eurekalert.org/news-releases/904084).
- Prática de ganchos em vídeo curto, de blogs de marketing (direção, não prova): https://nestscale.com/blog/increase-tiktok-hook-rate.html, https://www.truefuturemedia.com/articles/science-of-short-form-video-hooks, https://blog.hubspot.com/marketing/psychology-hacks-for-making-engaging-videos.
- Sinais do algoritmo do TikTok, de guias de terceiros (o TikTok não publica pesos): https://socialpilot.co/blog/tiktok-algorithm.

Citadas de memória, sem link conferido nesta pesquisa (confira antes de citar em público): Loewenstein 1994, Zeigarnik, Kahneman e Tversky 1979, Baumeister e outros 2001, Small e Loewenstein 2003, Vandello e outros 2007, McGraw e Warren 2010, Norton, Mochon e Ariely 2012 e a regra de pico e fim de Kahneman.
