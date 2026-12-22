---
name: cakto-setup
description: Monta e configura funis de vendas completos na plataforma Cakto. Use esta skill sempre que o usuário quiser configurar um funil no Cakto, criar páginas de vendas, order bumps, upsells, área de membros ou checkout na Cakto. Dispare também quando o usuário disser "quero montar meu funil na Cakto", "como configuro o checkout", "como adiciono order bump", "como criar área de membros no Cakto", "configurar produto na Cakto", ou qualquer variação sobre setup, configuração ou uso da plataforma Cakto.
---

# Montar Funil na Cakto

Skill para configurar funis de vendas completos na plataforma Cakto — do cadastro do produto até o funil de upsell ativo.

## O que é a Cakto
A Cakto é uma plataforma brasileira de vendas de produtos digitais que permite:
- Criar e hospedar produtos digitais
- Montar funis com order bump e upsell
- Gerenciar área de membros
- Integrar com gateways de pagamento
- Criar checkouts personalizados

---

## Estrutura do Funil Cakto

```
[Página de Vendas] → [Checkout Cakto] → [Order Bump] → [Upsell/OTO] → [Área de Membros]
```

---

## Processo de Setup Completo (siga esta sequência)

### 1. Criar Conta e Configurar Perfil
- Acessar: app.cakto.com.br
- Criar conta como produtor
- Configurar dados bancários para saque
- Verificar identidade (documentos exigidos)

### 2. Cadastrar o Produto Principal
No painel Cakto:
1. Ir em **Produtos → Novo Produto**
2. Preencher:
   - Nome do produto
   - Descrição
   - Imagem de capa
   - Preço (R$)
   - Tipo: produto digital, curso, arquivo, etc.
3. Configurar entrega:
   - Upload de arquivo (PDF, ZIP)
   - Área de membros (módulos e aulas)
   - Redirecionamento externo (link)

### 3. Configurar Checkout
Em **Checkout → Personalizar**:
- Cor principal e logo
- Campos do formulário (nome, e-mail, CPF)
- Ativar/desativar campos desnecessários
- Configurar **tempo de expiração** do checkout
- Ativar **pixels** (Facebook, Google, TikTok)
- Configurar **domínio personalizado** (opcional)

### 4. Adicionar Order Bump
No produto principal, ir em **Order Bump → Adicionar**:
- Selecionar produto secundário (já cadastrado)
- Escrever o copy do order bump:
  - Headline: "[SIM! Quero incluir o [NOME] por apenas R$X]"
  - Descrição curta (2-3 linhas sobre o benefício)
- Definir preço especial do order bump
- Ativar o order bump

**Boas práticas de order bump:**
- Deve ser complementar ao produto principal
- Preço entre 30% e 50% do produto principal
- Copy deve gerar senso de oportunidade única

### 5. Criar Upsell (OTO — One Time Offer)
Em **Funil → Upsell**:
1. Cadastrar o produto de upsell (se ainda não cadastrado)
2. Configurar a página de upsell:
   - Usar o editor de página da Cakto ou página externa
   - Incluir vídeo de venda curto (2-5 min)
   - Botão de "SIM, quero!" (com um clique)
   - Botão de "Não, obrigado"
3. Definir o fluxo:
   - Upsell ativado para **quem comprou** o produto principal
   - Downsell (se houver) para **quem recusou** o upsell

### 6. Configurar Área de Membros (se for curso)
Em **Área de Membros**:
1. Criar a área com nome e visual da marca
2. Adicionar módulos e aulas:
   - Upload de vídeos ou embed do YouTube/Vimeo
   - Adicionar materiais complementares
   - Organizar em sequência lógica
3. Configurar liberação:
   - Liberação imediata (tudo de uma vez)
   - Liberação gradual (por dias após a compra)

### 7. Integrar Pixels e Rastreamento
Em **Configurações → Integrações**:
- **Facebook Pixel**: colar o ID do pixel
- **Google Analytics**: colar o GA4
- **TikTok Pixel**: colar o ID
- Ativar eventos de conversão: Purchase, InitiateCheckout, Lead

### 8. Testar o Funil
Antes de subir tráfego:
- [ ] Fazer compra teste com cartão sandbox
- [ ] Verificar se order bump aparece no checkout
- [ ] Confirmar redirecionamento para upsell após compra
- [ ] Checar acesso à área de membros
- [ ] Confirmar disparo de e-mail de boas-vindas
- [ ] Verificar se o pixel disparou a conversão

### 9. Publicar e Divulgar
- Copiar o link do checkout
- Configurar domínio personalizado (ex: pagar.seuproduto.com.br)
- Usar o link nas campanhas de tráfego pago ou orgânico

---

## Estrutura de Funil Recomendada para Low Ticket

```
Produto Principal (R$27–R$97)
    └── Order Bump no checkout (R$17–R$47) — complemento rápido
    └── Upsell pós-compra (R$97–R$297) — versão avançada ou mentoria
        └── Downsell (R$47–R$97) — versão mais acessível do upsell
```

---

## Checklist Final de Setup

- [ ] Produto cadastrado com imagem e descrição
- [ ] Checkout personalizado com logo e cor
- [ ] Pixels instalados e testados
- [ ] Order bump configurado e ativo
- [ ] Upsell configurado com página de vendas
- [ ] Área de membros com conteúdo organizado
- [ ] Compra teste realizada com sucesso
- [ ] Link do checkout pronto para divulgação
