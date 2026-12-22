# Horários visíveis no site

## Intenção e objetivo
Deixar claro para quem consulta o site que o Bello abre de segunda a sábado, das 18h às 23h30, e não abre aos domingos.

## Escopo e restrições
Atualizar o horário já visível em `site/index.html` para incluir domingo fechado e mostrar o mesmo horário na página `site/mapa.html`. Manter o selo existente de aberto/fechado, que já usa o horário de São Paulo e a configuração com domingo sem expediente. Reutilizar os estilos atuais, sem adicionar JavaScript, dependências ou alterar a ficha do Google Maps.

## Fora do escopo
Não mudar os horários de funcionamento, preços, outras páginas, regras de feriados ou publicar o site na Cloudflare.

## Abordagens consideradas
1. Atualizar apenas o horário da página inicial: menor alteração, mas quem entra direto no mapa não vê o expediente semanal.
2. Atualizar a página inicial e exibir o horário também na página do mapa: recomendada, pois atende os dois pontos de entrada do pedido sem duplicar lógica; apenas repete o texto apresentado.
3. Alterar a ficha do Google Maps: fora do escopo do código local e requer acesso administrativo externo.

## Escolha proposta
A abordagem 2. Os dados existentes já indicam domingo fechado; a mudança será apenas tornar o horário explícito nos dois lugares visíveis.