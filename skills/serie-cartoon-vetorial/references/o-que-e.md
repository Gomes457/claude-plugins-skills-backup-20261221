# O vídeo de referência

Arquivo: `referencia/video-referencia.mp4` (baixado do TikTok, 576×1024, 30 fps, 1 min 56 s, 23 cortes).
Analisado com `rea-video` (VLM Gemini em 20/23 cortes + revisão visual quadro a quadro de todos os 23).

## Em uma frase

Episódio 1 de uma minissérie interativa, **"15 DIAS PARA SALVAR A PADARIA"**: animação 2D vetorial feita por código ou template (bonecos recortados, motion graphics), narração TTS em português, legenda karaokê, chiptune de fundo, e um final em que o público escolhe nos comentários o que o personagem faz no próximo episódio.

## Como foi feito (conclusões e evidências)

| Camada | Conclusão | Evidência |
|---|---|---|
| Imagem | Animação 2D vetorial gerada por código / template (estilo Remotion ou HTML+SVG). Não é 3D, não é vídeo de IA, não é gravado. | Cores chapadas sem sombreado; geometria perfeita; bonecos se movem como peças rígidas, quadro a quadro a 30 fps (sem "um desenho a cada dois quadros"); piscar = troca da forma do olho; todos os rótulos entram com a mesma curva de "pulo"; HUD idêntico pixel a pixel entre cortes. |
| Origem provável | Código escrito com ajuda de IA. | Conta @ia_animadaa e selo "AI-generated" do TikTok em todos os quadros. |
| Voz | TTS masculina, jovem, clara, energética, "narrador de jogo de celular" (avaliação do Gemini; não confirmada por ouvido humano). | Fala contínua, só 3% do tempo em pausa. |
| Música | Chiptune / 8-bit de jogo de celular, ~125 BPM, sem voz, do início ao fim, abaixada sob a narração, fade out no final (Gemini). Provavelmente de banco de músicas. | Faixa de música separada com som constante baixo nas pausas da fala. |
| Efeitos | Pop em cada rótulo/badge, tique de relógio, impacto/fumaça (forno quebrando), carimbo (contas atrasadas), moeda / caixa registradora, notificação (prazo), moedas no final. | VLM + picos de áudio alinhados às entradas de texto. |
| Material real | Nenhum. O celular com "REC" e todos os ícones são desenhos. | — |

## Personagens

| Id | Nome | Aparência (para redesenhar igual) | Papel |
|---|---|---|---|
| C1 | Vó Neide | 72 anos, pele marrom, cabelo branco em coque, óculos redondos pretos grandes, blusa lilás de manga bufante, avental vermelho com bolso branco e linha tracejada, saia verde-escura, sapatos marrons | Dona da padaria em perigo |
| C2 | Rafa | Neto, 18 anos, pele marrom, black power preto, óculos redondos, moletom amarelo com pequeno "R" vermelho, bermuda azul, tênis | Quem vai tentar salvar (o "jogador") |
| C3 | Seu Jorge | Homem de meia-idade, pele marrom, cabelo crespo preto, bigode, camisa cinza, calça escura, braços cruzados | Dono do imóvel, dá o ultimato |

Anatomia comum: cabeça oval grande, olhos brancos enormes com pupila preta pequena, boca em traço, corpo e membros em bastões arredondados, contorno escuro uniforme, sem sombra. Figurantes (fila de clientes) são versões mini com cores lisas.

## Cenários e cartões

- **Rua de dia**: prédios em tons pastel, céu azul com nuvens brancas, asfalto cinza-escuro com faixa tracejada; padaria com toldo listrado vermelho e branco, placa "PADARIA DA NEIDE" e "DESDE 1984".
- **Interior**: parede creme, prateleiras de madeira cheias de pães, azulejo verde-água na parte de baixo, forno, relógio, janela, caixa registradora.
- **Rua à noite**: céu roxo com estrelas, prédios escuros com janelas acesas.
- **Cartões gráficos**: raios de sol vermelho-escuro (problema), raios de sol laranja (sonho/esperança), círculos concêntricos verdes (apresentação), campo verde com moedas, notas e pães caindo (regras de recompensa), roxo com letras A/B flutuando (fechamento), tela dividida A vs B.

## HUD

Topo, centralizado, em todos os quadros:
- Linha 1: `15 DIAS PARA SALVAR A PADARIA • EP. 1` (branco, contorno escuro).
- Linha 2: pílulas que **aparecem quando a narração revela o número**: verde `● CAIXA R$ 12,50` (desde o início), vermelha `DÍVIDA R$ 6.380` (entra em ~0:47), laranja `⌛ 15 DIAS` (entra em ~0:58).

## Roteiro transcrito (com tempos)

Trechos marcados com ~ foram reconstruídos das legendas na tela e podem ter pequenas diferenças de palavra.

| Tempo | Narração | Imagem |
|---|---|---|
| 0:00–0:04 | "Essa é a Dona Neide. Mas o bairro inteiro chama ela de Vó Neide." | Close da Vó Neide na rua; rótulo "DONA NEIDE" pula |
| 0:04–0:08 | "72 anos. 40 deles acordando às 4 da manhã pra fazer pão." | Corpo inteiro em fundo de círculos verdes; badge amarelo "72 ANOS"; relógio 4:00 |
| 0:08–0:13 | "Essa é a padaria dela, aberta desde 1984." | Fachada da padaria |
| 0:13–0:18 | "E esse é o Rafa, o neto. 18 anos, e cresceu literalmente dentro dessa padaria." | Rafa entra; rótulos "RAFA / NETO / 18 ANOS" |
| 0:18–0:22 | "Foi ali que ele aprendeu a andar, a fazer conta, e a roubar sonho da vitrine." | Interior; rótulos das memórias |
| 0:22–0:32 | "Mas há 6 meses abriu uma padaria de rede do outro lado da rua. ~Pão mais barato, café de máquina. A fila começou a sumir." | Transição de faixas; rua com a rival "PÃO DOURADO" (-50%, café); título vermelho "A CONCORRÊNCIA" |
| 0:32–0:35 | "Pra piorar, o forno velho quebrou duas vezes esse ano." | Cozinha; forno soltando fumaça; rótulo "QUEBROU 2X" |
| 0:35–0:47 | "Ficaram 3 meses de aluguel do ponto atrasados... No total, 6.380 reais de dívida." | Faixas; cartão raios de sol vermelho "CONTAS ATRASADAS"; contas carimbadas "ATRASADO" |
| 0:47–0:50 | "E no caixa? 12 reais e 50 centavos." | Caixa registradora "R$ 12,50" |
| 0:50–0:56 | "Hoje de manhã o Seu Jorge, dono do imóvel, passou na padaria..." | Vó Neide e Seu Jorge; rótulo "SEU JORGE" |
| 0:56–0:59 | "15 dias. Ou a dívida é paga, ou a padaria fecha." | Fachada; aviso "15 DIAS"; pílula laranja entra no HUD |
| 0:59–1:09 | "~A Vó Neide sorriu, disse que tava tudo bem. E depois chorou sozinha na cozinha." | Cozinha escurecida, Vó chorando |
| 1:09–1:13 | "~O sonho do Rafa: ver a fila dobrando a esquina de novo." | Raios de sol laranja; título "O SONHO DO RAFA"; fila de clientes pulando |
| 1:13–1:16 | "~Mas como salvar uma padaria com 12 reais?" | Rua à noite, Rafa preocupado |
| 1:16–1:29 | "~A partir de agora, você ajuda: cada seguidor vale 1 real pra padaria. Cada curtida, 50 centavos. Cada salvamento, 30. Cada compartilhamento, 10. E cada comentário, 5 centavos." | Campo verde com dinheiro caindo; lista "VOCÊ AJUDA ASSIM" montando linha a linha |
| 1:29–1:32 | "~Você não tá só assistindo. Você é cliente da Vó Neide." | Cartão troféu "VOCÊ É CLIENTE DA VÓ NEIDE" |
| 1:32–1:35 | "~E como o Rafa começa?" | Raios de sol laranja, Rafa pensando |
| 1:35–1:50 | "~A: pão na bike. Lucro pequeno, mas garantido. B: o bolo de fubá famoso da vó na internet. Pode viralizar... ou ninguém ver." | Tela dividida A (bike com caixa de pães, "LUCRO PEQUENO", "GARANTIDO") vs B (bolo, celular gravando, "PODE VIRALIZAR", "OU NINGUÉM VER"), badge "VS" |
| 1:50–1:56 | "~Comenta A ou B. Faltam 15 dias. A padaria da Vó Neide tá na sua mão." | Roxo com A/B flutuando; calendário "FALTAM 15 DIAS"; botão "SEGUIR + EP. 2" com mãozinha tocando |

## Números do ritmo (para copiar)

- 23 cortes em 116 s: média de 5,1 s por corte, 11 cortes por minuto. Nenhum plano passa de 12 s, e os longos têm elementos entrando o tempo todo.
- Legendas: cerca de 170 trocas, 1 a 3 palavras por vez.
- Elementos que "pulam" com som: ~1 a cada 2–3 s.
- Estrutura de tempo: apresentação 0–22 s (19%) · problema 22–59 s (32%) · emoção e sonho 59–76 s (15%) · regra de engajamento 76–95 s (16%) · escolha A/B e chamada 95–116 s (18%).
