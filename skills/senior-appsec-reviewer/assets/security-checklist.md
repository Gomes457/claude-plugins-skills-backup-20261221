# Checklist de Segurança — Spotify Pro (uso rápido pré-deploy)

## Auth & Sessão
- [ ] Rate limit em login/registro/reset de senha
- [ ] Senhas com hash lento (bcrypt/argon2)
- [ ] Sessão/JWT expira e é invalidada no logout
- [ ] JWT com algoritmo fixo, sem aceitar `alg: none`

## OAuth Spotify/Google/GitHub
- [ ] Token nunca trafega pro frontend
- [ ] Tokens criptografados no banco
- [ ] `state` (CSRF) validado no callback
- [ ] PKCE em clients públicos
- [ ] `redirect_uri` allowlist exata
- [ ] Scopes mínimos necessários

## Autorização
- [ ] Toda query filtra por `user_id` do usuário autenticado
- [ ] Nenhuma decisão de autorização só no frontend
- [ ] Rotas admin checam role a cada request

## Input
- [ ] Queries parametrizadas (sem concatenação de string)
- [ ] Output HTML escapado (sem XSS)
- [ ] Fetch de URL de terceiro validado contra SSRF
- [ ] Upload/download de arquivo valida path traversal

## Dados & Secrets
- [ ] `.env` no `.gitignore`, sem secret commitado
- [ ] Sem log de senha/token/PII sensível
- [ ] Erros de produção não expõem stack trace
- [ ] Dados sensíveis em repouso criptografados

## IA
- [ ] System prompt separado de dado de terceiros
- [ ] Contexto minimizado (só campos necessários)
- [ ] Tool calls do modelo revalidadas no backend
- [ ] Rate limit em endpoints de IA

## API
- [ ] Rate limiting geral
- [ ] Paginação em listagens
- [ ] Validação de schema em todo input (ex: zod)
- [ ] Sem endpoints de debug esquecidos em produção
