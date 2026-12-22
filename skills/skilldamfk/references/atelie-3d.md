# Formato principal: Comercial Ateliê 3D

Este é o formato padrão da skill. Ele usa as fontes, o texto cinético e o estilo de narração descritos no SKILL.md (estilo "comenta COBRÔ"). Onde este roteiro fala em "legenda karaokê", use o texto cinético do Cobrô: grotesca negrito, itálico serifado e marca-texto, montado palavra por palavra no tempo da voz.

**Troca de fonte obrigatória:** todo texto na tela (frases, cartões e o slogan) segue as "Regras da troca de fonte" do SKILL.md, com grotesca, itálico serifado na palavra de emoção e marca-texto rosé na palavra de ação. Os cartões dos produtos levam o nome em grotesca e o detalhe em itálico ("Caneca com nome — *do seu jeito.*").

## OBJETIVO
Comercial da MKF Personalizados e Perfumaria com 30 s, vertical 1080×1920, a 60 fps, mais uma versão 16:9 com o layout refeito. É uma viagem 3D contínua (three.js) por um ateliê estilizado, guiada por uma fita lavanda (o "fio condutor") que liga cada produto. Abre num fundo branco com o logo da MKF e fecha num fundo lavanda escuro com o logo e "Eternizando Momentos.", seguido do cartão de contato.

## IDEIA
Cada peça guarda um momento. A fita leva a câmera por: caneca e camiseta em branco, personalização ("Mãe" sendo estampado), vitrine de canecas, camisetas e perfumes, o momento de presentear e a embalagem com a marca. No final, o ateliê vira uma pequena vitrine iluminada debaixo do logo.

Quando houver fotos dos produtos da semana, elas substituem os itens genéricos da VITRINE, como texturas ou cards.

## VISUAL
- Paleta: **lavanda** como cor principal e branco como base, com toques de creme e madeira clara. O rosé do logo aparece só no próprio logo e no marca-texto.
- Os produtos são os protagonistas, com luz de estúdio suave, sombras macias e reflexos discretos na cerâmica e nos frascos.
- A fita lavanda fica sempre visível.
- A luz evolui: manhã clara no ateliê, depois luz quente no presente, e no final um fundo lavanda profundo com halo.
- Câmera com curvas suaves, desfoque de movimento seletivo e bloom leve. Os textos ficam sempre nítidos.

## CÂMERA E INTERFACE
Comece com uma vista de cima e mergulhe atrás da fita. Alterne travellings baixos rente à bancada com subidas aéreas curtas. Os cartões são brancos e arredondados, com borda lavanda, e trazem o nome do produto e "Personalizado do seu jeito". Os chips dizem "Pronto em 3 a 5 dias úteis" e "Portal D'Oeste 1". Mantenha tudo nas áreas seguras, sem cobrir o produto e sem legenda em tela cheia. Use o logo como arquivo (`assets/logo-mkf.png`).

## ROTEIRO POR TEMPO (s)
| Tempo | Cena | O que acontece |
|---|---|---|
| 0,0–2,0 | LOGO | O logo em fundo branco encolhe até virar a ponta da fita lavanda e revela o ateliê. |
| 2,0–6,0 | EM BRANCO | A fita corre por canecas e camisetas brancas. Cartão: "Escolha o modelo". |
| 6,0–11,0 | PERSONALIZAÇÃO | A caneca gira e "Mãe" surge letra por letra. Depois, "Família Gomes" é estampado numa camiseta. Chip: "Nome, foto ou frase". |
| 11,0–17,0 | VITRINE | Caneca com foto, caneca com nome, camisetas de família, camiseta com frase e perfumes. Cada item ganha um cartão rápido. |
| 17,0–21,0 | PRESENTE | Luz quente. Mãos estilizadas entregam uma caixa com caneca e perfume, e o laço lavanda se desfaz. Chip: "Aniversário, Dia das Mães, casamento…". |
| 21,0–24,5 | EMBALAGEM | Caixa branca com a marca MKF e o cartão "Feito com carinho". A fita vira um laço. |
| 24,5–27,0 | MARCA | O ateliê recua e vira uma vitrine pequena no fundo lavanda escuro, com o logo no halo e "Eternizando Momentos." |
| 27,0–30,0 | CONTATO | "Peça já:" com @mkf_personalizados, WhatsApp (11) 95790-2159 e Portal D'Oeste 1 – Osasco. |

## NARRAÇÃO (ElevenLabs, feminina calorosa, pt-BR)
> "Tem presente que se compra… e presente que se guarda pra sempre.
> Na MKF, cada peça começa com você.
> Seu nome, sua foto, a sua frase.
> Canecas, camisetas… e perfumes pra completar o carinho.
> Pronto em três a cinco dias úteis.
> MKF Personalizados e Perfumaria. Eternizando momentos.
> Chama no WhatsApp ou no Instagram!"

Grave a voz primeiro e alinhe a edição às pausas, sem esticar o áudio. O texto cinético segue os tempos de cada palavra.

## MÚSICA E SOM
Trilha pop acústica leve, licenciada ou original. Ela cresce na vitrine, suaviza no presente e fecha com um acorde aberto na marca. SFX: tic no logo, deslizar de fita, prensa na personalização, pop nos cartões, borrifo de perfume, papel de presente, laço e brilho final. A música fica sempre abaixo da voz. Alvo de −14 LUFS, com pico real de no máximo −1 dBTP.

## ENTREGA
Siga as fases: arquivo de tempos, animatic, cenas, prévia e revisão. Exporte o master vertical em H.264, a versão 16:9, um master de alta qualidade e os stems de áudio (voz, música e SFX).
