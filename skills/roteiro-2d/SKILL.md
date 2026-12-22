---
name: roteiro-2d
description: >
  Cria vídeos narrados de canal sem rosto do zero: gera títulos, trava a história, escreve e audita o roteiro
  e leva o resultado até o MP4 final pela skill make-2d-video. Nichos: E se, História, Documentário, Geografia
  ou um pacote personalizado criado a partir de roteiros de referência. Use sempre que o usuário pedir um vídeo
  2D ou de bonecos palito sem ter a narração pronta, ou pedir títulos ou temas de vídeo, ideias para o canal,
  roteiro, script, "E se...?", "What If", "faz um vídeo sobre X", "gera 35 títulos", "próximo episódio",
  "parte 2", mesmo sem citar o make-2d-video. Se o usuário já tem a narração em áudio e quer só animar,
  use make-2d-video direto.
---

# Roteiro 2D: do tema ao vídeo

Pipeline de ponta a ponta para canal de YouTube narrado e sem rosto. Esta skill cuida de título, história e roteiro, depois entrega tudo para `make-2d-video`, que anima, renderiza e mixa.

Arquivos desta skill:
- `references/motor.md`: regras da casa, títulos, trava da história, texto para narração, CTA. Leia sempre antes de escrever.
- `references/pacote-e-se.md`, `pacote-historia.md`, `pacote-documentario.md`, `pacote-geografia.md`, `pacote-personalizado.md`: leia só o do nicho em uso. Quando motor e pacote discordam, o pacote vence.
- `scripts/auditar_roteiro.py`: mede o roteiro. Contar palavras de cabeça erra, então use o script.
- `dados/titulos-usados.md`: títulos que nunca podem ser repetidos.

## Perguntar só o necessário

O usuário não quer ser entrevistado. Deduza tudo do pedido, use os padrões abaixo e siga em frente. Não existe estado por mensagem nem portão de confirmação além destes quatro momentos, e cada um é uma pergunta curta com AskUserQuestion, recomendação em primeiro:

1. **Escolher o título**, só se não veio tema. Pule se o usuário disse para você escolher ou "faz tudo".
2. **Aprovar o roteiro**, porque depois dele vem gasto de narração e horas de render.
3. **Origem da narração**, só se não veio áudio (ver Etapa 5).
4. **Aprovar a prévia** antes do render final.

Se o usuário disse "faz tudo", "sem perguntar" ou equivalente, pule 1 e 2. Os momentos 3 e 4 continuam, porque envolvem custo ou horas de máquina.

Pergunta fora dessa lista só quando o trabalho travaria sem a resposta, no formato "Está faltando isto, você poderia me fornecer: [item]". Exemplos: pacote personalizado sem referências, ou continuação de série sem o episódio anterior.

## Padrões

| Item | Padrão | Como muda |
|---|---|---|
| Modo | Vídeo completo até o MP4 | "só títulos", "só roteiro" ou "só narração" encerram na etapa correspondente |
| Nicho | E se | Deduza do tema: fato histórico vai para História, "como funciona" para Documentário, mapa ou país para Geografia |
| Foco do canal | Nenhum | "apenas Roma Antiga" e similares |
| Episódio | Independente | "parte N": leia o roteiro ou a trava anterior |
| Duração | Formato longo do pacote | "short" usa o formato curto. Minutos viram palavras a 150 por minuto, com margem de 5% |
| Idioma | O do pedido do usuário | "em inglês" etc. Define também o `--lang` do Whisper |
| Títulos por lista | 10 | "gera 35" usa o número pedido e entrega só a lista |
| Vídeo | 16:9, 1080p, música e efeitos, estilo `dusk`, sem legendas | Short: 9:16 com legendas |

## Etapa 1: títulos

Se o usuário deu tema, pule. Caso contrário, leia `dados/titulos-usados.md`, gere os títulos conforme o motor e o pacote e ofereça os melhores na pergunta 1. Em modo "só títulos", entregue a lista numerada e termine.

## Etapa 2: trava da história

Monte o cartão da trava conforme o motor, sem parar para aprovação, e salve em `roteiros/<slug>/trava.md`. Confira na web os números do banco de fatos sempre que tiver qualquer dúvida. O que não confirmar sai do cartão, e o roteiro contorna o assunto. Um erro factual em vídeo publicado custa muito mais do que uma busca.

`roteiros/` fica ao lado de `aitrends-2d-studio/`, na pasta do projeto do usuário.

Para pacote personalizado, faça antes a construção do pacote descrita em `pacote-personalizado.md`. Essa é a única etapa de texto com aprovação própria.

## Etapa 3: roteiro

Escreva a partir da trava, salve em `roteiros/<slug>/roteiro.txt` com um único parágrafo e audite:

```bash
python "<base desta skill>/scripts/auditar_roteiro.py" roteiros/<slug>/roteiro.txt --nicho e-se --formato longo
```

Use `--nicho historia|documentario|geografia|personalizado`, `--formato curto` e `--minutos N` conforme o caso. Corrija e audite de novo até não restar falha. Se faltar texto, acrescente uma batida ou aprofunde o clímax, sem encher. Salve também `roteiros/<slug>/registro-fatos.md` com cada fato real usado.

Mostre ao usuário, nesta ordem:

```
TEMA: <título>
ROTEIRO: <parágrafo completo>
```

Depois a auditoria, o registro de fatos e um resumo de três linhas da trava (herói ou foco, regra, escolha final). Faça então a pergunta 2. Pedido de ajuste ou "mais longo" reescreve o roteiro inteiro e audita de novo.

## Etapa 4: fechamento do roteiro

Ao aprovar, acrescente o título ao fim de `dados/titulos-usados.md`, para nunca repeti-lo. Em modo "só roteiro", entregue o texto limpo em um bloco de código, sem rótulos, com a contagem de palavras e a duração estimada, e termine.

## Etapa 5: narração

`make-2d-video` precisa do áudio antes de criar o projeto. Na ordem:

1. Se o usuário já deu o arquivo, use-o.
2. Se não, faça a pergunta 3 com estas opções: gerar com uma ferramenta de voz conectada na sessão, como `creative_generate_speech` ou `vidiq_voiceover_generate`, avisando que consome créditos; ou o usuário grava e envia o arquivo.
3. Na ElevenLabs, cada geração aceita no máximo 5.000 caracteres e cada caractere custa cerca de um crédito no `eleven_v4`, e a estimativa não acusa nenhum desses dois limites. Divida roteiros maiores em uma pausa natural, sem mudar o texto, use uma versão de cada parte e diga ao usuário quantos créditos são necessários antes de gerar.
4. Depois de gerar, salve o áudio em `roteiros/<slug>/`. Se a ferramenta não entregar um arquivo local, peça o caminho do arquivo baixado.

Nunca altere o texto ao narrar. A sincronização depende de áudio e roteiro serem idênticos.

## Etapa 6: vídeo

Carregue a skill `make-2d-video` e siga o pipeline dela com estes ajustes, que valem como preferência do usuário:

- **Estágio 1:** nada de perguntas. Tudo já foi decidido nos padrões.
- **Estágio 2 (instalação):** se `aitrends-2d-studio/render.mjs` não existir, instale. Use a pasta do projeto atual. Se a sessão não tiver pasta de projeto, peça uma com `request_directory`, porque a pasta temporária some com a sessão. Evite pasta dentro do OneDrive, que sincronizaria `node_modules` e renders.
- **Dependências Python:** nada de `pip` no Python do sistema. Crie o ambiente com `uv venv --python 3.13 .venv` dentro de `aitrends-2d-studio/`, instale com `uv pip install --system-certs --python .venv/Scripts/python.exe numpy scipy faster-whisper` e rode as ferramentas com esse Python. A opção `--system-certs` é necessária porque a rede deste PC intercepta TLS.
- **Estágio 3:** crie o projeto com `--voice` e `--script roteiros/<slug>/roteiro.txt`, depois alinhe com o script simples: `tools/transcribe.py --project projects/<slug> --script projects/<slug>/input/script.txt --lang <idioma> --model small`. O alinhamento precisa ficar em 90% ou mais.
- **Estágio 4:** a trava alimenta `story/bible.md`. Herói e elenco viram o elenco com uma cor-assinatura cada. O detalhe plantado vira motivo visual recorrente. Regra, crise e escolha viram os atos e o plano de música. Textos em tela usam o idioma do roteiro.
- **Estágio 5:** use o estilo padrão sem renderizar a grade, a menos que o usuário peça para comparar.
- **Estágio 8:** mostre a prévia e faça a pergunta 4. Depois do render final, entregue o MP4 com `SendUserFile` e diga onde ele ficou.

## Próximo episódio

"Próximo" recomeça na Etapa 1. "Parte N" pula para a Etapa 2 mantendo nomes, regras e números do episódio anterior.
