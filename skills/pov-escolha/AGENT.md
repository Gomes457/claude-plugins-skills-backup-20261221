# AGENT.md — Como o vídeo de referência foi feito e como refazer

Este arquivo é o contexto de fundo da skill `pov-escolha`. Leia na primeira vez que usar a skill numa sessão, ou quando o usuário perguntar como o vídeo original foi feito. As regras de produção estão no `SKILL.md`, e quando os dois discordarem, o `SKILL.md` vence.

Arquivos citados aqui (relativos à pasta da skill):
- `references/referencia/video-referencia.mp4`: o vídeo original;
- `references/referencia/roteiro-referencia.md`: a transcrição em tabela com batidas do arco e números medidos;
- `references/referencia/frames/`: quadros-chave e zooms das legendas.

---

## 1. O vídeo de referência em uma frase

É um short vertical do TikTok, em português do Brasil. É uma ficção em primeira pessoa ("POV") de um aluno numa aula de Revolução Industrial quando chega um alerta de ataque aéreo. A turma desce para o abrigo do subsolo, a mãe manda mensagem pedindo para ele voltar para casa e a professora barra a saída. O vídeo termina numa enquete: **ficar na escola ou sair atrás da mãe**.

| Dado | Valor |
|---|---|
| Duração | 125,4 s |
| Resolução | 576×1024 (9:16), 30 fps, H.264 (recompressão do TikTok) |
| Planos | 22 detectados (10 cortes por minuto; os planos longos são clipes de IA emendados) |
| Cenários | sala de aula (0–56 s), corredor e escada (56–71 s), abrigo subterrâneo (71–125 s) |
| Trilha | tensão, cerca de 144 BPM, ré menor |
| Texto na tela | cerca de 50 legendas de fala, 1 banner de alerta, 3 cards de mensagem e a tela de escolha |

---

## 2. Como o original foi feito (engenharia reversa)

A análise foi feita com a skill `rea-video` (decomposição automática) e depois revisada quadro a quadro, porque a ferramenta rodou sem VLM e tinha classificado o vídeo como 3D, o que estava errado.

### 2.1 Imagem: gerada por IA, não animada
**Conclusão:** vídeo gerado por IA em estilo cartoon 2D de webcomic, com confiança de cerca de 80%. O gerador provável é o **Sora 2** ou o **Veo 3**, que geram imagem e áudio com falas juntos, mas isso não foi confirmado.

Provas encontradas nos quadros:
- **Personagens se transformam:** entre 50,0 s e 50,5 s, a professora de roxo vira um homem de cinza e um aluno de amarelo aparece do nada. No abrigo (100–105 s), a multidão muda de roupa, de posição e de quantidade a cada meio segundo.
- **Texto embaralhado:** o quadro-negro diz algo como "começou na Inglaterra (1760) fábricas, carvão e operários", mas o texto varia de um quadro para outro. As placas ABRIGO e SAÍDA têm subtítulos ilegíveis.
- **Lente que "respira":** a geometria da sala entorta com o movimento de cabeça, o que não aconteceria num render 3D nem numa animação 2D feita à mão.
- **Sem pistas técnicas:** não há metadados de IA nem duplicação de quadros (24 para 30 fps), porque o TikTok recomprimiu e apagou tudo. A conclusão vem só do conteúdo.

**Estrutura de produção provável:** clipes de 10 a 15 s gerados um a um, com a mesma descrição de estilo e de personagens. Os planos longos (26 s e 14 s) são 2 ou 3 clipes emendados. Entre eles há quadros de transição de cerca de 0,4 s, cinza chapado ou preto, que são flashes do editor.

### 2.2 Edição: CapCut ou editor parecido, por cima da IA
Tudo o que é texto limpo foi adicionado depois, num editor:
- **Legendas de fala:**
  - fonte bold tipo Verdana, contorno preto, sem caixa de fundo, em cerca de 71% da altura;
  - **a cor muda por falante:** amarelo `#FFD84A` para a professora, verde-menta `#BFF2C9` para colegas e amigo, branco para o protagonista e figurantes, rosa-salmão `#F09D9F` para o alto-falante;
  - quase sempre entram de uma vez, às vezes com fade.
- **Banner de alerta (5–9 s):** caixa vermelha `#C71E18` com borda preta grossa, "⚠ ALERTA DE EMERGÊNCIA / EXTREMO PERIGO".
- **Cards de mensagem da "Mãe" (93–104 s):** caixa off-white `#F7F2EF` com borda preta e texto preto bold. Deslizam de cima, e cada mensagem nova substitui a anterior.
- **Tela de escolha (119–125 s):**
  - último quadro congelado e escurecido, com título branco "O QUE VOCÊ FARIA?";
  - botão azul `#296DA6` "🏫 FICAR NA ESCOLA";
  - "OU" em amarelo `#FFE564`;
  - botão vermelho `#C5342A` "🏃 SAIR ATRÁS DA SUA MÃE";
  - "Comenta aqui 👇".
- **Celular dentro da cena:** a tela vermelha de alerta e o chat foram desenhados pela própria IA, não são captura de tela real.

### 2.3 Som
- **Vozes:** são vários personagens dialogando em português do Brasil, provavelmente geradas junto com a imagem pelo gerador de IA. A `rea-video` sugeriu narração por TTS, mas o áudio não foi ouvido para confirmar.
- **Trilha:** tensão a cerca de 144 BPM em ré menor, provavelmente de banco de músicas. Não foi verificado.
- **Efeitos:** alarme de celular, estrondos de avião, ambiente que muda de cenário para cenário. Os efeitos que a ferramenta detectou são de baixa confiança.

---

## 3. Transcrição do vídeo

Mesma fonte de `references/referencia/roteiro-referencia.md`, que tem as batidas do arco e as métricas. Aqui está só o diálogo, para ler de corrido.

Legenda dos falantes:
- **PROF** = professora, legenda amarela;
- **COL** = colega ou amigo, verde;
- **POV** = protagonista, branca;
- **AL** = aluno, branca;
- **AF** = alto-falante, rosa;
- **[ ]** = evento na tela.

```
0:00  PROF  Revolução Industrial.
0:02  PROF  Anota aí, que isso cai na prova.
0:05  [BANNER: ⚠ ALERTA DE EMERGÊNCIA — EXTREMO PERIGO + alarme no celular]
0:06  COL   Que isso?!
0:07  COL   O meu também tocou!
0:11  COL   Deve ser só um teste.
0:12  PROF  Gente… [?]
0:16  COL   Professora, tá escrito extremo perigo!
0:20  PROF  É teste, Bia. Guarda o celular.
0:23  POV   Que barulho é esse?
0:26  COL   Meu Deus!
0:28  COL   Aquilo foi um caça! Um caça de guerra, mano!
0:30  AL    Passou em cima da gente!
0:32  COL   Olha lá!
0:33  AL    Tem outro!
0:36  PROF  Saiam de perto da janela!
0:40  AF    Atenção. Atenção. Isto não é um treinamento.
0:44  AF    Todos os alunos e professores devem seguir imediatamente para o abrigo no subsolo.
0:48  PROF  Deixa a mochila! Deixa tudo! Em fila, vamos!
0:58  COL   Minha mãe não atende, cara.
1:00  POV   Tá sem sinal.
1:01  AL    Ninguém consegue ligar.
1:02  PROF  Não corre! Desce pela escada da direita!
1:05  COL   Tão dizendo que fecharam a [?]…
1:08  COL   Eu quero ir pra casa.
1:13  COL   Cê acha que é guerra mesmo?
1:15  COL   Sei lá, mano.
1:16  AL    Ninguém fala nada.
1:18  PROF  Vinte e seis… Cadê o Pedro? Pedro!
1:23  AL    Tô aqui, professora!
1:26  COL   O que foi isso?!
1:27  PROF  Calma! Calma, gente! Fica todo mundo abaixado!
1:33  [CARD Mãe: Filho, onde você está?]
1:34  [CARD Mãe: Venha para casa já.]
1:40  [CARD Mãe: Preciso que você venha para casa já. AGORA.]
1:41  COL   Cê tá maluco? Senta aí!
1:44  PROF  Onde você pensa que vai?
1:46  POV   Professora, minha mãe tá me chamando!
1:48  PROF  Ninguém sai daqui!
1:50  PROF  Aqui é seguro. Lá fora a gente não sabe o que tá acontecendo!
1:53  POV   Mas e a minha mãe!
1:55  PROF  Fiquem todos aqui! Todos!
1:59  [TELA DE ESCOLHA: O QUE VOCÊ FARIA? 🏫 FICAR NA ESCOLA · OU · 🏃 SAIR ATRÁS DA SUA MÃE · Comenta aqui 👇 — até 2:05]
```

`[?]` marca trecho que o OCR não leu. **Esta transcrição é material de estudo: nunca reutilize falas, nomes ou a situação num episódio novo.**

---

## 4. Como refazer

São dois caminhos. **O padrão desta skill é o B.** Use o A só se o usuário pedir explicitamente uma versão por IA igual ao original.

### Caminho A: igual ao original (vídeo por IA)
1. Escreva o roteiro com a mesma estrutura (seção 3 do `SKILL.md`).
2. Crie uma folha de estilo e de personagens fixa e repita essa descrição em todo prompt:
   > 2D cartoon webcomic style, thick black outlines, flat muted colours, first-person POV through a fisheye lens, Brazilian public school, characters speak Brazilian Portuguese.
3. Gere clipes de 10 a 15 s, um por trecho do roteiro, já com as falas no prompt, num gerador com áudio nativo (Sora 2, Veo 3 ou Seedance). **Gerar custa créditos: diga o custo e peça autorização antes.**
4. Monte no editor:
   - emende os clipes com flashes de 3 a 4 quadros;
   - coloque as legendas coloridas por falante, o banner, os cards e a tela de escolha, nas medidas da seção 4 e 5 do `SKILL.md`;
   - acrescente trilha e efeitos.
5. **Problemas esperados:** personagens mudando entre clipes, texto embaralhado, multidão que se transforma. São exatamente os defeitos do original.

### Caminho B: padrão da skill (Blender, sem IA na imagem)
Siga o pipeline do `SKILL.md`. Em resumo:
1. Roteiro com o `roteiro-2d` e o Pacote POV-Escolha, depois aprovação do usuário.
2. Decupagem em `shots.json`.
3. Vozes TTS, uma por personagem, depois aprovação dos créditos.
4. Biblioteca 3D: contorno Freestyle, sombreamento toon com duas tonalidades, paleta de HQ e rig de POV com mãos.
5. Animação com olho-de-peixe e balanço de cabeça, sincronizada com as falas.
6. Prévia, depois aprovação do usuário.
7. Render final.
8. Textos e tela de escolha no Remotion.
9. Som.
10. Entrega.

**Diferenças decididas pelo usuário em relação ao original** (o `SKILL.md` tem as medidas):
- **Legendas em karaokê:** blocos de até 4 palavras que entram em branco, e cada palavra fica amarela no instante em que é falada. O original usa uma cor por falante.
- **Bocas sincronizadas com as falas** (Rhubarb Lip Sync).
- **Tela de escolha:**
  - fundo liso, sem quadro congelado do vídeo;
  - sem emojis;
  - cada opção mostra a pessoa ou o animal em 2D com contorno, de frente;
  - a pessoa diz "me escolhe" no tom dela; o animal faz o som e a onomatopeia aparece num balão de HQ.

**Vantagens sobre o original:** personagens idênticos do começo ao fim, texto da cena correto e legível, controle exato de tempo e de câmera, e a cena-base reaproveitável entre episódios.

### Como comparar o resultado com a referência
- Quadro a quadro:
  ```
  ffmpeg -ss <segundos> -i references/referencia/video-referencia.mp4 -frames:v 1 ref.png
  ```
  Coloque esse quadro ao lado do quadro equivalente do seu render.
- Estrutura geral:
  ```
  rea-video decompose <seu_video.mp4> -o out/meu --lang en
  ```
  Compare cortes por minuto, número de legendas e timeline de texto com a referência (22 planos, 10 cortes por minuto, cerca de 50 legendas).
- Use a checagem final do `SKILL.md` (seção 8).

---

## 5. Limites desta análise
- O gerador de IA usado no original (Sora 2, Veo 3 ou outro) **não foi confirmado**.
- O áudio **não foi ouvido**. A origem das vozes (geradas junto com a imagem ou TTS) e a da trilha vêm só da análise automática.
- As fontes foram identificadas a olho (Verdana Bold nas legendas; sans arredondada Black nos títulos e botões).
- Duas falas têm trechos que o OCR não leu (0:12 e 1:05).
