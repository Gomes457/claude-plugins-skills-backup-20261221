# OAuth 2.0 Security — Deep Dive (Spotify / Google / GitHub)

## A regra de ouro: token nunca passa pelo frontend

**Errado (nunca permitir):**

```
Frontend
   |
Spotify Token
   |
Database
```

Se o frontend recebe o token diretamente (via redirect com token na URL, ou API que devolve o token pro client), qualquer XSS na aplicação vira roubo total da conta Spotify do usuário. Token em `localStorage`/`sessionStorage` é legível por qualquer script injetado.

**Certo:**

```
Frontend
   |
Backend
   |
Spotify OAuth
   |
Database (criptografado)
```

O fluxo de Authorization Code acontece **inteiramente server-side**. O frontend só sabe que "o usuário está logado com Spotify" (via sessão própria da aplicação), nunca vê o `access_token` ou `refresh_token` do Spotify.

## Armazenamento de tokens

**Errado:**
```json
{ "spotify_token": "abc123" }
```
Token em texto puro, plano de nome que não distingue access vs refresh, sem expiração registrada.

**Certo:**
```
spotify_token_encrypted     -- AES-GCM ou equivalente, chave fora do banco (KMS/secret manager)
refresh_token_encrypted
expires_at
created_at
```

Checklist:
- Criptografia simétrica autenticada (AES-256-GCM), chave de criptografia gerenciada fora da aplicação (KMS/Vault/secret manager gerenciado pela cloud), nunca hardcoded.
- `expires_at` é checado antes de usar o `access_token`; se expirado, usa o `refresh_token` para renovar — automaticamente, server-side.
- Refresh token nunca é enviado ao frontend, nem em resposta de debug/erro.

## Scopes

- Pedir só os scopes que a feature atual usa. "Spotify Pro" provavelmente precisa de algo como `user-read-private`, `user-read-email`, `user-top-read`, `playlist-read-private` — não peça `user-modify-playback-state` se a feature não controla playback.
- Scopes excessivos = superfície de ataque maior se o token vazar (o atacante herda tudo que o scope permite).
- Revisar periodicamente se os scopes pedidos ainda batem com o que a aplicação realmente usa.

## Redirect URI

- Validação por **allowlist exata**, nunca prefix/substring match (`https://spotifypro.com/callback` ≠ aceitar qualquer coisa que comece com `https://spotifypro.com`).
- HTTPS obrigatório em produção (exceção só para `localhost` em dev).
- Configurado exatamente igual no painel do provedor (Spotify Developer Dashboard) e no backend.

## CSRF protection (`state` parameter)

- Gerar um `state` aleatório e criptograficamente seguro antes de redirecionar pro Spotify.
- Armazenar esse `state` server-side (sessão ou cache com TTL curto) associado ao usuário/sessão que iniciou o fluxo.
- No callback, validar que o `state` recebido bate com o armazenado — senão, rejeitar. Isso impede que um atacante force a vítima a linkar a conta Spotify do atacante à sessão da vítima (login CSRF).
- Usar **PKCE** (`code_verifier`/`code_challenge`) sempre que possível, especialmente se houver client mobile (React Native) — protege mesmo que o `authorization code` seja interceptado.

## Provedor por provedor — notas específicas

**Spotify OAuth:**
- Endpoint de token é `accounts.spotify.com/api/token` — chamado só pelo backend, com `client_secret` que nunca vai pro app mobile/web.
- Rate limits da API do Spotify existem — cachear dados não-sensíveis (perfil, top tracks) em vez de bater na API a cada request do usuário.

**Google OAuth:**
- Verificar o campo `email_verified` no ID token antes de confiar no email como identificador único.
- Usar `openid` + `email` + `profile` como scopes mínimos; qualquer scope de Drive/Gmail/Calendar é adicional e deve ser justificado por feature.

**GitHub OAuth:**
- Cuidado com o scope `repo` (acesso total a repositórios privados) — normalmente `read:user` e `user:email` bastam para autenticação simples.
- GitHub App vs OAuth App: para funcionalidades que agem em nome do usuário em repositórios específicos, GitHub App com permissões granulares é mais seguro que OAuth App tradicional.

## Checklist rápido (usar no Mode 1 e 3)

- [ ] Token nunca trafega/persiste no frontend
- [ ] Tokens criptografados no banco, chave fora do banco
- [ ] `expires_at` validado, refresh automático server-side
- [ ] Scopes mínimos necessários
- [ ] `redirect_uri` allowlist exata
- [ ] `state` gerado, armazenado e validado (CSRF)
- [ ] PKCE se houver client público
- [ ] `client_secret` só no backend
