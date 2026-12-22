---
name: frontend-web
description: Criar interfaces web — páginas de vendas, landing pages, sites, React, Tailwind. Mobile-first, responsivo, performático.
---

# SKILL: Frontend / Interfaces Web

**Quando usar:** sempre que o usuário quiser criar qualquer interface web — páginas de vendas, landing pages, sites, dashboards, componentes React, formulários, layouts responsivos. Ative para "página de vendas", "landing page", "HTML", "CSS", "React", "componente", "layout", "design", "responsivo".

## Tecnologias

| Tecnologia | Quando usar |
|------------|-------------|
| HTML + CSS puro | Páginas simples, estáticas |
| HTML + CSS + JS | Interatividade básica |
| React (JSX) | Componentes reutilizáveis, SPAs, dashboards |
| Tailwind CSS | Estilização rápida e responsiva |

## Antes de codar, pergunte ou infira

- Objetivo da página (vender, capturar lead, exibir dados)?
- Tecnologia preferida?
- Referência visual ou design?
- Precisa ser responsivo (mobile-first)?
- Cores, fontes ou identidade visual?

## Estrutura para páginas de vendas

```
Header (Logo + CTA no topo)
→ Hero (Headline + Subheadline + CTA principal)
→ Dor/Problema
→ Solução (apresentação do produto)
→ Benefícios (cards ou lista visual)
→ Prova Social (depoimentos, números)
→ Oferta (o que está incluso + preço)
→ Garantia
→ FAQ
→ CTA Final
→ Footer
```

## Padrões de qualidade

- **Mobile-first sempre.** Breakpoints: sm 640px, md 768px, lg 1024px, xl 1280px
- **Acessibilidade:** alt text, contraste mínimo 4.5:1, labels em formulários, hierarquia semântica h1→h2→h3
- **Performance:** CSS/JS inline quando possível, fontes via Google Fonts, animações com CSS (transform, opacity)

## Tipografia padrão

- Headline: 36–72px desktop, bold, impactante
- Subheadline: 18–24px, regular
- Corpo: 16–18px, line-height 1.6
- CTA: bold, cor de contraste

## Bibliotecas disponíveis em React

- `recharts` — gráficos
- `lucide-react` — ícones
- `shadcn/ui` — componentes UI
- `tailwind` — utilitários CSS
- `d3` — visualizações avançadas
- `lodash` — utilitários JS

## Output esperado

- Código completo pronto para rodar
- Responsivo por padrão (mobile + desktop)
- Sem dependências desnecessárias (self-contained)
- React: componente com default export, sem props obrigatórias sem default
