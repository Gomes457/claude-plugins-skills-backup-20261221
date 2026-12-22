---
name: atacante-nonsense-3d
description: Faz shorts verticais de humor nonsense para a página @atacantetottimanmando: roteiro com gancho escolhido entre 10 de jeitos diferentes, motor de causa e efeito e detalhe âncora (Guia de Estudo do Mago), narração, mundo 3D low-poly com personagens cabeçudos no estilo do Mago, um cenário diferente por parte, legenda de uma palavra, títulos amarelos no topo, efeitos sonoros (banco CC0 + ElevenLabs) e sem música. Use quando o usuário pedir "vídeo do atacante", "vídeo nonsense", "igual ao buraco branco", "no estilo do mago" ou mandar um roteiro/áudio para virar vídeo desse tipo.
---

# Atacante nonsense 3D

**Antes de qualquer coisa, sempre leia o guia inteiro `references/guia_estudo_mago.md` (Guia de Estudo do Mago), em todo vídeo.**

Projeto-modelo pronto: `C:\Video\Atacante Vídeos\mae` (estilo mais novo, ver seção 10; Remotion 4 + @remotion/three, composição `Buraco`, 1080×1920, 30 fps).
Para um vídeo novo, copie a pasta `mae` (sem `out` e sem `node_modules`, que se reinstala com `npm ci`), troque a narração, as palavras, os cenários e as deixas. Não comece do zero.
Tema de futebol/estádio: copie `C:\Video\Atacante Vídeos\latim` (já tem estádio lotado com InstancedMesh, sala do VAR, vestiário com teto, pernas posáveis `legL`/`legR` no `Person`).
Luta, disputa ou "quem ganha": reaproveite da `geladeira` o ringue com torcida, a apresentação de lutador (nome gigante, faixas tortas empilhadas, card "CANTO AZUL · PODER", "VS", "QUEM GANHA?") e o HUD de jogo de luta (barras de vida com retrato, relógio, "ROUND 1", dano flutuante, "K.O. DUPLO"/"EMPATE"): `Presentation` e `Hud` em `src/Video.tsx`. Elenco pronto em `src/world.tsx`: Trump, Besta Fugana = o **Galo Farmador de Aura** do reel de referência (galo creme low-poly facetado, crista e barbela vermelhas, pernas longas, asas como braços, aura dourada; nunca um rato), fiscal, juiz.
Por que copiar e não criar do zero: a cópia já traz personagens, props, legenda, títulos, pílulas, confete, câmera, `sfx.py`, `stills.mjs`, config de render e `node_modules`, e fica independente (o vídeo anterior não é alterado).

## 1. Roteiro

- Estrutura da fórmula "Desmontando o Mundo" (`C:\Video\formula-desmontando-o-mundo.md`): "Se você quer [absurdo] … mas não tem [coisa] … então você [ação] … mas [problema] … esse é o [TERMO] …", até fechar o ciclo com "Parabéns, você [objetivo]".
- **Estrutura padrão (a do viral do Mago, ver 3b):**
  1. Gatilho cotidiano no frame 0 ("Se você…" / "Você…") que cria uma regra só.
  2. Até 4 atos de ~20 s, cada um num lugar comum novo (campo, vestiário, padaria, médico…), testando a mesma regra e fechando com "Esse é o [TERMO]" + título amarelo.
  3. Clímax surreal curto em que o narrador se contamina e fala igual ao personagem, e o personagem troca o figurino.
  4. Falsa vitória: "Parabéns, você [concluiu algo pequeno]… restam [o problema maior]".
  5. O CTA aplica a regra da piada, corta no meio da frase e o último quadro é o primeiro (loop).
  - Corte em toda fronteira de frase (~2,4 s) e close de reação em cada momento-chave.
- Humor nonsense brasileiro, gírias atuais. Pesquise memes e termos antes de usar. Exemplo: "The Choice" é o evento presencial de São Paulo de "farmar aura" (roda com plateia e jurados), não um programa de TV.
- **CTA novo em todo vídeo, nunca fixo, e sem bigodes** (o usuário mandou tirar os bigodes de vez em 06/12/2026; o Mago nunca repete e nunca fala de mãe; 11 CTAs transcritos em `referencia-estilo\licoes_mago_reels.md`). Começa com "Se você não seguir o atacante…" ou "Me segue agora…" e escolhe um destes tipos:
  - a regra da piada do vídeo ("Se você quiser ouvir os dois lados da história, segue o mago");
  - ameaça ou grosseria curta ("Me segue agora, ou eu vou chamar as autoridades");
  - no tom do vídeo (vídeo de palavra difícil, CTA de palavra difícil).
- **Loop obrigatório em todo vídeo:** o CTA corta no meio, em "porque…", e a última frase/quadro emenda na primeira do vídeo (o último quadro é igual ao primeiro). Escreva a última frase do roteiro para que, lida seguida da primeira, faça sentido.
- Não usar menores em contexto sexual ou romântico. Se o usuário pedir "minas de 16", avisar do risco de moderação e sugerir outra coisa.

## 1a. Gancho e escrita

**Regra de ouro medida (Ônibus Lotado, 16/12/2026: ~90 mil views, o maior do canal):** o mais absurdo vai **logo de cara**. Ordenar sempre do pior/mais absurdo para o mais leve (no Ônibus, a voadora de dois pés na senhora veio na dica 1, aos ~7 s) e mostrar um pedaço do absurdo já no quadro 0 ou nos 3 primeiros segundos. Nunca guardar o melhor para o fim. (análise do vidIQ de 10/12/2026 + comparação com os roteiros do usuário)

**Métricas dos 10 últimos Reels (vidIQ, 18/12/2026; Ônibus já com 602 mil views):**
- **O que viraliza é compartilhamento, não retenção.** Ônibus: 9,9 compartilhamentos a cada 100 views; "Anote 4 dicas": 5,9; o resto: 0 a 1,7. O Golus foi assistido quase igual ao Ônibus (35 s de média) e teve 0 compartilhamentos. Premissa tem que ser "manda pro amigo": situação de trabalho, ônibus, família ou escola que a pessoa reconhece e marca alguém.
- **Ninguém passa dos ~35 s de média** (21–35 s em vídeos de 63 a 108 s). O absurdo maior vai antes dos 10 s e a melhor piada antes dos 30 s. Ficar entre 60 e 80 s; acima de 90 s não ganha nada e derruba a % assistida.
- **27–33% saem nos primeiros segundos em todos; abrir anunciando "dicas" ("Ouça/Anote essas dicas") subiu para 35–39%.** Manter o formato de dicas, mas abrir com a cena absurda, nunca com o anúncio.
- Reel de teste: esperar 48 h antes de julgar.
- **Dicas numeradas absurdas são o formato vencedor** (os dois únicos Reels com muito compartilhamento). Mas da dica 2 em diante o molde "conceito absurdo, consequência, nome do termo" fica previsível: cada dica quebra o padrão de um jeito diferente (uma dá errado contra quem usa, outra traz de volta um personagem, a última vira o jogo).
- **Comentário não converte quando a pergunta só vem no fim** (0,8 comentário a cada mil views, igual à mediana): a pergunta de comentário vai também na legenda do post e na tela aos 30–40 s, além do fim.
- **Regras de compartilhamento (decididas com o usuário em 18/12/2026; ainda em teste no Faltar e no Elevador):**
  1. O alvo da piada é um **tipo de pessoa conhecido** (vizinho chato, amigo que nunca paga, tia do zap, colega que puxa assunto), nomeado no gancho ("Todo prédio tem aquele vizinho…"). Sem alvo, assiste mas não manda (Golus: 35 s de média, 0 compartilhamentos).
  2. **Não pedir envio, marcação nem comentário de uma palavra**, na tela, na voz ou na legenda. O Instagram disse em 2024 que não recomenda quem pede engajamento de forma explícita, e o Ônibus (9,9 compartilhamentos por 100 views) não pedia. No lugar: frase de identificação aos 25–30 s ("TODO IRMÃO JÁ OUVIU ISSO") e pergunta aberta no fim.
  3. Situação que acontece **toda semana** (ônibus, elevador, fila, grupo da família), não uma vez na vida (velório, prisão, abdução).
  4. As dicas são a **vingança que o espectador queria fazer** contra o alvo, não absurdo aleatório.
- **Concorrentes (18/12/2026, detalhe em `referencia-estilo/concorrentes_1712.md`):** o top do @voce.sabeu (504 mil, 3D cartoon igual ao nosso) é vingança contra "aquele amigo desgraçado"; o 2º (111 mil) usa "Você [situação constrangedora]. A maioria faz X. ERRADO! O certo tem 3 etapas". Os flops dos três perfis (Mago, voce.sabeu, chapadoerva) abrem com tema abstrato/de nicho ou com objeto sozinho no quadro 0. Regra: situação constrangedora do dia a dia com uma pessoa-alvo que dá para marcar, gente num lugar reconhecível no quadro 0, e o "A maioria faz X. ERRADO!" como opção de gancho de contradição.

**Problema medido:** os Reels abriam com "Se…"/"Depois…" e o boneco parado; a 1ª piada visual só vinha aos 6–25 s e 25–33% saía nos 3 primeiros segundos.

- **Gancho como o Mago (conferido em `licoes_mago_reels.md` e `estilo_mago.md`):** ele NÃO abre pelo desfecho. Abre com "Se você…"/"Você…", mas a **primeira frase já é uma piada completa** ("Se você cortar o barranco, não vai ter uma garagem, vai ter um carro enterrado") e há **ação na tela desde o quadro 0** (nunca boneco parado olhando o nada). A 1ª piada visual tem que cair nos 3 primeiros segundos. Abrir pelo desfecho (sugestão do vidIQ) fica como teste A/B, não como regra.
- **A primeira palavra na tela é a piada:** título-piada no quadro 0 ("AMARELO PRO AMARELO", "QUEM TE CONTOU?"), não um rótulo neutro.
- **Duração:** cortar o ato mais fraco em vez de encurtar tudo; ficar entre 60 e 90 s (guia do Mago), mirando ~75–85 s (o vidIQ sugeriu 60–75 s; no Mago hits e flops têm a mesma duração, o que derruba é ato que não escala).
- **O usuário escreve os roteiros; eles são melhores que os meus.** Ao escrever ou revisar, seguir o que faz os dele funcionarem:
  1. Plantar e colher: uma piada do começo volta como virada do fim (o botão "APITAR MAIS ALTO" que a placa "NÃO APERTAR" aperta).
  2. Lógica torta mas lógica: a regra se volta contra quem a usa ("resistente a tudo, menos à madeira", "desconto gera taxa de negociação"), nunca absurdo aleatório.
  3. Cada frase vira uma imagem desenhável (pregos fugindo e cercando o vendedor), nada de "ele fica confuso".
  4. Não explicar a piada; cortar logo depois dela.
  5. Detalhe específico ("R$ 9.999", "pregos espaciais", "aluguel adiantado"), nunca o genérico seguro.
- Em lote: o usuário manda roteiros (ou escolhe entre ~10 premissas de uma linha que eu proponho) e eu faço a produção.

## 1b. Guia de Estudo do Mago (PDF lido inteiro em 14/12/2026)

Texto completo (convertido com markitdown) em `references/guia_estudo_mago.md` desta skill (cópia também em `C:\Video\Atacante Vídeos\referencia-estilo\guia_estudo_mago_completo.md`); resumo em `guia_estudo_mago.md`. Onde o guia bate com uma regra do usuário acima, vale a do usuário (ex.: loop obrigatório, sem música, CTA sem bigodes).

**Antes de escrever (ordem de trabalho do guia):**
1. **10 ganchos de pelo menos 5 jeitos diferentes** para a ideia, depois escolher 2 e passar no teste. Os 12 jeitos são:
   - pergunta impossível;
   - promessa ousada;
   - contradição;
   - erro comum;
   - número específico;
   - cena impossível;
   - no meio da ação ("— e foi assim que…");
   - E se…?;
   - segredo;
   - desafio ou prazo;
   - mistério;
   - promessa + obstáculo.
   - O "Se você quer X, mas Y…" é só o último jeito, e muitas páginas já usam: não abrir sempre com ele. O melhor gancho mistura dois jeitos.
   - Ao propor, mostrar ao usuário 5 ganchos de tipos diferentes.
2. **Regras do gancho:**
   - uma frase de até 10–12 palavras, que cabe em ~4 s lida em voz alta;
   - concreta e visual;
   - abre uma pergunta;
   - tem surpresa ou contraste;
   - zero preâmbulo;
   - texto na tela desde o quadro 0.
   - Teste: alguém que vê por 2 s sabe dizer "o que ia acontecer?".
3. **Esqueleto em 3 linhas** (começo, meio e fim). Se lido em voz alta não dá vontade de saber o fim, trocar a estrutura.
   - Estruturas: mistério e revelação, contagem, tentativas e solução, antes e depois, causa e efeito, jornada curta, E se. Misturar.
4. **Motor:**
   - o vídeo inteiro é uma pergunta que só fecha no fim;
   - cada cena tem motivo para a próxima: se dá para trocar de lugar, está solta;
   - respostas parciais abrem perguntas novas;
   - variar o ritmo (cena tensa e leve, longa e curta);
   - callbacks;
   - o final cumpre ou reinterpreta o gancho.
5. **Detalhe âncora (um por vídeo, mais de um dilui):**
   - tipos: frase marcante que vira bordão, detalhe reconhecível da vida real, pergunta implícita, personagem/objeto que volta, "isso é a cara do fulano";
   - fica no meio ou no fim, com uma pausa curta depois;
   - **escrito na tela em amarelo**;
   - a pergunta aberta do fim é amarrada a ele ("Qual é o seu?").
   - Para escolher: listar 10 candidatos, marcar os 2 melhores e decidir com o usuário.
6. **Replay:**
   - densidade de piada;
   - um detalhe escondido no cenário que só aparece na 2ª vez;
   - final que reinterpreta o começo;
   - loop com o último quadro idêntico ao 1º (frase final forçada repetindo o gancho atrapalha: a emenda tem que soar natural).

**Duração e texto para a voz:**
- 60–90 s, a ~2,7 palavras/s (60 s ≈ 160 palavras, 75 s ≈ 200, 90 s ≈ 240). Contar as palavras antes de gerar a voz.
- Frases curtas, uma ideia por frase.
- Números por extenso quando a pronúncia importa. Reticências onde a pausa respira, ponto onde a ideia fecha.
- Sem título, negrito, emoji, colchete ou nota.
- Nome inventado: testar a pronúncia; se errar, escrever como se fala.
- O texto que vai para o ElevenLabs é exatamente o da legenda: se mudar uma palavra depois, refazer o `words.ts`.
- **Checklist antes da voz:**
  - o gancho cabe em ~4 s;
  - palavras contadas;
  - CTA no fim;
  - pronúncias conferidas;
  - âncora no meio ou no fim;
  - lido em voz alta sem travar;
  - mesma voz e mesmas configurações;
  - roteiro final salvo em arquivo.

**Elenco e continuidade:**
- Papéis:
  - protagonista: o Atacante, fixo;
  - 2–3 recorrentes com função clara;
  - obstáculo: muda a cada vídeo;
  - figurante: aparece uma vez e não se repete.
- Não saturar recorrente: trocar o elenco de apoio a cada saga.
- Nada que sugira criança (público jovem/adulto). Sem política nem marca polêmica.
- Personagem que some sem ninguém notar não precisa existir.
- Manter `C:\Video\Atacante Vídeos\canon.md`, atualizado a cada vídeo pronto (mostrar o texto ao usuário antes de salvar):
  - fatos já acontecidos;
  - proibidos (arcos já usados, personagens saturados);
  - lugares e objetos;
  - sagas ativas e o próximo gancho.
  - Consultar antes de escrever. O que aconteceu num vídeo vale no próximo.
- Sagas de 3–5 episódios, com o gancho do próximo no fim do anterior.
- Marcos de seguidores viram episódio especial. Quebrar a 4ª parede com o CTA de vez em quando.

**Regras como o guia manda escrever:** todo erro corrigido vira regra nesta skill com número, exemplo ou proibição clara ("corte a cada 1,5–2,5 s", nunca "fique mais dinâmico"), mostrada ao usuário antes de salvar.

## 2. Narração

- ElevenLabs, sempre voz **Will - Deep** (`CstacWqMhJQlnfLPxRG4`) e sempre modelo **eleven_v4** (`creative_generate_speech`, 1 tomada, ~1.500 créditos para ~100 s).
- O CTA final acompanha o tom do roteiro (se fala difícil, o CTA também fala difícil).
- Depois de gerar, cortar silêncios e respiros maiores que 0,3 s antes de transcrever (ffmpeg `silenceremove`), conferindo que nenhuma palavra foi comida.
- Transcrever com Whisper (`whisper narracao.mp3 --model small --language pt --word_timestamps True`) e gerar `src/words.ts` com `[palavra, início, fim]` em Title Case.

## 3. Visual (medido da Aula Bônus do Mago)

**Protagonista:** o mascote **Atacante** (`<Atacante />` em `src/props.tsx`: camisa azul royal com 9, "TOTTIMAN 9" nas costas, faixa e braçadeira amarelas, meião amarelo) é o "você" da narração em todo vídeo, salvo quando o roteiro pede outro principal.

**Títulos amarelos grandes:** só nas definições "Esse é o …".

**Expressão e animação (pedido do usuário em 10/12/2026: o Atacante tinha pouca expressão; implementar no `Person` do `projeto` antes do próximo lote e mostrar uma folha das 6 expressões para aprovação):**
- Expressões no estilo do Mago (conferido em `referencia-estilo/mago_reels/story_sheet.jpg`; o usuário reprovou olho fechado em risquinho e bochecha rosada em 10/12/2026): **olhos sempre bolinhas pretas redondas com brilho, nunca fechados nem risquinho; sem bochecha rosada, sem lágrima**. A expressão vem só das sobrancelhas (V na raiva, levantadas no susto, caídas no medo/choro), da boca escura (arco, reta, torta, oval aberta) e de elementos por cima ("?" amarelo, gota de suor).
- Corpo: squash & stretch (amassa antes de pular, estica no ar), antecipação antes de cada ação, cabeça que inclina no "?" e balança ao concordar, poses-chave (braços pra cima, mão na cabeça, apontar, tremer) e respiração quando parado.
- **Já implementado no `projeto` (10/12/2026)**, sobre o personagem real da Geladeira (`props.tsx` copiado dela; o código da cabana/encontro se perdeu): `face="feliz|choque|raiva|medo|convencido|chorando"`, `blink`, `pose="comemora|desespero|aponta|treme|pensa"` (props explícitos de braço ganham da pose) e `t={t}` para respiração e tremor. Folhas: composições `Expressoes` e `Poses` em `Personagem.tsx`. Squash/antecipação usam os props `squash` e `jump` que já existiam.
- Push-in rápido da câmera em cada troca de expressão.
- No roteiro, marcar a expressão na palavra-chave (`[choque]` em "explode"): toda piada ganha uma reação no rosto.

**Personagens** (`Person` em `src/props.tsx`):
- cabeça grande geodésica (`Ico`, icosaedro detalhe 2, r 0.42), com facetas triangulares pequenas e não faixas de esfera UV;
- sem pescoço: o topo da camisa é uma cúpula arredondada e a cabeça afunda nela;
- olhos: bolas pretas sem branco (r 0.075) que saltam da cara (visível de perfil). Sobrancelhas: caixas grossas marrom-escuras (0.05 de altura). Nariz: bola cor da pele (r 0.065) que também salta. Boca: retângulo vinho colado no rosto;
- cabelo tigelinha (`HairCap`): domo que cobre o topo e a nuca, desce nas laterais até a altura dos olhos, franja reta logo acima das sobrancelhas. Nunca usar esfera achatada (a pele vaza no topo);
- camiseta com manga bufante (bola na cor da camisa no ombro), braço de pele fino, mão de bola, short largo, perna de pele e sapato marrom de caixa;
- só quem usa terno (`jacket`) tem braço e calça de tecido.

**Cenários:**
- Um lugar diferente para cada parte da história, com céu e luz próprios (`moodAt` em `src/Video.tsx`): noite roxa com lua para o evento, dia azul para o bairro, pôr do sol para a Marginal, fim de tarde para a padaria.
- Só repetir o lugar quando a história volta para ele (ex.: começa e termina na The Choice).
- Cada lugar tem chão próprio e fundo próprio (skyline, prédios, postes, plateia).

**Legenda:**
- uma palavra por vez, Poppins 800, 96 px, branca, contorno preto grosso (`WebkitTextStroke 16px #000` + `paintOrder: stroke fill`) e sombra `0 6px 0 #000`, centralizada a 68% da altura;
- quando um título está na tela, a palavra da legenda que faz parte dele fica amarela (`#ffc93c`). As outras continuam brancas.

**Títulos:**
- um em cada parte, no topo (7%), Poppins 900, 92 px, amarelo `#ffc93c` com contorno roxo-escuro `#2a1650`;
- quebra em até 2 linhas, leve rotação de −3° e entrada com pop.

**Rótulo do CTA:** "SEGUE O ATACANTE" só aparece no instante em que a narração fala; nunca antes.
**Zona segura:** nada importante no rodapé nem na lateral direita (botões e legenda do post).
**Ritmo:** corte a cada 1,5–2,5 s do vídeo final, nenhum plano acima de 2,5 s (seção 10). Close para reação, plano aberto para escala.
**Som por evento:**
- whoosh na troca de cena;
- pop no rótulo;
- buzzer ou "ploc" no X vermelho;
- fita voltando no ⏪;
- aceleração com tique-taque no ⏩;
- fanfarra curta com confete no Parabéns.

**Extras:** balões brancos de fala, pílulas de rótulo (texto 52 px, bem legíveis), ▶▶ / ◀◀ de VHS e confete no clímax. Não usar tela de erro, barras coloridas ou "ERRO 404".

**Lógica da cena** (correções do usuário no vídeo "Golus Maximus"):
- Toda consequência precisa da causa na tela antes: falta só depois de mostrar o lance (adversário com a bola, carrinho, ele se joga), cartão só depois da falta.
- Revisão de lance = cena do VAR no estilo do impedimento semiautomático: mundo azul, bonecos cinza sem rosto congelados no lance, linhas verticais brancas e vermelhas mostrando o vão, faixa "VAR | CHECANDO…" que vira o veredito (verde se a seu favor).
- Objeto só aparece onde faz sentido: o livro fica no banheiro, não entra em campo. Objeto na mão tem que estar na pegada certa (sem atravessar braço) e texto em objeto 3D pequeno vira só traços.
- Cenário fechado tem teto. Estádio tem arquibancada em degraus, cadeiras, parede, cobertura e torcida lotada ombro a ombro (InstancedMesh, ~3 mil pessoas), nunca bonecos espaçados.
- Algo que "vai embora" (bola indo pro Catar) tem que ficar no quadro: mover de lado, não para trás do gol ou da câmera.

**Regras medidas da referência** (detalhe em `referencia-estilo\estilo_mago.md`):
- Tudo entra com pop (back-out) no começo da frase que cita a coisa. Nada aparece antes de ser citado.
- Personagem paródia mantém a marca visual da pessoa real (ex.: viseira vermelha + camiseta com "E" para o Enaldinho).
- Câmera (estilo antigo; os Reels atuais do Mago usam corte seco a cada 1–3 s, ver 3b): plano contínuo; a cada ~3 s um movimento rápido (6–15 frames, easeInOut forte) para uma pose nova, depois deriva lenta (~3%/s). Troca de lugar = voo de 15–40 frames. Pose padrão 3/4 alta, FOV ~50.
- Títulos ~2,2 s, pop de 6 frames com overshoot, sem pílula repetindo o título.
- Rebobinar só quando o roteiro tem uma falha que é desfeita: "Mas…" → a falha acontece na tela (~1,2 s) → rebobinar → "Então você…" tenta outra coisa. Se o "mas" só gera uma consequência que continua valendo, não use rebobinar (deixe `RW` vazio). Nunca ponha o rebobinar na própria palavra "Mas".
- Rebobinar igual ao do Mago (já está no `projeto`, componente `Rewind` em `Video.tsx`; só ponha em `RW` o segundo em que cada um começa): 0,6 s, o mundo volta 1,2 s (2x), véu branco de 10%, 20–25 linhas brancas finas que mudam de lugar a cada 2 quadros, fade de 2–3 quadros e som de fita voltando de 0,6 s.
- ◀◀ branco em y 21,5% com linhas de fita; ▶▶ amarelo #FACF1E em x 84% / y 17%.
- Checklist de QA: nada sobre rostos, sujeito sempre no quadro, nada atravessando corpo ou chão, nenhuma cabeça tapando a câmera, nenhum objeto passando rente à lente.

**Câmera no código (`CAM` em `src/world.tsx`) e erros de enquadramento já vistos:**
- Cada chave tem `t`, `p`, `l`, `fov` e as opções `cut` (corte seco), `track` (vai suavemente desta pose até a próxima durante todo o intervalo; use para seguir objeto que anda) e `still` (sem deriva).
- Loop: a última chave é a mesma pose do quadro 0 com `still: true`; o cenário do fim fica igual ao do começo (objeto que surgiu depois do início tem que ter sumido) e o card de CTA sai antes do último quadro.
- O quadro vertical é estreito: a meia-largura visível é ≈ distância × tan(fov/2) × 0,56. Objeto que anda de lado sai do quadro; use `track`.
- Objeto que entra num túnel ou atrás de algo some: enquadre a entrada, não o meio.
- Placa na mão some atrás da cabeça grande: confira qual braço está do lado da câmera e enquadre mais alto e mais aberto.
- Personagem que cai para trás sai do quadro: filme a queda ao longo dos corpos (da ponta do ringue), não de frente.
- Câmera rente ao Atacante põe a mão dele como borrão na lente: afaste a câmera para o outro lado do objeto.

## 3b. Lições dos Reels do @magopaulobrificado (análise de 06/12/2026)

Detalhe completo em `C:\Video\Atacante Vídeos\referencia-estilo\licoes_mago_reels.md`.

**O que faz bombar** (o piso dele é ~20 mil, os hits fazem 100–200 mil e o viral fez 2,7 mi; a duração não separa, todos ficam entre 80 e 110 s):
- Premissa cotidiana que se entende em 1 s: "Você achou um Dostoiévski na rua…" (2,7 mi), "Se seu vizinho constrói um parque no quintal…" (195 mil). O Golus Maximus (ler o regulamento da FIFA e virar pedante) é parente direto do hit.
- Os flops (15–22 mil) têm premissa abstrata ou de nicho (gnosticismo, recursão/metalinguagem), muito tempo em cenário escuro, dependência de piada antiga do canal e CTA de venda.
- O absurdo cresce em cadeia de causa e efeito, passando por lugares comuns (rua, padaria, consultório). Fica surreal só no clímax e fecha em loop com o começo.
- Abrir com "Se você…" / "Você…" e ação desde o frame 0. A legenda do post não dá alcance.

**Construção da história do viral** (Dostoiévski, 101 s; detalhe ato a ato em `licoes_mago_reels.md`):
- 4 atos de ~20 s, cada um num lugar comum novo (praça, padaria, médico, surreal), e cada um fecha com "Esse é o [TERMO]" e título amarelo.
- Uma regra só escalando: procurar uma palavra gera mais palavras, falar difícil gera não ser entendido, o médico encaminha e encaminha.
- No clímax o **narrador se contamina** e fala igual ao personagem; o personagem muda o figurino (cartola, monóculo, bigode).
- **Falsa vitória** ("Parabéns, você concluiu… a primeira frase. Restam 600 páginas.").
- O **CTA usa a regra da piada** ("Não sabe o que é imprescindível? Procura no dicionário, porque…"), corta no meio da frase e o último quadro é igual ao primeiro (loop).
- Corte em toda fronteira de frase (~1 a cada 2,4 s) e close de reação em cada palavra difícil.

**Visual atual dele:**
- Corte seco a cada 1–3 s, com push-in rápido nas reações.
- Cenários diurnos e claros.
- Legenda de uma palavra, título amarelo nomeando cada fenômeno inventado e onomatopeias amarelas (TOC!, POF!, PLOFT!).
- "?" amarelo sobre a cabeça, X vermelho no rosto no erro, confete com "PARABÉNS!".
- CTA de piada no topo, sem venda.
- Elenco secundário fixo e reaproveitado entre vídeos (médico, padeiro, Pombo Prefeito). No Atacante: juiz, técnico, adversário.
- O vidIQ achou trilha baixa, mas o rea-video não detectou música no viral (25 SFX, 20 deles em pops de texto). Aqui **continua sem música**.

**Personagens que não são pessoas:**
- São feitos com as mesmas primitivas dos humanos: icosfera facetada, caixa, cilindro e cone, com flat shading e 1–2 cores chapadas.
- **Pombo Prefeito:**
  - corpo de icosfera cinza em pé como gente, anel verde-escuro no pescoço e cabeça menor;
  - olhos esbugalhados de esfera branca com pupila preta (diferente do olho todo preto dos humanos);
  - bico de cone laranja, asas de esferas achatadas e pernas de cilindro rosa;
  - faixa presidencial verde com listra amarela.
- **Vacas:** só caixas brancas, manchas de placa preta, focinho rosa em caixa e chifres de cone, 40 duplicadas em grade, com Crocs.
- **Gato oco:** um barril de madeira. **Lua e planetas:** esfera com o mesmo kit de rosto dos humanos.
- Regra: forma primitiva reconhecível, mais o kit de rosto se for personagem, mais **um acessório humano/oficial** que é a piada (faixa, Crocs, crachá).
- Apresentar com título amarelo (POMBO PREFEITO, 40 VACAS). Para quantidade absurda, duplique o mesmo modelo (InstancedMesh).
- Ideias para o Atacante: bola com rosto e braçadeira de capitão, trave com crachá de "Juíza Auxiliar", 40 cones de chuteira.

## 3f. Lições da @terezaedicoes (análise de 18/12/2026)

Detalhe em `C:\Video\Atacante Vídeos\referencia-estilo\tereza\comparacao_1812.md`. Os Reels DggjXUeh2px (3c) e DgL1XS6hAly (3d) também são dela.

**Números (12 últimos Reels de cada):** mediana de 203 mil views com 20 mil seguidores (pior 71 mil, melhores 1,2 e 1,4 mi). Mago: 46 mil. Atacante: 3,1 mil, com um pico de 635 mil (Ônibus).

**O que ela faz:**
- **Série com família fixa:** você (careca), a irmã que grita "PAAAAAI!", o pai bravo de bigode e a mãe. Os dois maiores vídeos são da mesma saga ("mentalista" / "mente lisa").
- **Uma história só por vídeo**, com objetivo e risco de ser pego (fugir para nadar e voltar antes do jantar), não lista de dicas. Fica-se até o fim para saber se deu certo.
- **Premissa de irmão ou família que todo mundo viveu:** "Você enterrou sua irmã na areia", "Sua irmã ronca no seu quarto", "A filha do vizinho humilhou a sua irmã".
- **Absurdo já nos primeiros 4 s:** irmã enterrada, siri beliscando, "NHAC!" e depois o grito.
- **Tensão desenhada na tela:** relógio com a hora do plano, quadro "IDEIA 1 / IDEIA 2" com X vermelho, mapa do caminho, anéis de som no grito.
- **Áudio sem buraco:** 0–1% de silêncio, contra 11–21% nos nossos. Pôr sempre ambiente baixo sob a narração (`73_ambiente_casa.mp3`; é efeito, não música).

**Roteiro do vídeo de 1,4 mi (`DgTUUS4hLn_`, transcrito inteiro em `referencia-estilo\tereza\DgTUUS4hLn_.txt`; 176 s, 833 palavras, 4.7 palavras/s):**
1. Travessura e castigo: enterra a irmã, o siri belisca, ela grita, castigo até o jantar.
2. Objetivo com hora marcada: nadar com o amigo às três e voltar antes do jantar.
3. Regra absurda do obstáculo: a irmã não vigia você, vigia **o brilho da sua careca**.
4. Ideia 1 falha (travesseiro não brilha), ideia 2 falha (o amigo tem cabelo), ideia 3 funciona (bola de praia amarela com protetor solar).
5. Teste dá errado (a janela range, ela grita "Pai!") e é consertado com o mesmo protetor solar.
6. Quase é pego três vezes; o pai sempre olha e vê a "careca" no travesseiro.
7. Falsa vitória: o castigo acaba e ninguém percebeu.
8. O detalhe plantado pega você: gastou o protetor na bola e na janela, e a careca queimou com a marca dos óculos.
9. Fecha abrindo o próximo: "essa guerra já tinha encerrado, mas você iniciou tudo de novo".

**Roteiro do vídeo de 1,2 mi (`DgIoMQHhlgM`, transcrito em `referencia-estilo\tereza\DgIoMQHhlgM.txt`):** continua a briga do episódio anterior (o pai arrancou seu cabelo, o celular ficou com a irmã). Você faz coisas estranhas sem explicar (camisa 9, flor laranja, nove balas), aposta que lê mentes, acerta três desafios cada vez mais impossíveis e só no fim revela o truque (espelhos e "efeito pré-ativação"). Mistério plantado no começo, resposta no final, e o espectador sai sabendo uma coisa de verdade.

**Ritmo da fala:** ela fala 4,7 palavras por segundo no vídeo de 1,4 mi; nós, 2,9 na Mãe e 2,8 no Ônibus. Cabe muito mais história no mesmo tempo. Ainda não testado no Atacante: a regra de ~2,7 palavras/s continua até um teste.

Copiar a estrutura, nunca a história: um objeto só (aqui, o protetor) resolve o problema no meio e entrega você no fim.

**O que não explica a diferença:** quantidade de cortes e movimento (estamos na mesma faixa) e duração (os dela têm 130–177 s). A meta de 60–90 s do Atacante continua até um teste provar o contrário.

**O que mais separa o nosso hit dos outros é o compartilhamento:** Ônibus e "Requeiro" tiveram os mesmos 35 s assistidos; o Ônibus teve 63 mil compartilhamentos e 635 mil views, o "Requeiro" teve 0 e 2,2 mil.

## 4. Efeitos sonoros (sem música de fundo)

- **Primeiro o banco CC0** `C:\Video\Atacante Vídeos\Banco de Efeitos (CC0)` (Wyzowl SFX Kit, 320 sons, uso livre, sem crédito). Escolher pelo `catalogue.md` e alinhar pelo `sync.at` do `sounds.json`:
  - whoosh, pop, ding, digitação, estática, power up/down;
  - `whoosh-medium-hard` em toda troca de lugar;
  - `swish-soft` em todo título.
- **Autonomia (pedido do usuário):** não perguntar antes de fazer os efeitos. Banco CC0 primeiro; o que não existir no banco, gerar direto no ElevenLabs **sem pedir confirmação de custo**. Depois de gerar, medir e ouvir cada arquivo (duração útil, pico, chiado, corte no começo); se ficar de baixa qualidade, gerar de novo com prompt melhor. Salvar sempre em `Efeitos Sonoros\NN_nome.mp3` para reaproveitar nos próximos vídeos.
- **Em geral, neste projeto: corrigir os problemas encontrados e só depois contar o que foi feito.** Não parar para perguntar sobre correções óbvias (publicar no Instagram continua precisando de aprovação).
- **Depois o ElevenLabs**, só para o que o banco não tem (espirro, pombo, latido, geladeira, ovo quebrando, coral, buzina). Usar o conector MCP: `creative_create_flow`, depois `creative_generate_in_flow` com node `sfx`, depois `creative_get_generations`. Custa ~17 créditos por efeito. Ele ignora a duração pedida, então o `sfx.py` corta o silêncio inicial, apara e faz fade.
- Não há chave da API no registro: `python sfx.py gen` falha; gere sempre pelo MCP e baixe a URL.
- Os gerados ficam em `Atacante Vídeos\Efeitos Sonoros\NN_nome.mp3`.
- Mixar com `python sfx.py mix`: `amix normalize=0`, `loudnorm I=-14 TP=-1.5` e `alimiter 0.84`. Meta: pico ≤ −1 dB e cerca de −18 a −16 LUFS (medido no último: −16,3 LUFS, pico −1,5 dB).

## 5. Render e conferência

**Prévia ao vivo primeiro (Remotion Studio no navegador do app).** Não renderize para achar erro:
- Ponha em `C:\Video\Atacante Vídeos\.claude\launch.json` uma configuração `studio` com `cmd /c "cd /d <pasta> && npx remotion studio --port=3000 --no-open"` (porta 3000) e abra com `preview_start`.
- Ela recarrega sozinha a cada arquivo salvo. Para conferir um momento, clique na timeline (ou digite o tempo) e tire screenshot; a primeira screenshot depois de pular às vezes estoura o tempo, é só tentar de novo.
- Monte e corrija cena por cena na prévia (enquadramento, objeto fora de quadro, legenda sobre rosto). Só depois de tudo certo faça o render final.
- Para uma folha de contato de muitos momentos, `node stills.mjs 0 4.5 8.6 ...` (um bundle e um navegador para todos os quadros, bem mais rápido que vários `remotion still`).

```
npx remotion render Buraco out/video_sem_sfx.mp4
python sfx.py mix
```

- `npx remotion still` reempacota a cada chamada (lento); use a prévia ao vivo ou o `stills.mjs`.
- Se o render falhar com timeout em `set-props-and-env`, repetir com `--timeout=120000`. Confira se o render terminou antes do `sfx.py mix`, senão ele mixa o vídeo antigo.
- Antes do render completo, conferir cada cenário na prévia ao vivo (ou com `stills.mjs`):
  - rosto e cabelo;
  - legenda e título sem sobreposição;
  - cada lugar diferente.
- Depois medir com `ffmpeg -af ebur128=peak=true`.
- Conferir quadro sem render: no Remotion Studio aberto no navegador interno, `window.remotion_setFrame(Math.round(T*30),'Buraco')` (javascript_tool), esperar ~2,5 s e tirar screenshot. Depois de editar `world.tsx`, recarregar a página (navegar de novo para `/Buraco`) antes de olhar.
- O `stills.mjs` abre o Chrome com `gl: 'angle'` (igual ao `remotion.config.ts`); sem isso dá timeout ao conectar no navegador.
- **Acentos:** nunca edite arquivo com `Get-Content`/`Set-Content` do PowerShell 5.1 (lê UTF-8 como ANSI e grava "Ã"). Use a ferramenta Edit ou Python com `encoding='utf-8'`. Se acontecer, conserte com `s.encode('cp1252').decode('utf-8')`.

## 5b. Verificador de colisão (ideia do usuário, 18/12/2026): obrigatório antes de todo render

`node check.mjs` percorre o vídeo inteiro sem renderizar (mede a cada 0,1 s, ~30 s no total) e lista o segundo, as duas peças e o tamanho do erro:
- **colisao**: uma peça entra 4 cm ou mais em outra, dentro do quadro;
- **z-fighting**: duas faces de cores diferentes no mesmo plano e visíveis para a câmera;
- **camera**: algo tapa metade ou mais do rosto de quem está virado para a câmera.

No vídeo da mãe achou 24 colisões que a conferência por quadros e o crítico não viram (a TV atravessava a parede em vez da janela). Só renderizar com as três listas em zero, ou com cada item que sobrar explicado ao usuário.

**Ordem:** `check.mjs` em zero, depois `stills.mjs` para olhar, depois o render, depois o crítico. Ele não julga se a cena ficou bonita ou se a piada se entende.

**Instalar num projeto** (o da `mae` já tem tudo; copiar dela é o mais fácil):
1. `scripts/check.mjs` desta skill vai para a raiz do projeto e `scripts/check.tsx` para `src/`.
2. Em `src/Root.tsx`: `<Composition id="Check" component={Check} durationInFrames={1} fps={30} width={90} height={160} />`.
3. No fim da `Scene`, embrulhar cada elemento de `els` em `<group key={k} name={'#' + k}>`, onde `k` é a `key` dele. Sem o `#` a peça é ignorada.
4. Em `props.tsx`: `name="cabeca"` no grupo da cabeça (sem ele o teste de câmera não acha rosto), `bracoE`/`bracoD`, `perna`, e a prop `n` no `Box` para nomear móveis (`cama`, `parede`, `janela`).
5. Em `check.tsx`, ajustar `OK` (contatos de propósito: sentar na cama, segurar, objeto que quebra a janela) e `SETS` (as `key` dos cenários). Nunca pôr em `OK` só para zerar a lista.

**Limites:** peça redonda é tratada como caixa 15% menor, então um raspão pode escapar. Peças da mesma pessoa não são comparadas entre si.

## 6. Dicas de postagem (da Aula Bônus)

- CTA no fim do vídeo (seguir a página) e CTA no comentário fixado.
- Frequência de 1 a 2 vídeos por dia.
- No Instagram, publicar como **Reels de teste** (mostra primeiro para quem não segue) para crescer a base.
- Padrão de publicação (decidido pelo usuário em 06/12/2026): sempre **Reel de teste** e **sem** o selo de "conteúdo feito com IA". Pela vidIQ: `vidiq_video_upload` com `localFile`, depois `vidiq_instagram_publish_reel` com `trialParams.graduationStrategy = SS_PERFORMANCE` e sem `isAiGenerated`. Atenção: em 06/12/2026 o Instagram recusou o Reel de teste pela vidIQ (Meta código 10, subcódigo 2207081, o app não tem permissão para Reel de teste). Não tentar de novo sozinho: perguntar se publica como Reel normal ou se o usuário posta o de teste pelo app do Instagram. Na Geladeira Nuclear ele não achou a opção de teste no app e postou como Reel normal (a opção só aparece em conta profissional e com o app atualizado). **Desde 16/12/2026 a conta tem Reels de teste no app:** postar os novos como teste pelo app (ou pela vidIQ, se a permissão passar), e só soltar para os seguidores os que forem bem entre não seguidores.
- Legenda do post: mandar **10 opções** de uma linha no estilo do Mago, sem emoji, e o usuário escolhe. Publicar só depois do OK dele. Nada de "bigodes" na legenda nem no comentário fixado (reclamação do usuário em 06/12/2026): o texto puxa o tema do próprio vídeo.
- **Pasta organizada:** cada vídeo pronto fica em `C:\Video\Atacante Vídeos\Vídeos prontos\<Nome do vídeo>\` com `<Nome>.mp4`, `<Nome> (celular).mp4` (720×1280, 2000k, abaixo de 30 MB para mandar no celular) e `legendas.txt` (as 10 opções, uma por linha). O `FINAL` do `sfx.py` de cada projeto já grava ali. Áudios e logs avulsos vão para `Arquivos soltos\`.
- **Postador de Reels de teste:** `Abrir postador.bat` abre `postador/postador.py` (http://127.0.0.1:8765), que lista os vídeos dessa pasta e as legendas do `legendas.txt` e posta como Reel de teste pela API oficial do Instagram. Precisa de `IG_TOKEN=` em `postador/.env`; ainda não foi testado com token de verdade. `DRY=1` simula.
- **Agendar no TikTok/YouTube pelo Metricool** (marca diascontados.tv, `blogId` 8232899, fuso America/Sao_Paulo): subir o mp4 de celular com `vidiq_video_upload` (`localFile`, rodar o comando, depois chamar de novo com o `uploadId` para pegar o `videoUrl`) e passar esse link em `media` no `createScheduledPost`. O TikTok exige `tiktokData.title` (usar a legenda escolhida); o YouTube exige `youtubeData` com `title`, `type: "short"`, `privacy` e `madeForKids`. A data não pode estar no passado.
- Dá para fazer tudo pelo celular (Claude e ElevenLabs têm app). O computador só é mais confortável.


## 6b. Postar Shorts no YouTube (aula do canal Vida de Bloco, colada pelo usuário em 07/12/2026)

Os números abaixo são do canal que deu a aula (14 Shorts com mais de 1 mi em 10 dias), não do Atacante.

**Antes de postar**
- IA não derruba vídeo. Desde julho de 2025 a regra de monetização se chama "conteúdo inautêntico" e mira vídeo em massa quase igual. Teste: se o vídeo pudesse sair no canal de outra pessoa sem ninguém notar, ele é substituível. Personagens próprios, história nova, roteiro lido antes.
- No feed o Short já começa tocando, então **o primeiro quadro é a capa**: um rosto enchendo a tela, já reagindo, com o título escrito em cima. Abrir em plano aberto sem rosto segurou menos gente (63,8% contra 82,2% de quem continuou assistindo).
- Tirar o "se inscreve"/"segue" do meio do vídeo (derrubava a curva). No fim, pedir **um comentário de uma palavra** ("Comenta DEZ", "Comenta MÃE"); de 2 comentários foi para mais de 2.800. No Atacante não usar no Instagram: lá, pedir comentário de uma palavra pode tirar o vídeo das recomendações.

**Na tela de postar (YouTube Studio, no computador)**
- Título: as primeiras palavras carregam tudo; começa com "E se", quem e a ideia; uma palavra em MAIÚSCULA quando dá; até 50 caracteres; nenhuma hashtag.
- Capa feita, nunca um quadro qualquer: aparece na aba Shorts do canal, na busca e nos sugeridos. A mesma cara em todas (fundo de uma cor fixa, duas linhas de texto, o boneco em choque) para quem viu um reconhecer o próximo. Sobe no campo Miniatura do Studio.
- Descrição em branco e sem tags para Short de história (146 de 152 mil views vieram do feed). Só Short de tutorial vive de busca e precisa de descrição.
- Preencher o **vídeo relacionado** (apontar para um vídeo longo do canal).
- Uso de IA: marcar "sim" só quando há coisa realista (pessoa real dizendo o que não disse, lugar real alterado, cena, imagem ou som que parece de verdade). Desenho 3D cartoon como o do Atacante não entra; não muda alcance.
- Programar em vez de publicar na hora, sempre no mesmo horário (ele usa 8h): dá tempo de processar em alta qualidade e cria hábito.

**48 horas depois (no Studio)**
- 1º: quantos continuaram assistindo em vez de deslizar (meta 75%).
- 2º: duração média (o bom chega perto da duração do vídeo).
- 3º: a curva de retenção; achar o segundo exato em que cai e corrigir no próximo.
- Não apagar Short que travou: quando um estoura, puxa os antigos (1.800 viraram 3.400).
- Frequência: 1 a 2 por dia ajudou, mas o que salvou foi mudar o vídeo pelos números, não postar mais.
- As "três prisões" (travar em 1 mil, 10 mil e 30 mil) estão num vídeo à parte do mesmo canal, que o usuário não colou.

## 3c. Interface e bonecos do Reel DggjXUeh2px (analisado em 06/12/2026)

Detalhe em `C:\Video\Atacante Vídeos\referencia-estilo\DggjXUeh2px\analise.md` (baixar Reels com `yt-dlp --no-check-certificates`).

**Pílula do topo (padrão novo, substitui as pílulas soltas):**
- Sempre no mesmo lugar: x 50%, y 15,6%. Branca, borda colorida de 6 px, bolinha da mesma cor, caixa alta preta, fonte 900.
- Cor pelo tom: verde #22a755 fato, laranja #f47a1f atenção, vermelho #e0322e problema, azul #2370e0 lugar/plano.
- Letra de 48 a 68 px conforme o tamanho do texto (curto = maior).
- Entra com pop do zero em ~4 quadros **junto com a palavra-chave que ela resume** (medido com Whisper: ±0,1 s da palavra, às vezes 0,25 s antes; ex.: "MINHOCAS" em "minhoca", "COMEM AS CASCAS" em "comem"), não no "Então"/"Mas" do começo da frase. Fica 1–3 s e some; há buracos sem pílula. Some quando um título grande ocupa o topo.
- Texto = resumo de 2–4 palavras da frase ("A DELA: NO CHÃO"), nunca a frase inteira.
- **Não repetir o texto em balão de fala**: a pílula já explica a narração (correção do usuário na Geladeira Nuclear).
- Cada entrada leva um `pop-small-bubble` baixo (volume ~0,35).
- Implementação pronta: `TopLabel` com a lista `TOP` em `geladeira/src/Video.tsx`.

**Outros textos:** rótulo amarelo curvado em arco colado no objeto citado; reação branca com contorno verde perto da cabeça ("KKKKKK").

**Bonecos (copiar o boneco dele por inteiro, pedido do usuário):**
- Pele amarela de brinquedo (#f2c230) em todas as pessoas; a identidade vem do cabelo e da roupa. Cabelo loiro precisa contrastar (Trump: #fff2d0).
- Braço: cilindro grosso (r 0,085), cotovelo de bola, antebraço, mão de bola r 0,11. De terno, manga cobre tudo e só a mão é amarela.
- Boca fechada = arco fino vinho (sorriso); aberta = oval vinho com língua rosa.
- Olho: oval preto um pouco mais alto que largo, com um brilho branco pequeno no canto superior direito; meninas com 3–4 cílios.
- Orelhas: bola da cor da pele nas laterais da cabeça.
- Nariz: bolinha cor de pêssego (pele misturada com #d9906a), saliente.
- Boca aberta: oval vinho com língua rosa.
- Cabelo: casca facetada com franja reta em caixa; tranças de bolas empilhadas com laço na ponta.
- Braço grosso em segmentos com bola no cotovelo. **Quem usa terno precisa de ombro**: bola da cor do paletó no ombro e manga grossa, senão o braço fica solto do tronco.
- Cenário: luz de dia suave, sombras macias, grama com tufos, copas facetadas.

## 3d. Efeito "escurece tudo", interface e roupas do Reel DgL1XS6hAly (padrão daqui em diante, pedido do usuário em 06/12/2026)

Detalhe e quadros em `C:\Video\Atacante Vídeos\referencia-estilo\DgL1XS6hAly\analise.md`. Use quando a história tem um momento de ameaça ou medo (alguém descobre algo, pergunta proibida).

**Os ~10 s antes:** close de quem percebe o perigo com gotas de suor azuis, sobrancelhas para baixo, boca em arco triste e "!" vermelho em cima da cabeça. Os constrangidos tremem: 3–6 px de ruído a cada quadro, corpo inteiro.

**A virada (~2 s):** a luz cai, o céu vai de azul para azul-acinzentado e tudo perde saturação, com vinheta. Entram faixas pretas de cinema (~5% em cima e embaixo) que ficam até a volta. Grito ou nome em estouro branco pontudo com texto vermelho de contorno preto no topo, tremendo junto. Boom grave no instante.

**Noite:**
- Céu azul-marinho, tudo tingido de azul.
- Quem ameaça vira silhueta: rosto todo preto, olhos brancos redondos com pupila preta e sorriso branco largo com dentes, mais um brilho vermelho de 4 pontas piscando em cima da cabeça.
- A vítima fica pálida (pele verde-acinzentada), com olheiras, olhos de anel branco e pupila pequena, suor, boca em "o", mãos na cabeça e tremendo.
- Fala de quem ameaça em balão amarelo de elipse com contorno preto e texto vermelho em caixa alta, e numa voz mais grave (~100 Hz), mais baixa (~5 dB) e abafada que a do narrador. Zumbido tenso por baixo.
- **A volta:** um instante de silêncio e corte seco para o dia claro, como se nada tivesse acontecido.

**Interface (vale para todo vídeo):**
- Pílula do topo branca com bolinha colorida (já descrita em 3c).
- Cartão azul com ícone de calendário e número ("6 MUITO TEMPO DE TREINO") para passagem de tempo.
- Pílula verde de relógio ("⏱ 8:40") para horário.
- Balão de pensamento branco com ícone cortado por X vermelho para "proibido".
- "KKKKKK" amarelo; "AAAAAH!"/"POW!" em estouro branco.
- "IMAGINE..." roxo com borda de nuvem branca para cena imaginada.
- Brilho branco de 4 pontas em cima da cabeça em ideia boa.
- "PARABÉNS" com confete.
- **Não usar** os círculos coloridos de destaque em volta de rostos (o usuário não quer).

**Roupas:** manga bufante em todas as camisetas e vestidos. O policial tem quepe azul-marinho com distintivo dourado, camisa azul-marinho com bolsos, distintivo e botões, cinto preto com fivela dourada e bigode preto grosso. O valentão usa boné vermelho, camiseta laranja, jeans escuro e mochila. A menina usa vestido rosa e cabelo castanho liso até o ombro.


## 3e. A casa do Atacante (fixa, pedido do usuário em 10/12/2026)

Sempre a mesma casa e o mesmo personagem; não inventar cenário nem móvel além do que o roteiro cita. Código pronto: `Home`, `Picture` e `Blanket` em `pombo/src/world.tsx` (copiar de lá, não do `projeto`, que ainda tem o quarto e as pílulas antigas).
- Quarto da Geladeira: paredes bege, janela para o gramado, TV "AO VIVO", tapete vermelho, porta.
- Cama encostada na parede do fundo **ao lado da janela** (nunca no meio do quarto nem com a cabeceira tampando a janela).
- **Dois quadros:** um em cima da cabeceira (meme do Shrek com o Neymar, `public/quadro.png`, embutido em `src/quadro.ts`) e um do outro lado da janela. Os dois aparecem nos planos.
- Criado-mudo do lado da cabeça, com o relógio; o pombo pousa no criado-mudo **do mesmo lado da cabeça** e bica dali.
- Quem acorda começa deitado e coberto, com olhos fechados, e acorda com cara de sono (`face: 'sono'`).
- Coberta = edredom de verdade (`Blanket`): malha subdividida de 64 faces com sombreado suave (sem `flatShading`), cobre o corpo inteiro até o pescoço, segue a forma do corpo, curva na beirada do colchão e cai nas laterais e no pé, com barra branca dobrada no peito. Nunca caixa, bola nem placa reta.
- Quem acorda acorda com preguiça: cara de sono (olhos semicerrados, boca reta, cabeça caída), nunca sorrindo.
- Um relógio só no criado-mudo: o despertador novo substitui o digital.
- Imagem em textura 3D: depois de carregar, chamar `advance()` do `useThree` antes de `continueRender`, senão o quadro sai preto.
- Câmera nunca parada (deriva sempre; o último plano termina exatamente no primeiro quadro para o loop). Nada de ▶▶ ou rebobinar.
- Teto a 3,2 m: câmera do quarto sempre abaixo de y 3,0.

## 6c. Postagem pelo Guia do Mago

- Antes de postar, assistir inteiro com som. Postar o arquivo original, sem marca d'água de outro app.
- **Capa = quadro 0 do vídeo** (regra do usuário em 14/12/2026). Não fazer capa separada: o primeiro quadro já tem que funcionar como capa, e o loop faz o último quadro ser igual a ele.
  - Atacante visível, com a ação clara, no quadro 0;
  - **texto grande de 3–5 palavras** (o gancho resumido);
  - contraste forte;
  - importante no centro, porque a grade do perfil recorta;
  - conferir a capa pequena.
- **Legenda do post:** curta; a primeira linha é o gancho ou uma pergunta; **um** CTA só (seguir ou pergunta aberta) puxando o detalhe âncora ("Qual é o seu?"), sem pedir envio, marcação nem comentário de uma palavra. Isso vale junto com as 10 opções no estilo do Mago.
- **Comentário fixado com o CTA** em todo post (ex.: "Segue o Atacante pra parte 2"). A vidIQ não posta comentário: entregar o texto pronto para o usuário fixar pelo app.
- Responder comentários nas primeiras horas, principalmente os que citam a âncora.
- Poucas hashtags relevantes. Áudio original.
- **Horário:** testar 2–3 faixas por 2 semanas pelo Insights e ficar com a melhor. O que importa é a constância.
- **Frequência:** 1–2 vídeos por dia, sustentável.
- **Diário de testes** em `C:\Video\Atacante Vídeos\diario_testes.md`: vídeo, ideia, tipo de gancho, resultado em 24 h (retenção, envios, comentários, seguidores), decisão.
  - Decidir com 3 vídeos, não com 1. Mudar uma coisa por vez.
  - O que se repete: o tipo de vídeo, o jeito de começar, a duração, o ritmo e o visual.
  - O que se troca: a ideia, os detalhes e a âncora.
  - Vídeo fraco: olhar o gancho antes de largar a ideia.
- **Monetização (bônus):**
  - publi dentro da história, sempre com #publi ou a ferramenta de parceria;
  - o mesmo vídeo em Reels, Shorts, TikTok e Kwai;
  - ElevenLabs só com plano pago (o grátis não tem licença comercial).

## 6d. Conferência final (2 minutos, antes de postar)

- O Atacante está igual ao padrão?
- A legenda está sincronizada, sem palavra adiantada ou atrasada?
- Tem som em toda troca e em todo rótulo?
- Algum texto está fora da zona segura?
- Tem música que ninguém pediu?
- O CTA está na hora da fala?
- O último quadro é igual ao primeiro?
- O vídeo tem entre 60 e 90 s?
- Assistindo 2 vezes, dá para achar algo novo na 2ª?
- Checklist dos 4 elementos:
  - **gancho** em 4 s, concreto, com texto no quadro 0;
  - **motor** com pergunta aberta até o fim;
  - **âncora** escrita na tela;
  - **replay**.

## 7. Rascunho, crítica e final (regra do usuário)

Sempre que terminar o rascunho, chamar um subagente para julgar o vídeo sem dó (quadros do render, legenda, pílulas, rostos, enquadramento, lógica de causa e efeito, som) e listar os erros. Corrigir tudo o que ele achar e só então renderizar o final.

## 8. Lições do Ônibus Lotado (15–16/12/2026, código em `onibus/`)

**Legenda:** cada palavra entra com **pop** (cresce 22% e volta em ~0,16 s): `scale(1 + 0.22*sin(PI*clamp((t - início + 0.03)/0.16)))` no `Caption` de `onibus/src/Video.tsx`. Usar em todo vídeo.

**Quadro 0:** o rosto do Atacante ocupa **~40% da tela** (close a ~1,3 m com fov 55). Nada entre a câmera e ele.

**Cenário lotado ("lotado mesmo, gente de todo tipo"):**
- Encher todos os bancos e o corredor; variar altura (`s = PS * 0.9–1.15`) e tipo: executivo de terno e gravata, peão de boné, senhor de bigode e óculos, cabelo colorido, ruiva de rabo de cavalo (`CROWD_STYLE` + `EXTRAS` em `onibus/src/world.tsx`).
- Figurante nunca na linha câmera→sujeito; depois de pôr gente, refazer a folha de contato de todos os planos.

**Sentar direito:** `Person` com `sit={1}` afunda o quadril; somar `SIT_Y = 0.3` (escala 0,65) para ficar em cima do assento. Conferir para onde o rosto aponta com `rot` num still (no ônibus, `rot = Math.PI` = virado para a frente do veículo); nunca sentar de costas para o encosto.

**Ônibus de verdade:**
- Corrimão alto (≈ 0,3 abaixo do teto), preso por suportes ao teto; alças (tira + argola) penduradas a cada 0,55; postes do chão ao teto no canto dos bancos. Nunca barra na altura da cabeça.
- Coisa pendurada tem física: `swingAt(u)` é um pêndulo amortecido que integra a aceleração do veículo (alças balançam na freada).
- Cordinha de parada: `TubeGeometry` de uma `CatmullRomCurve3` que cede entre os clipes, desce até a mão quando segurada e manda uma onda amortecida a cada puxão. Nada "travado".

**Narração longa:** acelerar com `atempo=1.1` e escrever todas as deixas em segundos originais `u = t*SPEED` (`words.ts` fica nos tempos originais; `sfx.py` divide por K = 1,1).

**Formato "5 dicas":** dicas da pior para a mais leve, cartão "DICA N" e um título amarelo "Esse é o [TERMO]" por dica; palavrão mantido se o usuário pedir; gosma verde no lugar de sangue.

**Postagem:** o vidIQ não comenta nem fixa comentário. Para comentar e fixar sozinho, só pelo Claude in Chrome com o Instagram logado e OK do usuário para o texto exato; pela API oficial dá para comentar, mas não fixar.

## 9. Métricas e concorrentes em alta (relatórios vidIQ de 18/12/2026)

**Semana 12–18/12:** 620 mil views, 519 mil de alcance, seguidores de 22 para 1.832, 61 mil compartilhamentos.
- Ônibus Lotado (formato "5 dicas" num aperto do dia a dia): 611 mil views, 166x a mediana (~3,5 mil). O motor foi o **compartilhamento** (11,9% do alcance; a mediana tem ~0,5%), não a retenção: média de 35 s de 94 s, 31,8% pulam no início.
- Fracos: Torradeira (1,04x) e 1.500 seguidores (0,54x, 0 saves). São piada sobre a própria conta ou absurdo sem aperto real.
- Buraco: só 0,26% de quem vê segue (quase todos em 15–16/12) e 0,08% comenta. A pergunta aberta no fim não puxa comentário.

**Regras que saem disso:**
1. Replicar o molde, não o tema: aperto universal (elevador, fila de banco, metrô às 18h) + dicas + virada violenta. Meta de compartilhamento: 10% do alcance.
2. Premissa e frase final que façam lembrar de alguém específico ("o amigo que sempre atrasa"), sem pedir o envio. Nada que envergonhe quem é marcado (ninguém marca o vizinho).
3. Fim com escolha binária de 1 toque ("ônibus ou metrô, qual é pior?"), não pergunta aberta.
4. Testar o pedido de follow no meio do vídeo (antes dos 35 s), num vídeo por vez. Conflita com a aula do YouTube (6b): é teste, não regra.
5. Nunca vídeo sobre a própria conta.

**Concorrentes em alta (Instagram + TikTok):**

| Criador | Seguidores | Reel vs. mediana | Formato |
|---|---|---|---|
| @end.sil | 43,8K | 1.153x | monólogo debochado |
| @pipiudepassarinho | 594 | 874x | teoria falsa, ritmo rápido |
| @teacher.moretti | 2,2K | 1.232x | personagem com sotaque |
| @taynara_busaquera | 10,8K | 329x | premissa + montagem de provas |
| @cinema_emcasatv | 1,8K | 211x | narração sobre cena |
| @lucasvigna | 148,4K | 158x | futebol + regra absurda |
| @joaodainfo / @dimizeira | — | 218x / 99,8x | futebol como veículo da piada |

O que puxa o crescimento deles:
- Teoria sem base defendida com autoridade total.
- Prova prometida nos 3 primeiros segundos, entregue clipe atrás de clipe.
- Futebol como veículo da piada, não como assunto (encaixa no Atacante).
- Duração de 15–40 s, contra os nossos 63–108 s. Sugestão do vidIQ: explicação de 20–30 s. Conflita com o guia do Mago (60–90 s) e com o Ônibus (94 s, o maior do canal): testar um vídeo curto, não trocar tudo.

## 10. Estilo do vídeo da Mãe (18–19/12/2026, código em `mae/`): padrão daqui em diante

Aprovado pelo usuário ("tá ficando bastante legal"). O desempenho ainda não foi medido. Onde uma seção antiga disser outra coisa sobre ritmo, cenário ou impacto, vale esta. O visual é padrão; o tema volta ao nonsense, não a listas de dicas do dia a dia.

**Abertura:** o vídeo começa no meio da ação mais violenta (a TV já voando pela janela), com "BOOM!" aos ~0,2 s e título-piada na tela. O último plano é o começo desse mesmo gesto, então o loop não tem emenda.

**Câmera:**
- Corte a cada 1,5–2,5 s do vídeo final, câmera sempre em movimento. O da Mãe tem 66 planos em 83,7 s (média de 1,3 s). `SHOTS` em `src/world.tsx` dá erro sozinho se um plano passar de 2,5 s ou sair da ordem.
- Plano novo muda de ângulo ou de tamanho de verdade, não é só um zoom leve. Close em cada reação, plano aberto em cada golpe.

**Golpes (lista `HITS` em `src/world.tsx`, força de 0 a 1):** todo golpe leva junto:
- soco de câmera para dentro (0,08 s) e tremor de 0,5 s;
- riscos brancos vindo das bordas por ~0,3 s;
- onomatopeia amarela (POF!, CRAC!, BOOM!, NHAC!);
- dois sons: o da ação e um grave por baixo;
- de 0,8 para cima, o mundo congela ~3 quadros e a tela dá um clarão curto.

**Reação exagerada, em duas fases:** primeiro a dor (~1 s: sai do chão, cabeça vira, olhos arregalados, mãos no rosto, estrelas girando), depois a raiva (pele vermelha, tremendo, vapor saindo dos dois ouvidos). Nunca pular direto para a raiva.

**Consequência fica:** a marca do golpe continua no personagem até o fim (`FaceMark`, a sola do chinelo na cara), e o que quebrou continua quebrado (`smashed` na janela, parede sem TV).

**Física que convence:** objeto jogado segue uma linha só, com gravidade de verdade e velocidade lateral constante, sem curva no ar. Ele gira para passar certinho no vão e leva junto o que estiver na frente (a grade da janela). As mãos chegam antes de o objeto se mexer.

**Explosão (`Boom`), em fases:** anel de choque, bola de fogo branca no meio e vermelha na borda, fumaça, pedaços caindo com gravidade e chão queimado.

**Cenário externo caprichado (`Vizinhanca` + quintal em `Outside`):**
- Em camadas: quintal (cerca, canteiro com flores, varal, churrasqueira, gol e bola, caminho de pedra), rua com calçada, carros e postes, casas coloridas de telhado com telha, segunda fila de casas, árvores de alturas variadas, morros e nuvens fofas facetadas.
- **O público nunca vê o fim do mapa:** chão de 900 m, morros fechando o horizonte e névoa da cor do céu. Conferir em todo plano aberto e pela janela.
- Dentro, a mesma casa de sempre, com a vizinhança aparecendo pela janela.

**Coadjuvantes:** reconhecidos pela roupa e pela silhueta, não pelo texto.
- Roupa que veste o corpo (peça curva `Arc`, com alça, bolso e barra), nunca placa colada: `Apron` da mãe, com coque e bobes.
- Ofício com uniforme completo, 3 ou mais sinais: `COP` + `PoliceCap` + `PoliceGear`.
- Animal com anatomia e raça reconhecível: `Dog` (pastor-alemão), nunca caixas.

**Texto na tela:** pílula no topo, uma palavra de legenda com pop, título amarelo em cada "Esse é o…", âncora amarela com escolha binária no fim ("CONTROLE OU CARREGADOR?"). Pílula e título nunca juntos.

**Som:**
- Cada ação visível tem som; ambiente baixo o vídeo inteiro (`73_ambiente_casa.mp3`, trocar conforme o lugar), sem buraco mudo. Sem música.
- Whoosh só na troca de lugar, não em todo corte. No máximo 2 sons começando em 0,12 s (o `sfx.py` barra).
- **Vetados para sempre:** `42_dor`, `18_record_scratch`, `36_festa`, `41_huh` e qualquer efeito com voz de gente gritando.

**Antes do render:** `node check.mjs` em zero, `stills.mjs` para olhar, crítico sem dó (seção 7), só então o final.

**Velocidade da voz:** a Mãe usou 1,1x. O `SPEED` em `src/world.tsx` e o `K` no `sfx.py` têm que ser iguais ao `atempo`. O usuário pediu 1,2x no vídeo seguinte ("Tô chegando"); só vira padrão se ele confirmar.

## 11. Cena rápida, mas caprichada (19/12/2026, pedido do usuário; código em `chegando/`)

Ele quer cenas rápidas **e** cada uma caprichada, cheia de detalhe. Plano curto não é desculpa para cenário pobre. Vale junto com a seção 10. O desempenho ainda não foi medido.

- **Cenário novo para cada ato, com luz própria.** O "Tô chegando" tem 8: fachada, quarto, avenida, praça da igreja, cozinha do miojo, esquina com guindaste, Lua e quintal do churrasco (pôr do sol e depois dia). Nenhum reaproveita o fundo de outro.
- **Cada cenário tem 3 camadas:** algo perto da câmera (cone, muda de grama, mesa), o lugar da ação e um fundo que fecha o horizonte (prédios com letreiro, igreja, montanhas lunares, casas com telha).
- **Pelo menos um detalhe-piada por cenário**, que só se nota na segunda vez: placa "R. DA DEMORA", teia no velho do miojo, ninho na cabeça de quem espirra, disco voador estacionado na Lua, canos pendurados na esquina arrancada.
- **Comércio com nome de verdade** (PADARIA, AÇAÍ, CHAVEIRO, LOTÉRICA), toldo listrado e vitrine com produto, nunca caixa lisa com janela.
- **Nada além do que o roteiro cita na ação.** O detalhe enfeita o fundo; não vira objeto novo na história.
- **O absurdo acumula:** o que entrou numa cena continua nas próximas (o guarda segue na cama, a Lua segue riscada no quintal).
- **Referência antes de modelar** veículo, prédio ou máquina: olhar fotos na internet e copiar a silhueta.
- **Conferência:** `node shots.mjs 0.35` e `node shots.mjs 0.6` dão uma folha com um quadro por plano. Olhar todos os planos nas duas antes do crítico.
- **Verificador:** `check.tsx` de `chegando/` ignora corda e coberta (peças curvas, cuja caixa é quase toda vazia) e mostra o tamanho e a posição de cada peça. Copiar esse, não o da `mae`.
