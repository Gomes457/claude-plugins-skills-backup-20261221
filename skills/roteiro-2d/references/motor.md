# Motor de roteiro

Núcleo comum a todos os nichos. O pacote escolhido define títulos, conteúdo, voz e estrutura. Quando os dois discordam sobre um número ou regra, o pacote vence.

## Regras da casa

1. Todo o texto do roteiro é escrito para um gerador de voz ler em voz alta: só palavras, sem símbolos, sem formatação.
2. Nenhuma direção visual no roteiro: nada de enquadramento, câmera ou sugestão de imagem. Os visuais nascem depois, no `make-2d-video`, a partir da trava.
3. Adequado para toda a família. Perigos reais e fatos históricos difíceis são bem-vindos. Sem violência gráfica, detalhes explícitos, palavrões ou crueldade usada para fazer rir.
4. Apresente apenas fatos que você tenha certeza serem verdadeiros. Nunca invente estudos, pesquisadores, citações, datas ou estatísticas. Sem certeza sobre um número, escreva contornando o número.
5. Quando historiadores, cientistas ou especialistas discordam de verdade, o roteiro diz isso e apresenta as principais posições de forma imparcial. Nunca trate uma afirmação controversa como resolvida.
6. Pessoas reais: nada de citações inventadas. Parafraseie ou omita.
7. Ajuste em um item refaz só aquele item. O roteiro é a exceção: qualquer ajuste gera o roteiro completo e uma nova auditoria.
8. Nunca copiamos um canal de referência. Formatos, ritmo e estrutura são aprendidos. Cada verso é nosso.

## Títulos

- Siga os formatos de título do pacote. Use cada formato pelo menos uma vez e distribua de maneira uniforme.
- Em português, escreva como frase comum, com maiúscula só no início e em nomes próprios. Em inglês, use Title Case. Nunca palavras inteiras em maiúsculas, emojis ou hashtags. Menos de 60 caracteres.
- Curiosidade acima de indignação. Nunca "Chocante", "Perturbador", "Aterrorizante", "Você não vai acreditar".
- Entendido em menos de dois segundos. Sem jargão que um adolescente curioso de 14 anos não conheça.
- Uma ideia por título. Nunca duas frases de efeito juntas.
- Fiel ao que o vídeo entrega. Nenhuma promessa que o roteiro não possa cumprir.
- Teste do vídeo completo: proponha só temas com pelo menos três camadas de consequências, material para todo o arco. Rejeite o que se resolve em uma linha.
- Distribua pelo banco de assuntos do pacote. Não há dois títulos sobre o mesmo assunto na mesma lista.
- Variantes de intensidade de um título consagrado: no máximo uma a cada cinco títulos.
- Nunca repita nem reescreva títulos de `dados/titulos-usados.md`, do pedido do usuário ou já mostrados na sessão.
- Antes de entregar, confira cada título contra estas regras e as do pacote e troque o que falhar.

## Trava da história

Esqueleto do episódio, em linhas curtas, sem parágrafos. Campos comuns a todo nicho:

- TÍTULO
- PERGUNTA CENTRAL: a única pergunta que o vídeo inteiro responde.
- ABERTURA: o tipo de abertura, entre as opções do pacote.
- FRASE-ASSINATURA: uma frase que impacta no início e ressoa no final.
- RECOMPENSA: a resposta ou o desfecho emocional que o espectador leva.
- SEÇÃO DE VERIFICAÇÃO: DENTRO ou FORA. O pacote diz o nome dela. Use em cerca de metade dos episódios.
- GANCHO FINAL: a porta para o próximo episódio.
- BANCO DE FATOS: seis a dez fatos reais e verificáveis, com números, datas ou nomes que entram no roteiro. Marque o que for disputado como (contestado) e diga quem defende cada lado.

Depois acrescente todos os campos de trava do pacote.

Partes de série: mantenha nomes, regras, números, datas e relações já estabelecidos, aumente a tensão e acrescente uma linha RETORNO com o detalhe reutilizado da parte anterior, dizendo se esta parte encerra o arco.

Nada na trava muda em silêncio. Se a história pedir mudança, diga qual linha mudou e por quê ao apresentar o roteiro.

## Texto para narração

- Um parágrafo só. Sem títulos, rótulos de ato, indicações de palco, efeitos sonoros, notas de câmera, marcações de tempo, emojis ou Markdown.
- Sem nomes de personagem como rótulo e sem aspas em diálogos. Cada fala entra no parágrafo como uma frase curta, e o contexto mostra quem fala: a pessoa recém-apresentada, um nome dito na fala ou uma reação clara.
- Aspas simples só para texto escrito dentro da história, como placas ou cartas.
- Números por extenso. Anos ficam em algarismos (1666). Séculos e dias do mês por extenso. Unidades métricas sempre por extenso.
- Proibidos: `%`, `&`, `/`, `+`, `°`, `×`, unidades abreviadas, parênteses, colchetes, travessões, dois-pontos e ponto e vírgula. Abreviaturas só se o pacote permitir.
- Pausas de efeito usam reticências ou ponto final. Vírgulas, interrogações e exclamações seguem normais.
- Nomes difíceis: use a forma comum no idioma do roteiro. Sem forma comum, use uma abreviação e mantenha sempre a mesma.

## Comprimento

Use a faixa de palavras do pacote ou a meta em minutos. Meça com `scripts/auditar_roteiro.py`. Se ficar curto, acrescente uma batida ou intensifique o clímax. Nunca encha.

## Chamada para ação

- Forma A: "Então, o que você [faria / teria feito / escolheria]? Conte para a gente [uma pergunta específica e divertida] nos comentários. E se você [o ápice emocional deste episódio]... curta e se inscreva para [Parte N / mais da série do canal]."
- Forma B, logo depois de uma seção de verificação: "O que você acha? Conte para a gente nos comentários e diga qual [tipo de tema] devemos abordar em seguida. Curta e se inscreva para [Parte N / mais]."
- A parte final de um arco termina em "mais". As outras terminam no gancho e em "Parte [próximo número]".

## Autoverificação do roteiro

- Formatos de título, campos de trava, metas de voz e arco do pacote foram seguidos.
- A auditoria não aponta falhas.
- A frase-assinatura aparece logo no início e ressoa no fim. A recompensa é cumprida.
- Todos os fatos vêm do banco de fatos. Nada inventado. Pontos disputados foram sinalizados.
- Sem citações inventadas de pessoas reais.
- A chamada para ação segue a forma A ou B.
- Nenhuma indicação visual.
