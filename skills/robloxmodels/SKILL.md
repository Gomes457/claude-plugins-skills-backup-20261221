---
name: robloxmodels
description: Cria modelos 3D de criaturas (touro, dragão, lobo, mascote etc.) no Blender, em estilo low-poly ROUNDED (facetado) ou VOXEL (caixas com textura pixel), prontos para Roblox. Funciona COM ou SEM imagem de referência: com imagem, copia a imagem fielmente; sem imagem, desenha a criatura sozinho a partir de uma frase. Use sempre que o usuário pedir "robloxmodels", "cria um modelo 3D de criatura", "faz um pet/mob/boss pro Roblox", "modela esse bicho no Blender", ou mandar uma imagem de criatura para virar 3D.
---

# robloxmodels — criaturas 3D no Blender (com ou sem referência)

Entrada: uma frase da criatura (ex.: "Um touro de fogo preto com pontas de chifre em chama e argola de ouro no nariz"), e OPCIONALMENTE uma imagem de referência e/ou pasta de exemplos de estilo.

- **Com imagem:** a IMAGEM É A FONTE DA VERDADE. Copie formas, proporções, pose, cores e detalhes. Não invente nem omita partes. Lado não visível = espelhe o visível. Ignore títulos, rótulos ("front", "side"), badges, fundo e chão. Se houver várias vistas, use todas (frente = largura, lado = comprimento/altura).
- **Sem imagem:** não pare nem peça imagem. Você é o designer: monte uma ficha de design (Passo 1) a partir da frase, com proporções chunky e legíveis de jogo (cabeça grande, pernas grossas, silhueta clara), paleta de 4–7 cores coerente e 1 elemento-assinatura forte. Escolha o estilo você mesmo (padrão: ROUNDED). Mostre a ficha em poucas linhas e siga sem esperar confirmação.
- Se o usuário disse que anexou imagem mas você não consegue vê-la, avise e pergunte se deve seguir só com a frase.
- Pasta de exemplos de estilo (se houver): olhe primeiro; define o acabamento (densidade, contorno, cores), não a criatura.

## Ferramenta: SOMENTE Blender

Construa no Blender via bpy (MCP do Blender, se conectado, ou `blender --background --python script.py`). Nunca em Roblox Studio, Unity, three.js etc. Se não der para controlar o Blender, entregue UM script Python completo para colar na aba Scripting que gera modelo, luz e câmera. Notas escritas curtas.

## Passo 1 — Ler a imagem / criar a ficha

1. ESTILO: VOXEL ou ROUNDED + motivo em 1 linha.
   - VOXEL: ângulos retos, degraus, faces planas, textura pixel, olhos em bloco.
   - ROUNDED: silhueta curva de facetas, músculos arredondados chunky, cones/tubos para chifres e cauda.
   - Misto: estilo do torso+cabeça vale para tudo.
2. POSE E VISTAS (em pé, sentado, empinado, voando…; ângulo da câmera). Sem imagem: pose 3/4 frontal heroica, levemente de cima.
3. PROPORÇÕES em CABEÇAS (comprimento/altura do corpo, pernas, cauda/asa, W x H x D).
4. MAPA DE PARTES: CABEÇA / TORSO / PERNAS / CAUDA / ASAS / EXTRAS — quantidade, onde encaixa, simétrico ou de um lado só. Tabela curta se for complexo (>15 partes).
5. CORES: hex por zona (corpo, barriga/contraste, chifres/garras, cascos, detalhes escuros, metal, núcleo e borda do brilho).
6. BRILHO: quais partes emitem luz exatamente, ou "nenhuma".
7. DETALHE DE SUPERFÍCIE: facetas, studs, textura pixel, pelo/escama em degraus — tamanho e densidade.
8. CONTORNO: sim/não e cor. (Sem imagem: sim, quase preto, para leitura no Roblox.)

## Passo 2 — Bloquear a silhueta

- Câmera primeiro, no ângulo da referência; se houver imagem, use-a como background da câmera ou faça overlay 50% render+referência.
- Formas grandes, UM grupo por vez: torso, cabeça, pernas/pés, depois cauda, asas, crinas. Render rápido após cada grupo e corrija.
- Pose da imagem (ou da ficha), não pose padrão.
- Pescoços/caudas longos: cadeia de 4–8 segmentos afinando. Asas: ossos (braço + 3–5 dedos) com membranas, ou fileiras de penas. Crinas/cristas/barbatanas: fileiras em camadas escalonadas. Extras: objetos separados, com material próprio, encostados no corpo.
- Juntas se sobrepõem (sem buracos nem peças flutuando). Todo pé toca o chão: confira por script (menor Z do modelo = 0).
- Espelhe só partes simétricas.
- CHECAGEM DE PROPORÇÃO antes de detalhar: cabeça, pernas, corpo, vão sob a barriga.

## Passo 3 — Detalhar (só a seção do estilo escolhido)

### ROUNDED (low-poly facetado)
- Esferas 8–12 segmentos (ou icosfera 1–2), cilindros/cones 8–10 lados. Shade FLAT. Nunca smooth nem Subdivision.
- Mexa vértices levemente ao acaso (ou Decimate Collapse 0.3–0.5) para facetas irregulares, feitas à mão.
- Massas chunky sobrepostas (ombros, antebraços, coxas); membros grossos afinando no tornozelo e abrindo em pés largos.
- Pés/cascos/patas: cilindros/cones largos com leve bevel, cor própria.
- Chifres/caudas/barbatanas: tubos curvos afinando até a ponta (6–8 lados). Nunca cone reto nem triângulo chapado.
- Espinhos/cristas: cones/pirâmides facetados em fila, tamanhos variando.
- STUDS só se a referência tiver: placas quadradas com bevel mínimo, mesma cor da superfície (±10%), ~1/15–1/20 da largura do torso, espalhados (2–3 larguras de distância, nunca grade), girados, rentes. Nenhum em olhos, brilho, metal ou focinho.
- Partes brilhantes: cristais facetados emissivos, núcleo claro + borda mais escura.
- Metal (argolas, faixas): toro de poucos segmentos, dourado metálico com brilho.

### VOXEL (caixas com bevel)
- Só caixas com bevel de 5–8% do tamanho. Nada de esferas/cilindros.
- O mínimo de caixas que a silhueta pede (torso 2–3 caixas, cabeça 1 + focinho). Curvas = escadas de caixas inclinadas.
- Textura pixel com interpolação Closest; mesmo tamanho de pixel em todas as partes (~16 px numa face média, via UV por escala, sem esticar uma imagem 16x16 em cada face). Cor base + manchas e pontinhos claros/escuros em bloco. Sem relevos.
- Massa-assinatura (crina, placas, pelo em degraus): fileiras de caixas médias em camadas, 2–3 tons. Manchas no corpo quase rentes (≤5% da largura do torso).
- Rosto: só os traços mostrados (ou definidos na ficha). Olhos bem visíveis no ângulo principal.
- Brilho: glifos pixel rentes, chamas em degraus ou cubinhos brilhantes.

### Ambos
- CONTORNO (se o Passo 1 definiu): casco invertido — Solidify em cada parte principal (espessura ~1% da altura, Offset +1, Flip Normals ON, Rim OFF, Material Offset para material quase preto com Backface Culling ON). Não em íris, brilhos de olho, orelha interna, dentes ou manchas rentes.
- Tique todas as partes do mapa do Passo 1.

## Passo 4 — Materiais
- Um material por zona de cor, com os hex do Passo 1.
- Fosco (roughness 0.7–0.8) no corpo, chifres, cascos. Só metal brilha.
- Emission (força 3–6) só nas partes listadas como brilhantes.
- Sem texturas de imagem exceto as pixel do VOXEL. Sem ruído nem gradiente no corpo.

## Passo 5 — Renderizar, comparar, corrigir
- Estúdio: chão cinza médio com grade suave, fundo carvão escuro (não preto puro), key suave de cima, rim frio por trás, fill suave, sombras de contato suaves.
- View Transform "Standard"; a cor mais clara do corpo tem que parecer o hex, sem estourar; laterais sem virar cinza lamacento.
- Render no ângulo da referência (ou 3/4 frontal) + vista lateral; criatura complexa: + 3/4 traseira.
- Bloom/Glare só em volta do que brilha.
- Compare com a referência (ou com a ficha, se não houver imagem) e liste as 3 maiores diferenças, nesta ordem: proporções, formas/pose, cores/detalhes. Corrija e renderize de novo.
- OBRIGATÓRIO com imagem: em CADA rodada, gere uma imagem de comparação (render lado a lado com a referência recortada na mesma vista, ou sobreposição 50%; ex.: PIL/ffmpeg ou compositor do Blender), salve como `compare_N.png`, olhe-a antes de listar as diferenças e envie a última ao usuário. Comparar "de olho" sem essa imagem não vale como rodada.
- Repita 2× (até 4× se complexo) até não sobrar diferença de proporção/forma. Sem imagem, critique contra: silhueta legível em miniatura, leitura da criatura em 1 segundo, assinatura visível, nada flutuando.
- Mostre as renders finais (envie com SendUserFile) e a última lista de diferenças.

## Regras do Blender
- Salve o .blend no final.
- Shade Flat em tudo; sem Subdivision Surface. Decimate Collapse 0.3–0.5 em massas arredondadas. Mirror para simetria. Bevel pequeno (1–2 segmentos) nas arestas.
- Nomeie cada parte. Empties por grupo (Head_Grp, Torso_Grp, Legs_Grp, Tail_Grp, Wings_Grp, Extras_Grp) filhos de um objeto raiz, tudo numa coleção.
- Tudo num script re-executável: correções = mudar números e rodar de novo.

## Export Roblox (só se o usuário pedir)
- Roblox aceita UM material por mesh: junte as partes coloridas num mesh do corpo, Smart UV Project, bake de todas as cores numa textura 1024x1024 (Cycles, Diffuse, só Color). Mantenha as partes editáveis no .blend.
- Cada mesh < 20.000 triângulos — confira.
- Contorno em mesh próprio com textura preta, single-sided (não ligar Double Sided).
- Escala: 1 stud = 0.28 m; Unit System None, modelo em studs; pivô no centro entre os pés, no chão.
- FBX: Apply Scalings "FBX Unit Scale", Forward Z, Up Y, Path Mode Copy + Embed Textures ON, Leaf Bones OFF. Salve os PNG ao lado do FBX.
- No 3D Importer do Studio, Scale Unit = Studs.

## Script-base (comece por ele)
- `exemplos_voxel_fenix.py` (nesta pasta): build VOXEL completo e testado — helper `box()` com bevel + contorno, textura pixel, grupos, chão em Z=0, estúdio, 3 renders e save. Copie, troque cores/partes, rode. Para ROUNDED, mantenha a estrutura e troque `box()` por primitivas facetadas.
- Rodar pelo MCP do Blender: `exec(open(script).read(), {"OUT_DIR": pasta, "__name__": "__main__"})`.

## Aprendizados (a skill melhora a cada uso)
Regra: ao terminar CADA uso desta skill, acrescente aqui 1–5 lições novas e concretas (o que deu errado e o número/ajuste que resolveu). Não repita lição já listada; se uma lição antiga estiver errada, corrija-a. Se o script-base ganhou uma melhoria geral, atualize-o também.

### 2026-11 — Fênix Azul Neon (VOXEL, com referência)
- Não apague a cena aberta do usuário: crie uma cena própria ("Fenix") e limpe só ela. `save_as_mainfile(copy=True)` salva TODAS as cenas do arquivo — avise o usuário.
- Textura pixel uniforme sem UV: Texture Coordinate Object → Mapping escala ~2.5 → Image 16x16 Closest com projeção BOX. Escala 5 e variação ±25% ficou "granulada"; ±12% ficou bom.
- Ao aumentar a cabeça, olhos/bico/sobrancelhas ficam enterrados: posicione os traços do rosto a partir da face frontal da cabeça (y = −profundidade/2 − 0.005), nunca com número fixo.
- Nós reaproveitados com `if nome not in nodes:` não atualizam cores em re-execução: sempre reatribua os valores.
- Asas abertas para cima: raízes das penas num arco que sobe até a altura do topo da cabeça (z de 1.25 a 2.1 com cabeça em 1.5); na 1ª tentativa ficaram baixas e chapadas.
- Cauda em leque da referência sobe para trás: componente z positivo (~+0.25) na direção das penas; e precisa de mais penas/mais longas do que parece.
- Ajustes rápidos: troque números com um replace em Python com `assert trecho in texto` e rode de novo.
- Pulei a sobreposição com a referência e comparei de olho: sobraram diferenças de proporção (cabeça pequena, cauda curta e fina). Sempre gere o `compare_N.png` em cada rodada.

### 2026-11 — Soldado WW2 low poly (ROUNDED, a partir de vídeo de referência)
- Faixa de jugular feita com cilindro achatado em volta do rosto virou uma "venda" sobre os olhos: em low poly, omita a jugular ou ponha só abaixo do queixo.
- Ombros como esferas separadas (escala .14) ficaram parecendo ombreiras; .12 x .1 e braços em x=.36 (torso .32) ficaram mais naturais.
- Câmera 3/4 a z=1.9 escondia o rosto sob a aba do capacete; z=1.5 e mirando z=1.0 mostra o rosto.

### 2026-11 — Catapulta stud-style (objeto/veículo, sem referência)
- A skill serve também para objetos: estilo "stud" = VOXEL sem textura pixel (cor lisa, roughness 0.7) + studs clássicos em GRADE no topo (cilindro 12 lados, raio 0.3 stud, altura 0.2 stud, 1 por stud de área; 1 stud = 0.28 m). Peças com studs no topo, nada de studs em postes inclinados, faixas de metal ou rodas.
- Construa em unidades de stud (`S = 0.28`) e todas as medidas como múltiplos de S: o modelo já sai na escala do Roblox.
- Peças móveis (braço) num Empty pivô com os filhos em coordenadas locais; a pose muda com um número só (`ARM_TILT`). Braço de 8 studs a −30° deixa a cesta apoiada sobre a traseira; 11–13 studs fez a cesta sobrar para fora do chassi.
- Câmera 3/4 do lado da peça-assinatura (aqui a traseira, onde está a cesta); de frente ela ficou escondida atrás da estrutura.
- MCP do Blender (porta 9876) não respondia porque a extensão `bl_ext.user_default.mcp` estava com autostart desligado: habilite com `addon_utils.enable(..., persistent=True)`, `prefs.use_autostart = True`, `save_userpref()` e `bpy.ops.blmcp.server_start()` num timer de 1 s.

### 2026-11 — Kit PSX "Capitão Bunker" (soldado, tanque, buraco em corte, cabana, bombardeiro; com vídeo de referência)
- MCP do Blender da Microsoft Store: `blender.exe` dá "acesso negado"; abra com `blender-launcher.exe --online-mode --python start.py`. O add-on antigo `blender_mcp_addon` ocupa a porta 9876 com outro protocolo (chamada trava): desabilite-o e ligue `bl_ext.user_default.mcp` com `prefs.system.use_online_access = True`.
- Milhares de props (tufos de grama) com `bpy.ops` travam o MCP por minutos: gere numa malha única com bmesh (2.600 tufos em < 1 s).
- Buraco em corte (diorama): o boolean precisa CRUZAR a face frontal do bloco de terra (y=0), senão o buraco some. Faces criadas pelo boolean de um cortador sem material ficam brancas: limpe os slots e reatribua `material_index` pelo centro da face.
- Bloco de terra do diorama: profundidade ≥ 9 m, senão aparece céu por baixo com a câmera alta (z=3–5, olhando ~20° para baixo).
- `bpy.ops.object.transform_apply(scale=True)` também aplica posição e rotação (os padrões são True): os vértices viram coordenadas de mundo e testes como `if v.co.z > 0` pegam a peça inteira (telhado virou espeto, casco sem inclinação). Use `transform_apply(location=False, rotation=False, scale=True)` e, para testar faces por região do mundo, `obj.matrix_world @ poly.center`.
- Pós PSX: render 270x480 com `filter_size 0` e TAA 1, depois cor 5 bits + Bayer 4x4 + ampliação NEAREST para 540x960 (PIL).

### 2026-11 — Barra Fixa (objeto stud, com referência front/side)
- Workbench com Solidify de contorno deixou TUDO preto: o casco invertido cobre a peça. Ligue `sc.display.shading.show_backface_culling = True` (o Backface Culling do material não vale no Workbench).
- Cores claras/lavadas: `diffuse_color` é LINEAR. Converta o hex sRGB (`c/12.92` ou `((c+0.055)/1.055)**2.4`) antes de atribuir; o JSON para o Roblox continua com o hex original.
- Luz STUDIO do Workbench escurece e acinzenta o azul; FLAT + cavity (WORLD) deixa a cor igual ao hex e ainda marca as arestas.
- Para levar ao Roblox sem FBX: exporte um JSON de peças (forma, cor hex, centro, tamanho, rotação em coordenadas do Roblox: x, z, −y) e remonte com Parts. Cilindro do Roblox deita no eixo X: em pé precisa `rot (0,0,90)`.
- Enquadramento ortográfico: ortho_scale ~1.6x a altura do objeto; com 15 cortou a base, 19 coube.

### 2026-11 — Faca de Combate e Rifle de Precisão (VOXEL, com referência front/side, para viewmodel FPS)
- Ref "side" de faca em diagonal: a ponta fica alinhada ao FIO (lado claro) e o dorso desce em degraus até ela, com a serrilha no dorso perto da ponta. A 1ª versão saiu com ponta reta e cega e lâmina curta: a lâmina mede ~1,7x (cabo+pomo).
- Luneta: o fundo dela tem que encostar no topo do corpo (z do fundo ≈ topo do corpo); com o centro 0.55 acima ficou um vão visível no compare.
- Para comparar com uma vista diagonal, render ORTHO de lado (câmera em +X, rot (90°,0,90°), frente para a direita) e `compare.py` recortando a ref já basta para proporção.
- Arma nova num viewmodel: o pivô (Handle) no meio do cabo põe a guarda colada na câmera. Faca: girar -75° em Y e +50° em X para mostrar a lâmina de lado; rifle: +14° em Y para o cano apontar ao centro. Ajuste ao vivo com PivotTo no cliente e só depois grave no script.
- Skins: marque as peças pintáveis com o atributo `Skin` em vez de nomes fixos (Blade/Tip), assim modelos com mais pedaços de lâmina continuam funcionando.
- Medir em % com reference-look-calibration/look_fit_report.py: ele só conta pixels com saturação > 30, então arma cinza/preta some. Prepare com `Gumone/blender/look_prep.py` (recorta do fundo, tira sombra verde, alinha por PCA, só gira 0/180 — espelhar inverte o lado visto). A 1ª medição já pegou um vão de 0,05 entre guarda e lâmina (faca 66% → 80% ao fechar).
- Rifle travou em 65–68% em 9 ângulos de câmera e 3 variações de espessura/cano: o teto vem do desenho da referência (contorno preto grosso ≈13% da área, luneta deslocada pela perspectiva pintada), não da geometria. Parar quando a % não mexer com 2 mudanças de geometria + busca de câmera.

### 2026-12 — Dragão filhote + pedra (ROUNDED, sem referência, amostra de estilo)
- Chuviscado/granulado no corpo em EEVEE Next era a SOMBRA do casco de contorno (Solidify invertido) caindo dentro do modelo: `OUTL.use_backface_culling_shadow = True` resolve; mais samples não resolve.
- No Cycles o truque de Backface Culling não vale: o contorno cobre tudo de preto. Fique no EEVEE para contorno por casco.
- Cores vivas: hex saturado (corpo 2ee66b, barriga ffd84a), roughness 0.9 e `Specular IOR Level` 0 nas partes foscas; key ~1900 W. Pedra clara 9aa3b8 estoura com essa luz; 8c8a99 ficou certo.
- Asa chapada (cone de 4 lados achatado) parece triângulo de papel: asa de morcego = osso do braço + 3 dedos (cones finos) + membrana bmesh com Solidify 0.04, presa no ombro.
- Pedra redonda: icosfera subdiv 2, escala (1.05, 1, .88), jitter .035; subdiv 1 com jitter .09 vira diamante.

### 2026-12 — Zumbi pequeno + Monstro (VOXEL, fichas geradas no vidIQ com o prompt de model sheet)
- Gerar a ficha: Higgsfield/OpenArt grátis recusam (plano/0 créditos); vidIQ `vidiq_image_generate` (12 créditos/img, sai em gpt_image_2_6) fez as duas fichas front+side boas de primeira.
- Blender da Microsoft Store em background: `blender-launcher.exe --background --python x.py` retorna na hora (sem stdout); escreva um `*_done.txt` no fim do script e espere por ele num loop.
- Replace em lote com `assert`: `str.replace` troca TODAS as ocorrências, então um trecho repetido some antes do próprio assert e o script aborta sem gravar nada. Rode de novo sem a entrada repetida.
- Membro entre dois pontos: helper `seg(nome, a, b, espessura)` = caixa de comprimento |b−a| girada com `v.to_track_quat("Z","Y")`. Corcunda: aplique `T(p)·Rx(22°)·T(−p)` no `matrix_world` das peças acima da cintura (cabeça, braços, peito) depois de montar tudo.
- Roxo escuro (4B2E66) sai cinza-azulado com key de 480 W; 7038A8 leu como roxo. Pele lima neon: baixe a saturação do hex (A9CF55) em vez de mexer na luz.
- Quando o usuário manda um GLB pronto (Tripo, sem textura, ~500k tris em 11 peças), NÃO remodele: recolora. Projete a vista "front" da ficha nas faces voltadas para −Y que um `scene.ray_cast` vindo da frente acerta primeiro (bbox da silhueta na imagem ↔ bbox do modelo), classifique a cor em zonas (olho, osso, bermuda, sombra), passe a zona para as faces escondidas pela face visível mais próxima (KDTree < 2,5 cm) e aplique um filtro de moda (raio 1 cm) para tirar os pontinhos.
- Nessa projeção, o contorno preto da ficha pinta riscos pretos nas bordas: só aceite "buraco escuro" na frente da cabeça (n.y < −0.6, |x| < 0.12). Garras saem melhor pela geometria (ponta de baixo da mão: z < zmin + 0.11 m) do que pela cor.
- Modelo de 1 m de altura com area lights de 160 W estoura para branco; 28/16/10 W ficou certo.

### 2026-12 — Zumbi/Monstro v2 (VOXEL sem contorno, fichas de 4 vistas)
- Textura "camuflagem" das fichas novas: manchas de 3x3 px na imagem 16x16 com fatores 0.78/1.0/1.12 (1 fator por bloco) leram como as manchas da ficha; ruído por pixel não.
- Sem contorno, as luzes 480/400/250 W estouram o verde-lima para neon; 260/120/140 W ficou mais perto da ficha.
- Monstro: braços de 0,17 de espessura ficaram palitos; a ficha pede ~0,25 e ombros/cotovelos mais junto do corpo (x 0,46/0,64/0,70).
