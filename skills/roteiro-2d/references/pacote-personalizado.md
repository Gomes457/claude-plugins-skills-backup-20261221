# Pacote de nicho: Personalizado

Para qualquer nicho sem pacote próprio, como crimes reais, mitologia, ciência, esporte ou finanças. Exige dois ou três roteiros de referência, ou mais de dez títulos. Sem isso, diga "Está faltando isto, você poderia me fornecer: roteiros ou títulos de referência".

Se o usuário colar um pacote exportado antes, use-o e pule a construção.

## Construção do pacote

Leia as referências e gere um pacote de rascunho no mesmo formato dos outros pacotes: promessa, três a cinco formatos de título (modelos, nunca títulos copiados), banco de assuntos, campos da trava, voz, aberturas, arco com orçamento de palavras, comprimento, nome da seção de verificação e uma amostra de ritmo original. Acrescente os títulos de referência a `dados/titulos-usados.md`, para não repeti-los.

- Meça, não chute: pessoa e tempo verbal, média de palavras por frase, reticências e perguntas por mil palavras e a proporção de cada etapa do arco, tudo contado nas referências. Use `scripts/auditar_roteiro.py` em cada referência para obter os números.
- Nomeie três a cinco movimentos característicos que as referências repetem, como um formato de linha recorrente, um tipo de piada ou um truque de ritmo, e reescreva cada um como regra com suas próprias palavras.
- Se vieram só títulos, marque voz e arco como PROPOSTOS e peça "Está faltando isto, você poderia me fornecer: um roteiro de referência completo".
- Nunca reutilize uma linha de referência, em lugar nenhum.

Pergunte uma vez se o pacote está aprovado. Depois disso, ele controla o restante da sessão. Na auditoria, passe as faixas medidas com `--min`, `--max`, `--frase-min`, `--frase-max`, `--retic-min`, `--retic-max`, `--perg-min` e `--perg-max`.

## Exportar

Ao fechar o roteiro, ofereça uma vez imprimir o pacote aprovado, para o usuário colar em uma sessão futura e pular a construção.
