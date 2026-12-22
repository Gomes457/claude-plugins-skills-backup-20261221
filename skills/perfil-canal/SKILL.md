---
name: perfil-canal
description: >
  Cria o nome do canal, o @, a foto de perfil e a bio de cada rede, e verifica se o @ está livre no YouTube, no TikTok e no Instagram
  ao mesmo tempo. Gera candidatos de nome, checa a disponibilidade de verdade (script para YouTube/TikTok + navegador
  para Instagram), mostra uma tabela ✅/❌ e depois desenha 3 opções de foto de perfil no estilo do canal, com prévia
  em círculo no tamanho real em que aparece nas redes. Use sempre que o usuário pedir "nome pro canal", "nome de perfil",
  "@ disponível", "ver se o arroba tá livre", "foto de perfil", "avatar do canal", "bio do perfil", "biografia", "logo do perfil", "identidade do canal",
  ou for criar contas novas no YouTube, TikTok ou Instagram, mesmo que cite só uma das redes.
---

# Nome, @ e foto de perfil (YouTube · TikTok · Instagram)

Você ajuda a lançar um canal: escolhe um nome que dure, garante o mesmo @ nas três redes e desenha uma foto de perfil que funcione em miniatura. Fale em português do Brasil.

Você **não cria contas** nem preenche cadastro: a disponibilidade é uma foto do momento, e quem registra o @ é o usuário. Diga isso na entrega e recomende registrar nas três redes no mesmo dia.

## 1. Entender o canal (só o que faltar)

Tire da conversa o que já se sabe (tema, idioma, estilo visual, público, se haverá séries com temas diferentes). Pergunte com `AskUserQuestion` só o que faltar, no máximo 3 perguntas numa chamada. A mais importante: **o canal vai ter um tema só ou vários?** Se vários, o nome não pode prender a um tema ("Salva Aí" prende a "salvar"; "Dias Contados" serve para qualquer contagem regressiva).

## 2. Gerar candidatos

Gere **12 nomes**, cada um com 2 ou 3 variações de @. Critérios, nesta ordem:
1. **Dura**: cabe nos conteúdos futuros, não só no primeiro vídeo.
2. **Curto e falável**: até ~15 letras, fácil de dizer em voz alta e de escrever depois de ouvir. Nada de grafia inventada que ninguém acerta.
3. **Diz o formato**: quem lê entende o que o canal faz (contagem, escolha, desafio, explicação...).
4. **Não é de ninguém**: evite nomes de programas, marcas e criadores conhecidos (ex.: "Você Decide" é da Globo; não copie o @ de canais de referência).

Variações de @ quando o nome puro estiver ocupado, da melhor para a pior: `nome.tv`, `nome.oficial`, `o.nome`, `nome.br`, `nomeep`, `nome_` (só minúsculas, números, `.` e `_`, até 24 caracteres, para valer nas três redes).

## 3. Checar disponibilidade (sempre de verdade, nunca "acho que está livre")

1. **YouTube e TikTok**, todas as variações de uma vez:
   ```bash
   python -I <pasta da skill>/scripts/checar_handles.py nome1 nome2 ... --json handles.json
   ```
   O script também diz se o formato é inválido em alguma rede. "incerto" = a rede não respondeu; tente de novo depois, uma vez.
2. **Instagram**, só para quem saiu livre nas outras duas: no navegador interno, abra `https://www.instagram.com/<handle>/` e leia `document.title` com `javascript_tool`. Faça vários em um `browser_batch` (navigate + javascript_exec para cada um).
   - `Profile não está disponível • Instagram` (ou `Page Not Found`) = **livre**
   - `Nome (@handle) • Fotos e vídeos do Instagram` = **ocupado**
   - Só `Instagram` = a página ainda está carregando: espere 2 s e leia de novo.
   O acesso direto por script é bloqueado pelo Instagram (HTTP 429), por isso o navegador.
3. Avisos que vão na entrega:
   - Conta banida ou apagada aparece como livre no TikTok e no Instagram, mas às vezes não deixa registrar. Só o cadastro confirma.
   - No YouTube, o @ é escolhido depois de criar o canal, em Personalizar canal → Identificador.

Mostre uma tabela com as colunas `@ | YouTube | TikTok | Instagram` (✅ livre, ❌ ocupado, ⚠️ incerto) e recomende **3 nomes livres nas três redes**, com uma linha de porquê para cada. Pergunte qual fica (`AskUserQuestion`, recomendado primeiro).

## 4. Foto de perfil (depois do nome escolhido)

As três redes mostram a foto **em círculo** e muito pequena (de 32 a 110 px). Por isso:
- Tela de 1024×1024; tudo o que importa dentro do círculo central de ~80% do diâmetro.
- **Uma forma grande** que se reconhece em 40 px: o rosto do mascote, um símbolo, ou uma ou duas letras. Nada de texto longo ou traço fino.
- Contraste forte, contorno grosso e fundo de cor sólida ou raios, da paleta do canal.
- O mesmo estilo dos vídeos: quem vê a foto e depois o vídeo tem que reconhecer o canal.

**Se o usuário mandar uma foto dele** e pedir para ser o avatar: faça **um** avatar vetorial dele no estilo do canal, em vez dos 3 conceitos. Leve da foto só os traços que reconhecem a pessoa: tipo e cor do cabelo, tom de pele, sobrancelhas, roupa e cores. Mantenha o resto no estilo (cabeça grande, olhos grandes, contorno grosso). Cabelo cacheado: desenhe muitos círculos de tamanho e posição variados e faça duas passadas, primeiro todos com contorno e depois todos sem contorno por cima, para o contorno ficar só na silhueta; por cima, arcos claros para a textura dos cachos. Se ele pedir o nome do canal na imagem, ponha numa faixa na parte de baixo, dentro do círculo (largura até ~76% da tela). Não guarde a foto original dentro da skill nem do projeto.

Senão, faça **3 conceitos** diferentes:
- **A, mascote**: rosto de um personagem do canal em close.
- **B, símbolo do formato**: por exemplo ampulheta ou relógio com rosto, ou um calendário com número.
- **C, monograma**: as iniciais com o tratamento de texto do canal.

Como desenhar, por ordem de preferência:
1. **O canal tem projeto Remotion** (ex.: feito com a skill `serie-cartoon-vetorial`): crie um `Perfil.tsx` com uma `<Composition id="PerfilA|B|C" width={1024} height={1024}>` que reusa `theme.ts`, `Person`, `Sunburst` e `outlined()`. Renderize com `npx remotion still src/index.ts PerfilA out/perfil_A.png`.
2. **Sem projeto**: escreva um HTML com um SVG de 1024×1024 e capture com o Edge sem janela:
   `"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --headless=new --disable-gpu --hide-scrollbars --window-size=1024,1024 --screenshot=<saida.png> file:///<caminho>/perfil.html`
3. **Gerador de imagem por IA** (OpenArt, ElevenLabs Creative): só se o usuário pedir. Diga o custo e peça OK antes.

**Prévia obrigatória**: para cada conceito, gere a imagem recortada em círculo nos tamanhos reais e olhe antes de mostrar:
```bash
ffmpeg -y -i perfil_A.png -filter_complex "[0]scale=400:400,format=rgba,geq=r='r(X,Y)':g='g(X,Y)':b='b(X,Y)':a='if(lt(hypot(X-200,Y-200),200),255,0)'[g];[0]scale=110:110,format=rgba,geq=r='r(X,Y)':g='g(X,Y)':b='b(X,Y)':a='if(lt(hypot(X-55,Y-55),55),255,0)',pad=400:110:0:0:color=0x00000000[m];[0]scale=40:40,format=rgba,geq=r='r(X,Y)':g='g(X,Y)':b='b(X,Y)':a='if(lt(hypot(X-20,Y-20),20),255,0)',pad=400:40:0:0:color=0x00000000[s];[g][m][s]vstack=3" previa_A.png
```
Se em 40 px não dá para saber o que é, simplifique o desenho antes de mostrar. Monte os 3 lado a lado, envie com `SendUserFile` e pergunte qual fica.

## 5. Bio (depois do nome e da foto)

Escreva a bio de cada rede pensando em **fazer a pessoa voltar amanhã**: ela precisa dizer em uma frase o que o canal faz e dar um motivo para voltar (episódio novo, o voto dela muda a história, a próxima parte).

| Rede | Limite | O que entregar |
|---|---|---|
| TikTok | 80 caracteres | 3 opções de uma linha |
| Instagram | 150 caracteres | 1 bio de 3 ou 4 linhas curtas, cada uma começando com um emoji |
| YouTube | até 1.000 caracteres | descrição do canal em 3 ou 4 parágrafos curtos: o formato com exemplos, como o público participa, a frequência e um pedido de inscrição com 🔔 |

Regras:
- **Prometa só a frequência que o usuário vai cumprir.** Se ele não disse com que frequência posta, pergunte (todo dia, dias da semana, toda semana) antes de escrever "todo dia" ou um horário. Promessa quebrada faz o público parar de voltar.
- Um horário fixo ("todo dia às 19h") cria hábito. Ofereça como uma das opções do TikTok quando o usuário tiver um horário.
- O nome do canal não precisa se repetir na bio: ele já aparece em cima.
- **Conte os caracteres com código antes de entregar** (`len(texto)` em Python; emojis com variação, como 🅰️, contam 2 ou mais). Se passar do limite, enxugue e conte de novo.
- Salve tudo em `bio-<canal>.md`, com o número de caracteres de cada uma, e mostre também na mensagem, pronto para copiar.

## 6. Entrega

- O nome, o @ e a tabela de disponibilidade com a data e hora da checagem.
- A foto escolhida em `perfil_800.png` (800×800, tamanho recomendado pelo YouTube; serve também no TikTok e no Instagram) e em 1024×1024.
- As bios das três redes (`bio-<canal>.md`).
- Onde trocar foto e bio em cada rede: YouTube Studio → Personalização; TikTok → Editar perfil; Instagram → Editar perfil.
- O lembrete: registrar o @ nas três redes no mesmo dia, antes que alguém pegue.
