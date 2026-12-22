# Domínios de Revisão (Mode 1)

Checklist detalhado por domínio. Não é uma lista para ler em voz alta pro usuário — é o roteiro mental do revisor. Só reporte o que de fato foi encontrado no código.

## 1. Authentication

- **Login:** rate limiting em tentativas de login? Mensagens de erro genéricas (não revelar se é o email ou a senha que está errada)? Timing-safe comparison de senha/hash?
- **Sessões:** cookies com `HttpOnly`, `Secure`, `SameSite=Lax/Strict`? Session fixation (ID de sessão trocado após login)? Expiração e invalidação no logout (server-side, não só client-side)?
- **JWT:** algoritmo forte e fixo no verify (nunca aceitar `alg: none` ou deixar o cliente escolher o algoritmo)? Secret/chave forte e fora do código? Expiração curta + refresh token separado? Claims sensíveis não vão em JWT não-criptografado se forem PII.
- **OAuth:** ver `references/oauth-security.md`.
- **MFA:** se existir, o bypass é possível (ex: endpoint alternativo que pula o MFA)? Backup codes armazenados com hash?
- **Recuperação de conta:** token de reset expira? É de uso único? Token longo o suficiente para não ser bruteforçável? Não vaza no Referer header (não vai como parâmetro visível em link externo)?

## 2. Authorization

- **IDOR (Insecure Direct Object Reference):** toda rota que recebe um ID (`/api/playlists/:id`, `/api/users/:id/...`) valida que o recurso pertence ao usuário autenticado, ou que ele tem permissão explícita? Testar mentalmente: "o que acontece se eu trocar o ID por um de outro usuário?"
- **Controle de acesso:** decisões de autorização acontecem no backend, nunca só no frontend (esconder um botão não é controle de acesso).
- **Permissões:** roles/permissões são verificadas a cada request sensível, não só uma vez no login (privilege pode ter mudado).
- **Isolamento entre usuários:** toda query no banco filtra por `user_id`/`tenant_id` do usuário autenticado — nunca confiar em um ID vindo do client sem cruzar com a sessão.

## 3. OAuth Security

Ver `references/oauth-security.md` para o guia completo (Spotify/Google/GitHub).

Resumo rápido:
- Token nunca fica no frontend/localStorage.
- Refresh token só existe server-side, criptografado no banco.
- Scopes pedidos são o mínimo necessário.
- `redirect_uri` é validada com allowlist exata (não prefix match).
- `state` (CSRF) é gerado, armazenado server-side e validado no callback.
- PKCE usado sempre que o client for público (SPA, mobile).

## 4. Input Security

- **SQL Injection:** toda query usa parametrização/prepared statements ou ORM seguro — nunca concatenação de string com input do usuário.
- **NoSQL Injection:** inputs que viram parte de um query object (Mongo, etc.) são validados/tipados, não passados crus (ex: `{ $ne: null }` injetado via JSON body).
- **XSS:** output renderizado em HTML é escapado; `dangerouslySetInnerHTML`/`innerHTML` com dado do usuário é bandeira vermelha; CSP presente?
- **SSRF:** qualquer lugar que o backend faz fetch de uma URL fornecida (ou influenciada) pelo usuário — valida contra allowlist, bloqueia IPs internos/metadata endpoints (169.254.169.254 etc.)?
- **Command Injection:** uso de `exec`/`spawn` com shell e input do usuário concatenado é crítico por padrão.
- **Path Traversal:** upload/download de arquivo usando nome vindo do usuário — normaliza e valida contra `..`/paths absolutos?

## 5. Data Protection

- **Dados pessoais:** quais PII são coletados (email, histórico musical, etc.)? Minimização — só coleta o necessário?
- **Vazamento de informação:** mensagens de erro em produção não expõem stack trace, query SQL, ou paths internos.
- **Logs sensíveis:** senhas, tokens, dados de cartão nunca vão pra log, nem em debug.
- **Criptografia:** dados sensíveis em repouso (tokens, PII crítica) usam criptografia autenticada (ex: AES-GCM), não só hashing onde deveria ser reversível, nem reversível onde deveria ser hash.
- **Armazenamento seguro:** senhas sempre com hash lento (bcrypt/argon2/scrypt), nunca MD5/SHA1 puro, nunca plaintext.

## 6. Secrets

- **API keys/tokens:** nunca hardcoded no código-fonte.
- **Environment variables:** `.env` está no `.gitignore`? Existe algum `.env` commitado no histórico do git (`git log --all --full-history -- .env`)?
- **Secrets expostos no git:** procurar por padrões de chave (AWS `AKIA...`, tokens do tipo `sk-...`, `ghp_...`, JWT secrets) em commits.
- **Rotação:** secrets críticos têm plano de rotação, não são estáticos para sempre.
