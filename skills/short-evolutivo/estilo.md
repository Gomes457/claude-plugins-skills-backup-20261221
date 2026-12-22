# Estilo — Short 3D evolutivo ("SE...") do soldado low-poly

Bíblia de estilo medida a partir de três vídeos do mesmo criador (dois Shorts + um Reel de bastidores onde ele mostra o método). Todos os números abaixo saíram de decomposição quadro a quadro; onde a leitura foi visual e não automática, está marcado.

## Identidade visual

- 100% render 3D low-poly estilo Blender. Zero filmagem, zero stock, zero asset embutido.
- Herói fixo: soldado cartoon de uniforme verde-oliva estilo Segunda Guerra, capacete arredondado, botas marrons, proporções de boneco. Mesma malha nos três vídeos.
- Mundo: selva de árvores-bolha, tufos de grama instanciados, chão de terra com folhas; bambu; objetos cotidianos em escala absurda (geladeira retrô) quando o tema pede.
- Paleta saturada: verdes fortes, terra quente, objeto-herói em cor chapada viva (ciano, vermelho, branco, creme, preto).
- Grade: saturação alta, contraste normal, vinheta leve, pretos limpos.
- Luz: sol CG + céu (dia), key única fraca (noite). Sombras limpas, sem realismo.

## Métricas de formato (medidas)

| Vídeo | Duração | Planos | Cortes/min | Plano médio | Voz | Música | SFX |
|---|---|---|---|---|---|---|---|
| Bambu / abrigo (referência 1) | 63,97 s | 51 | 46,9 | 1,25 s | TTS (a confirmar) | não | 37 (31 pop + 6 ding) |
| Geladeira nuclear (referência 2) | 50,29 s | 48 | 56,1 | 1,19 s | a confirmar (classificador: humana 0,53) | não | 17 |
| Making-of (Reel do criador) | 45,67 s | 21 | 26,3 | 2,2 s | humana | não | 2 |

Formato: 1080×1920, 30 fps, vertical 9:16. Legenda queimada no vídeo.

## Roteiro: a gramática do "SE"

1. **Primeira palavra = "SE".** Os dois Shorts analisados abrem com a legenda "SE" no primeiro frame. É uma hipótese absurda em segunda pessoa.
2. **Evolução obrigatória.** Nada funciona de primeira. Cada falha (carimbo MORTO) ensina uma correção que aparece na tentativa seguinte. O prompt do próprio criador, visível no Reel: *"Me dá um desafio de sobrevivência pro meu Short 3D e conta como uma evolução: cada vez que o buraco falha, ele fica melhor."*
3. **Prova numérica.** Números grandes em amarelo: "QUATRO metros", "700 MIL POR ANO", "84% MENOS", "260 KM/H", "1/8", "1/64", "1/1000", "1 METRO". Número sem contexto visual não entra.
4. **Carimbos de estado.** MORTO (badge caveira vermelha + texto branco) marca cada tentativa fracassada; SOBREVIVEU (amarelo + confete) fecha a solução que funciona.
5. **Fecho duplo.** Última fala emenda na primeira (loop) e um CTA curto pede comentário ("COMENTA EDITA … criar shorts 3d" no Reel).
6. **Tom:** explicativo, deadpan, sem piada escrita; o humor vem da situação (geladeira voando a 260 km/h).

Beats típicos (8–10 por vídeo, ~150 palavras):

```
SE [hipótese absurda]
→ tentativa 1 (errada)
→ MORTO
→ correção 1 (por que falhou → o que muda)
→ tentativa 2
→ MORTO / odds
→ correção 2
→ ...
→ solução final
→ SOBREVIVEU
→ twist / CTA
```

## Legendas (packaging principal)

- Fonte pixelada bold, branco com contorno preto espesso, terço inferior da tela, uma palavra por vez (às vezes duas), queimada no vídeo.
- Sincronia palavra a palavra com a narração; corte de legenda no mesmo frame do corte de imagem quando possível.
- Cores por função: branco = padrão; amarelo = ênfase, número, termo-chave; verde = solução/ganho; vermelho = perigo/morte.
- Palavras nunca em caixa alta uniforme no meio da frase; a ênfase vem por cor e tamanho.

## Overlays e cartões

- **MORTO:** badge circular vermelho com caveira + a palavra abaixo; entra no corte da falha.
- **Contadores:** "1/8", "1/64", "1/1000" em amarelo com rótulo pequeno ao lado ("1 METRO", "VEZES").
- **Callouts verdes animados:** "84% MENOS", "ALAGA", "CAPIM", "TELHADO" — mudam de tamanho/posição no ritmo da fala.
- **Placas de madeira com fato:** "ANIMAL MAIS MORTAL — 700 MIL POR ANO" (27,4–29,0 s), "PAREDES TRANCADAS" (51,5–53,7 s).
- **Sublinhado vermelho de pincel** sob palavra-chave ("parabéns", 62,0–64,0 s).
- **Selo verde "84% MENOS"** (35,8–38,4 s).
- Camadas persistentes: um overlay fica na tela por 2–6 s atravessando cortes, não é recriado por plano.

## Câmera

- Câmera virtual: dolly, truck, tilt-up, orbit. Movimento matematicamente suave; nunca handheld, nunca caça de foco.
- Lente equivalente ~35–50 mm; personagem centralizado, cenário preenchendo o quadro vertical.
- Inserts: top-down (esteira sobre o buraco), cutaway de terreno em camadas (geladeira enterrada), close de objeto.
- Cada plano dura 1,0–1,5 s e corta na palavra da narração.

## Som

- **Sem música.** Medido nos dois Shorts: stem de música em −35,7 dB (silêncio).
- Voz: narração masculina PT-BR, tom explicativo. Leitura de TTS no vídeo do bambu (0,636 TTS contra 0,273 humana) — a confirmar.
- SFX: pop/ding em quase todo corte — 37 efeitos em 64 s (31 pop + 6 ding), ~1 a cada 1,7 s. Cada evento visual (queda, carimbo, contador, encaixe) tem seu gatilho.
- O pulso do vídeo é o pop no corte, não a trilha.

## Cenários e assets reutilizáveis

- Soldado low-poly riggado (mesma malha; animações: caminhar, deitar, levantar, segurar, cavar).
- Selva: árvores-bolha com copa em camadas, troncos retorcidos, tufos de grama, chão de terra com folhas claras; bambuzais.
- Estruturas: esteira de bambu sobre buraco, plataforma, telhado de palha, cabana sobre estacas, trincheira, caixa/ataúde de madeira.
- Objetos-herói: geladeira retrô (ciano, vermelho, branco, creme, preto), cano em U, balde, lanterna, panelas de barro.
- Animais: rato cinza-arroxeado, cobra listrada; pastor-alemão low-poly (vídeo da geladeira, 48,5–49,3 s).
- Geladeira como objeto-herói: variantes de cor (ciano, vermelho, branco, creme, preto) funcionam como estados da evolução; cutaway de terreno em camadas mostra a geladeira enterrada; fecho com neve desenhada a traço e blocos de brinquedo dentro da geladeira.
- Props de cena: placas de madeira, discos de madeira, escada.

## Montagem

- Corte seco no tempo da fala; texto e imagem trocam juntos.
- Alternância constante entre plano de demonstração, insert e reação — nunca dois planos do mesmo tamanho seguidos.
- Loop: a última fala emenda na primeira; CTA depois do twist.
- Ritmo: 45–57 cortes/min; planos de 1,0–1,3 s.

## Checklist de QA do estilo

- [ ] Primeiro frame/legenda é "SE"?
- [ ] Toda falha tem carimbo MORTO e gera uma melhoria visível?
- [ ] Números grandes na tela (amarelo)?
- [ ] SOBREVIVEU no fecho + twist/CTA?
- [ ] Legendas palavra a palavra, pixel font, sincronizadas?
- [ ] Pop em cada corte, zero música?
- [ ] 1080×1920, 30 fps?
- [ ] Personagem e assets reutilizados, sem detalhe novo gratuito?

## Evidências

- Relatórios completos do rea-video: `C:\Users\fabia\rea-video-work\out\main\report.html` (bambu), `C:\Users\fabia\rea-video-work\out\ig\report.html` (making-of).
- Decomposição do vídeo da geladeira: `C:\Users\fabia\rea-video-work\out\qvw\`.
- OCR desligado na máquina de análise: textos de legenda foram lidos a olho; palavras isoladas podem variar — a confirmar.
