---
name: skilldamfk
description: Produz vídeos de anúncio da MKF (formato principal "Comercial Ateliê 3D", mais "Produtos da Semana" e "Mais Vendidos da Semana") Personalizados e Perfumaria (Osasco) — short vertical 1080×1920 narrado, com texto cinético no estilo do vídeo "comenta COBRÔ" (grotesca negrito + itálico serifado + marca-texto, fundo pastel, mascotes 3D de argila). Use quando o usuário digitar /skilldamfk, pedir "produtos da semana", "vídeo da MKF", "vídeo da loja da minha mãe" ou mandar fotos de produtos (canecas, camisetas, perfumes) para anunciar.
---

# /skilldamfk — vídeos da MKF

A skill tem **vários formatos**, todos com o mesmo estilo visual, a mesma voz e os mesmos dados de marca. A usuária diz o formato ao chamar (ex.: `/skilldamfk produtos da semana`, foto 1, foto 2). Se ela não disser, use o **Comercial Ateliê 3D**. A entrada são as fotos (de 1 a 4) e, se houver, uma observação (ex.: "promo Dia das Mães").

## Formatos

| Formato | Quando | Estrutura |
|---|---|---|
| **Comercial Ateliê 3D (principal / padrão)** | Quando ela não disser outro formato | Leia `references/atelie-3d.md` e siga-o. É uma viagem 3D pelo ateliê guiada por uma fita lavanda. Fontes, texto cinético e narração seguem as regras deste arquivo. |
| **Produtos da Semana** | Início de semana | Apresenta os produtos das fotos, um por cena, na ordem enviada. |
| **Mais Vendidos da Semana** | Quando ela pedir | Ranking regressivo (#3, #2, #1 campeão). A foto 1 é a mais vendida. Só mostre a quantidade vendida se ela informar o número. |

Novos formatos que ela inventar entram nesta tabela, reaproveitando todo o resto da skill. Nunca invente preço, quantidade ou depoimento. A saída é um MP4 vertical de 25 a 35 s com narração, pronto para Reels, TikTok e Status do WhatsApp.

## Dados fixos da marca

- **Loja:** MKF Personalizados e Perfumaria
- **Slogan:** "Eternizando Momentos."
- **Produtos:** canecas e camisetas personalizadas (nome, foto ou frase) e perfumaria
- **Prazo:** 3 a 5 dias úteis
- **Instagram:** @mkf_personalizados
- **WhatsApp:** (11) 95790-2159
- **Local:** Portal D'Oeste 1 – Osasco
- **Logo:** `assets/logo-mkf.png`. Use o arquivo, nunca redesenhe. Ele já vem recortado, sem as marcas parceiras. **Não mostre logos de Natura, Avon, O Boticário etc.** Só cite essas marcas pelo nome na narração se a usuária pedir.
- **Cores:** rosé do logo `#CC748A` (acento e marca-texto), marrom do logo `#8A3A2E` (detalhes), fundo pastel com lavanda `#EEE8FA`, branco `#FFFFFF` e pêssego `#FCE9DF`. A tela "flash" de marca é rosé sólido.

## Estilo visual (copiar o "comenta COBRÔ")

Esse estilo foi tirado do vídeo de referência e precisa ser seguido igual:

1. **Fundo:** gradiente pastel suave e quase branco (branco, lilás e pêssego nos cantos), sem textura.
2. **Tipografia em duas fontes na mesma frase:**
   - **Grotesca negrito**, em minúscula e alinhada à esquerda, como texto principal. Use **Plus Jakarta Sans 800** (Google Fonts). A alternativa é Bricolage Grotesque 700.
   - **Itálico serifado fino** numa palavra de emoção ("*some.*", "*Caiu.*", "*inteiro?*"). Use **Instrument Serif Italic** (Google Fonts), na mesma altura e em cinza-escuro.
   - **Marca-texto:** um retângulo rosé `#CC748A` atrás de uma palavra-chave por frase, com texto preto ou branco. O retângulo entra varrendo da esquerda para a direita em 0,25 s.
   **Regras da troca de fonte (medidas no vídeo do Cobrô; valem para TODOS os formatos, inclusive o Ateliê 3D):**
   - A frase começa na grotesca e **vira itálico serifado na palavra de emoção ou de virada**, quase sempre a última: "ele *jurou:*", "no zap ele *some.*", "ele *pergunta:*", "dos *outros.*", "e esse vídeo *inteiro?*", "seu dinheiro de *volta.*", "até o pix *cair.*".
   - **Trinca:** duas batidas em grotesca e a terceira em itálico ("Lembrou. Cobrou. *Caiu.*"). Para a MKF: "Escolheu. Personalizou. *Eternizou.*"
   - **Marca-texto** (rosé, com cantos levemente arredondados) só na palavra que é o fato ou a ação: "te pago **sexta.**", "e quando você **cobra,**", "o Claude fez **cada quadro.**". Nunca use itálico e marca-texto na mesma palavra.
   - **Hierarquia:** uma linha pequena cinza `#8E8E96` em grotesca ("somando, tem") acima de um número ou nome enorme em grotesca 800 preto `#1C1C1E` ("R$ 1.070"). Os números contam com blur de movimento.
   - O itálico tem a **mesma altura de x** que a grotesca, em peso fino e preto. Ele nunca fica em negrito nem colorido.
   - Pontuação faz parte do estilo: ponto final, dois-pontos e interrogação ficam colados na palavra.
   - Exemplos para a MKF: "presente que se *guarda.*", "seu nome na **caneca.**", "pronto em **3 a 5** *dias úteis.*", "MKF. Eternizando *momentos.*"
3. **Texto = legenda.** Não existe legenda separada embaixo. O próprio texto grande no canto superior esquerdo vai sendo montado **palavra por palavra no tempo da narração**: cada palavra entra com fade e sobe 12 px em 0,15 s. A frase anterior some (fade com leve blur) antes da próxima.
4. **Números grandes contando** (ex.: "3 a 5 *dias úteis*", ou um preço se a usuária informar) em grotesca 900 enorme, com o rótulo pequeno acima ("pronto em", "a partir de").
5. **Mascotes 3D de argila**, fofos, com olhos grandes e brilho suave: uma caneca com carinha, uma camiseta com carinha e um frasco de perfume com carinha. Eles ficam à direita ou embaixo, quicam ao entrar (escala de 0,6 a 1,05 e depois 1) e flutuam devagar.
6. **Cartões de UI:** notificação ou bolha de chat branca, arredondada e com sombra suave (ex.: bolha do WhatsApp "quero uma caneca com o nome da minha mãe 🥹"), mais chips pequenos ("✓ nome", "✓ foto", "✓ frase").
7. **Transições:** cortes secos sincronizados com a fala, um *flash* rosé sólido com o nome da loja e motion blur horizontal rápido na troca de cena.
8. **Foto do produto:** recorte arredondado (raio de 28 px) com sombra e uma borda "fantasma" lavanda atrás, com tilt 3D leve (até 6°). Uma foto por produto da semana.

## Narração (estilo dos vídeos do fone e da omeleteira)

Use frases **curtas, de 2 a 6 palavras**, com ponto final em cada uma e uma ideia por tela. O ritmo é rápido e confiante, em tom de conversa (sem voz de locutor de rádio). A estrutura é **gancho, dor ou desejo, produto, prova, CTA**. Nunca invente preço, avaliação ou depoimento: use só o que a usuária informar. Se ela não passar preço, não fale de preço.

Molde **Produtos da Semana**:

> "Produtos da semana.
> [gancho: Presente bom… é presente com nome.]
> [Produto 1]. [benefício curto.]
> [Produto 2]. [benefício curto.]
> Seu nome, sua foto, sua frase.
> Pronto em três a cinco dias úteis.
> MKF. Eternizando momentos.
> Chama no Whats!"

Molde **Mais Vendidos da Semana**:

> "Os mais vendidos da semana.
> [gancho: Vocês escolheram. E escolheram bem.]
> Em [terceiro]: [produto 3]. [benefício curto.]
> Em segundo: [produto 2]. [benefício curto.]
> E o campeão… [produto 1]!
> Seu nome, sua foto, sua frase.
> Pronto em três a cinco dias úteis.
> MKF. Eternizando momentos.
> Chama no Whats!"

**Voz:** ElevenLabs, feminina e calorosa, em pt-BR (use `creative_list_voices` e escolha uma voz brasileira natural; modelo SEMPRE `eleven_v4` — nunca outro, nem como alternativa). Gere a voz **antes** da animação e nunca estique nem acelere o áudio.

**Tempos por palavra:** transcreva a voz gerada com timestamps de palavra (`creative_transcribe_audio`, ou `faster-whisper` em venv). Esses tempos controlam a entrada de cada palavra do texto cinético.

## Roteiro de cenas (aprox. 30 s, ajuste à duração da voz)

| Cena | Tela |
|---|---|
| Produto (só no Produtos da Semana, repete por foto) | Nome do produto em grotesca, um detalhe em itálico, foto em card 3D e chips ✓. |
| Abertura | Fundo pastel. Título do formato ("produtos da *semana*." ou "os mais vendidos da *semana*.") com "semana" no marca-texto. O logo MKF pequeno no topo. Mascote caneca acenando. |
| Gancho | Bolha de chat de cliente fictícia, sem nome real. Ex.: "tem caneca com foto? 🥹" |
| Ranking (só no Mais Vendidos; contagem regressiva, do último ao 1º) | Número grande "#3", "#2" em grotesca 900 com o nome do produto, um detalhe em itálico, foto em card 3D e chips ✓. A quantidade vendida só aparece se a usuária informar. |
| Campeão (só no Mais Vendidos) | Flash rosé curto, "#1" com coroa 👑, a foto maior com um leve brilho e confete rosé discreto. "o *campeão* da semana." |
| Personalização | "seu nome. sua foto. sua *frase.*" com cada item num chip. |
| Prazo | Número grande "3 a 5" com "*dias úteis*" e o mascote de relógio. |
| Flash de marca | Tela rosé sólida com o logo MKF branco e "Eternizando *Momentos.*". |
| CTA | "chama no *Whats*" (11) 95790-2159, @mkf_personalizados e Portal D'Oeste 1 – Osasco. |

## Pipeline técnico

1. **Entrada:** copie as fotos para `Videos/Meus Videos/mkf/AAAA-MM-DD/fotos/`. Se o fundo da foto estiver ruim, remova-o (rembg ou ferramenta de remoção de fundo).
2. **Roteiro:** escreva o texto da narração e **mostre para a usuária aprovar** antes de gerar a voz.
3. **Voz:** gere `voz.mp3` e depois `palavras.json` (palavra, início e fim).
4. **Mascotes:** gere as imagens 3D de argila com fundo transparente (prompt: "cute 3D clay mascot, [objeto] with face, big glossy eyes, soft pastel, studio light, transparent background"). Reaproveite os mascotes já salvos em `assets/mascotes/` quando existirem e salve lá os novos.
5. **Animação:** use uma página HTML única (`index.html`) com `window.render(t)` determinístico, controlado por um `timeline.json` (cenas, palavras, entradas e saídas). Fontes Google: Plus Jakarta Sans e Instrument Serif. Renderize em 1080×1920.
6. **Captura:** com Playwright e Chromium, faça `render(t)` e screenshot a 30 fps (prévia) ou 60 fps (final), e depois `ffmpeg` (libx264, crf 18, yuv420p).
7. **Áudio:** voz mais uma trilha leve licenciada ou sintetizada, com ducking de −12 dB sob a voz, e SFX nos cortes (pop na entrada de chip, whoosh no flash, "ding" no CTA). Alvo de −14 LUFS, com pico real de no máximo −1 dBTP.
8. **Revisão:** extraia uma folha de contato (1 frame/s) e confira: texto legível, nada cortado nas áreas seguras (deixe 220 px livres embaixo para a UI do Reels/TikTok), palavra sincronizada com a voz e logo sem distorção.
9. **Entrega:** `mkf/AAAA-MM-DD/<formato>.mp4` (ex.: `produtos-da-semana.mp4`, `mais-vendidos-da-semana.mp4`) mais a legenda do post (3 linhas, com CTA e hashtags locais #osasco #presentespersonalizados #canecapersonalizada).

## Aprovações

Peça aprovação em duas paradas: (1) o roteiro da narração e (2) a prévia de baixa resolução. Depois disso, renderize o final sem perguntar de novo.
