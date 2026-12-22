---
name: skill-frontend
description: Cria páginas web, landing pages, páginas de vendas, páginas de captura e interfaces frontend para produtos digitais. Use esta skill sempre que o usuário precisar de código HTML/CSS/JS, uma landing page, página de vendas, página de obrigado, página de captura de leads, ou qualquer interface web. Dispare também quando o usuário disser "cria minha página de vendas", "quero uma landing page", "faz uma página de captura", "página de obrigado", "preciso de um site", "cria um formulário", "faz o HTML da minha página", ou qualquer variação sobre criação de páginas e interfaces web para produtos digitais.
---

# Frontend para Produtos Digitais

Skill para criar páginas web otimizadas para conversão — landing pages, páginas de vendas, captura de leads e páginas de obrigado.

## Stack Padrão
- **HTML5** semântico
- **CSS3** com variáveis (ou Tailwind via CDN)
- **JavaScript** vanilla (sem frameworks pesados)
- **Fontes**: Google Fonts (Inter, Poppins ou Montserrat)
- **Ícones**: Heroicons, Feather Icons ou emojis
- **Responsivo**: Mobile-first obrigatório

---

## Tipos de Página e Estrutura

### 🎯 Página de Vendas (Sales Page)
Estrutura HTML:
```
Header (logo + headline)
→ Hero Section (headline + subheadline + CTA primário)
→ Seção de Dor (identificação com o problema)
→ Apresentação do Produto
→ O que está incluso (lista de módulos/bônus)
→ Prova Social (depoimentos em cards)
→ Oferta + Preço (ancoragem visual)
→ Garantia
→ FAQ (accordion)
→ CTA Final
→ Footer simples
```

### 📥 Página de Captura (Lead Page)
Estrutura:
```
Logo (pequeno, centralizado)
→ Headline forte
→ Subheadline com benefício
→ Formulário (nome + e-mail + botão)
→ Prova social breve (X pessoas já se inscreveram)
→ Aviso de privacidade
```

### ✅ Página de Obrigado (Thank You Page)
Estrutura:
```
Confirmação visual (✅ ícone)
→ "Seu acesso foi enviado para [email]"
→ Próximos passos (o que fazer agora)
→ CTA para upsell ou grupo VIP
→ Compartilhamento social (opcional)
```

---

## Padrões de Design para Infoprodutos

### Paleta de Cores
Use sempre variáveis CSS:
```css
:root {
  --primary: #6C63FF;    /* principal — pode ser qualquer cor forte */
  --primary-dark: #5A52D5;
  --accent: #FF6B6B;     /* destaque / urgência */
  --text: #1A1A2E;
  --text-light: #6B7280;
  --bg: #FFFFFF;
  --bg-alt: #F9FAFB;
  --border: #E5E7EB;
  --success: #10B981;
}
```

### Tipografia
```css
body { font-family: 'Inter', sans-serif; }
h1 { font-size: clamp(2rem, 5vw, 3.5rem); font-weight: 800; }
h2 { font-size: clamp(1.5rem, 3vw, 2.5rem); font-weight: 700; }
p  { font-size: 1.1rem; line-height: 1.7; }
```

### Botão de CTA
```css
.cta-btn {
  background: var(--accent);
  color: white;
  padding: 1rem 2.5rem;
  border-radius: 8px;
  font-size: 1.2rem;
  font-weight: 700;
  border: none;
  cursor: pointer;
  animation: pulse 2s infinite;
  text-transform: uppercase;
  letter-spacing: 0.05em;
}
@keyframes pulse {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.03); }
}
```

### Cards de Depoimento
```css
.testimonial-card {
  background: var(--bg-alt);
  border: 1px solid var(--border);
  border-radius: 12px;
  padding: 1.5rem;
  box-shadow: 0 2px 8px rgba(0,0,0,0.06);
}
```

---

## Boas Práticas de Conversão

### ⚡ Performance
- Imagens em WebP ou comprimidas
- Lazy loading para imagens abaixo do fold
- CSS crítico inline (above the fold)
- Scripts no final do body

### 📱 Mobile-First
- Testar em 375px (iPhone SE)
- Fonte mínima 16px (evita zoom no iOS)
- Botões com altura mínima 48px
- Formulários com `autocomplete` ativado

### 🔒 Elementos de Confiança
- Cadeado/SSL visível no checkout
- Selos de segurança (Hotmart, Cakto, cartões)
- Política de privacidade no footer
- Botão de garantia visual (badge)

### ⏱️ Urgência e Escassez
```html
<!-- Timer de contagem regressiva -->
<div class="timer">
  <span id="hours">23</span>h
  <span id="minutes">59</span>m
  <span id="seconds">59</span>s
</div>
```

---

## Integrações Comuns

### Facebook Pixel
```html
<script>
!function(f,b,e,v,n,t,s){...}(window,document,'script',
'https://connect.facebook.net/en_US/fbevents.js');
fbq('init', 'SEU_PIXEL_ID');
fbq('track', 'PageView');
</script>
```

### Google Analytics 4
```html
<script async src="https://www.googletagmanager.com/gtag/js?id=G-XXXXXXX"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'G-XXXXXXX');
</script>
```

---

## Checklist Antes de Entregar
- [ ] Responsivo em mobile (375px) e desktop (1280px)
- [ ] CTA visível acima do fold
- [ ] Imagens com alt text
- [ ] Formulários com validação básica
- [ ] Links funcionando
- [ ] Meta tags (title, description, og:image)
- [ ] Velocidade aceitável (sem scripts desnecessários)
- [ ] Cores e fontes consistentes
