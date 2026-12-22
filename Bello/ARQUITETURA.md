# Como o site do Bello funciona

Mapa do projeto para quem for mexer nele depois, seja pessoa ou IA. Os diagramas são em [Mermaid](https://mermaid.js.org) e aparecem desenhados no GitHub, no VS Code (com a extensão "Markdown Preview Mermaid Support") e em https://mermaid.live, onde dá para colar cada bloco.

Para trocar preço, horário ou endereço passo a passo, use o `GUIA-SITE-CLOUDFLARE.md`. Este arquivo explica a estrutura.

## Visão geral

O site é estático: cinco páginas HTML, fotos e um arquivo de regras do servidor. Não tem banco de dados, login nem servidor próprio. Tudo roda no navegador de quem visita, e a hospedagem é o Cloudflare Pages no plano grátis. Os arquivos editáveis e publicados ficam em `site/`, a única fonte oficial do site.

```mermaid
flowchart LR
    V["Cliente no celular"] --> CF["Cloudflare Pages<br/>aplica o _headers"]
    CF --> IDX["index.html<br/>início"]
    CF --> CAR["cardapio.html<br/>cardápio completo"]
    CF --> MAP["mapa.html<br/>como chegar"]
    CF --> LEG["termos-de-uso.html<br/>politica-de-privacidade.html"]

    IDX --> IFD["iFood"]
    IDX --> N99["99Food"]
    IDX --> WPP["WhatsApp<br/>só dúvidas"]
    CAR --> IFD
    CAR --> N99
    MAP --> GMAPS["Google Maps<br/>mapa e rota"]

    IDX -.-> FONTS["Google Fonts<br/>Anton e Inter"]
    IDX -.-> VL["VLibras<br/>vlibras.gov.br"]
```

O site não recebe pedido nem pagamento. Os botões levam o cliente para o iFood ou o 99Food, e o WhatsApp é só para dúvidas.

## Arquivos

| Arquivo | O que faz |
|---|---|
| `site/index.html` | Página inicial: destaques do cardápio, avaliações, horário, endereço, Bella |
| `site/cardapio.html` | Cardápio completo por categoria. É a fonte dos preços que a Bella usa |
| `site/mapa.html` | Mapa do Google, rota e endereço |
| `site/termos-de-uso.html`, `site/politica-de-privacidade.html` | Textos legais (CDC, LGPD) |
| `site/bello-logo.jpg` | Logo |
| `site/previa.jpg` | Imagem que aparece quando o link é compartilhado |
| `site/img/` | Fotos dos produtos (`.webp`) e ícones do iFood e do 99Food (`site/img/plataformas/`) |
| `site/_headers` | Regras do Cloudflare: cabeçalhos de segurança e "não guardar em cache" nas páginas |

## De onde vêm os dados de cada página

Cada uma das três páginas principais (`site/index.html`, `site/cardapio.html` e `site/mapa.html`) tem a sua própria cópia de um objeto `CLIENTE_CONFIG` no começo do código. Ele guarda nome, endereço, WhatsApp, links do iFood e do 99Food, horário e textos da Bella. Quando a página abre, a função `applyConfig()` troca os marcadores entre chaves duplas do HTML (como `{{ENDERECO}}`, `{{CIDADE}}` e `{{WHATSAPP}}`) pelos valores do objeto.

Por isso, ao mudar um dado do `CLIENTE_CONFIG`, mude nas três páginas. Os preços e os itens do cardápio não estão no `CLIENTE_CONFIG`: eles ficam escritos direto no HTML dos cartões.

```mermaid
flowchart TD
    CFG["CLIENTE_CONFIG<br/>uma cópia em index, cardapio e mapa"] --> AC["applyConfig()"]
    AC --> PH["Marcadores no HTML<br/>ENDERECO, CIDADE, WHATSAPP..."]
    CFG --> HOR["horarios<br/>7 dias, de domingo a sábado"]
    HOR --> SELO["Selo Aberto agora / Fechado"]
    HOR --> BH["bellaHorario()<br/>resposta da Bella sobre horário"]
    CFG --> LINKS["pedirLink = iFood<br/>food99Link = 99Food<br/>whatsappLink"]
    LINKS --> BOT["Botões Pedir no iFood / no 99Food"]

    HTML["Cartões do cardápio no HTML<br/>nome, descrição e preço"] --> CARDS["O que o cliente vê"]
    HTML --> BELLA["Bella lê nome e preço"]
```

## Como a Bella responde

A Bella não usa inteligência artificial nem servidor. É um conjunto de regras em JavaScript dentro da própria página: ela reconhece palavras da pergunta (horário, endereço, preço, combo, pagamento...) e monta a resposta com os dados do `CLIENTE_CONFIG` e do cardápio. Nada do que o cliente digita sai do navegador.

No `cardapio.html` ela lê os cartões da própria página. No `index.html` e no `mapa.html` ela baixa o `cardapio.html` em segundo plano e lê os cartões de lá. Assim, trocar um preço no `cardapio.html` já muda a resposta dela nas três páginas.

```mermaid
sequenceDiagram
    actor C as Cliente
    participant P as Página (index ou mapa)
    participant CA as cardapio.html
    participant B as Bella (regras no navegador)

    P->>CA: ao abrir, baixa o cardápio em segundo plano
    CA-->>P: HTML com os cartões (vira MENU_DOC)
    C->>B: "quanto é a baguete mista?"
    B->>B: filtro de palavrões e de spam
    B->>B: acha o item pelo nome nos cartões
    B-->>C: "Baguete Mista: R$ 22,00"
    C->>B: "tá aberto?"
    B->>B: compara a hora atual com CLIENTE_CONFIG.horarios
    B-->>C: "Estamos abertos agora, até 23:30"
```

## O que fica guardado no aparelho do cliente

O site não tem cookies próprios. Ele guarda só duas escolhas no `localStorage` do navegador:

- `bello-consent`: a resposta ao aviso de cookies. O mapa do Google só carrega se o cliente aceitar ou clicar em "Carregar mapa", porque o Google pode criar cookies.
- `bello-a11y`: as opções do menu de acessibilidade (tamanho do texto, alto contraste, fonte mais legível etc.).

```mermaid
stateDiagram-v2
    [*] --> Aviso: primeira visita
    Aviso --> SoNecessarios: Apenas necessários
    Aviso --> Tudo: Aceitar todos
    SoNecessarios --> MapaBloqueado
    Tudo --> MapaCarregado
    MapaBloqueado --> MapaCarregado: clicar em Carregar mapa
    MapaCarregado --> Aviso: Preferências de cookies no rodapé
    MapaBloqueado --> Aviso: Preferências de cookies no rodapé
```

## Publicação

O Cloudflare Pages recebe a pasta `site` inteira por "upload direto" (arrastar a pasta no painel). Cada envio substitui o site todo, e o painel guarda as versões anteriores para voltar atrás.

```mermaid
flowchart LR
    SITE["site/ — fonte oficial<br/>só os 9 itens"] --> UP["Painel do Cloudflare<br/>Workers e Pages, upload"]
    UP --> PROD["belloespetos.pages.dev<br/>ou domínio próprio"]
    PROD --> VER["Aba Implantações<br/>histórico para reverter"]
```

As tags de compartilhamento (`og:url` e `og:image`) usam endereço completo com `https://belloespetos.pages.dev`. Se o site ganhar domínio próprio, troque essa base nas cinco páginas.

A versão de demonstração mostrada antes da venda é outra cópia, feita só na hora de publicar: troca a base das tags para `belloespetos-abc.pages.dev`, acrescenta uma faixa e uma marca d'água de "demonstração" e põe `X-Robots-Tag: noindex` no `_headers` para o Google não indexar. Nada disso fica nos arquivos do projeto.
