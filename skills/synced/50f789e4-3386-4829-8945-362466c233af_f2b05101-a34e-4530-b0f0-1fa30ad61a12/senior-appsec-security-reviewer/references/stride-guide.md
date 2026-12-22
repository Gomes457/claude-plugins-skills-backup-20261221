# Guia STRIDE (com exemplos para SaaS OAuth/IA/social)

Para cada feature nova, percorra as 6 categorias. Se não aplicar, escreva "N/A: [motivo]" — não pule em silêncio.

## Spoofing (personificação)
Alguém finge ser outra entidade (usuário, serviço, servidor).
- Exemplo: atacante forja um JWT ou reusa uma sessão de outro usuário.
- Exemplo Spotify: atacante intercepta o `authorization code` do OAuth e tenta trocá-lo pelo token antes do usuário legítimo (mitigado por PKCE + `state`).

## Tampering (alteração)
Dado é modificado sem autorização — em trânsito, em repouso, ou em memória.
- Exemplo: usuário altera o `user_id` num request de API para acessar/editar dado de outro usuário (ver IDOR).
- Exemplo: parâmetro de preço/quantidade manipulado no client antes de chegar no backend.

## Repudiation (repúdio)
Uma ação acontece e não há como provar quem fez, ou o autor nega ter feito.
- Exemplo: sem logs de auditoria, um usuário admin apaga dados de outro usuário e não há registro de quem foi.
- Mitigação: logs de auditoria assinados/imutáveis para ações sensíveis (mudança de permissão, exclusão de dados, alterações de billing).

## Information Disclosure (exposição de informação)
Dado sensível é exposto a quem não deveria ver.
- Exemplo: erro 500 em produção retorna stack trace com string de conexão do banco.
- Exemplo Spotify: resposta de API inclui `refresh_token` por engano num campo de debug.
- Exemplo IA: resposta do modelo vaza contexto de outro usuário por cache mal isolado.

## Denial of Service
Sistema fica indisponível ou degradado.
- Exemplo: endpoint de IA sem rate limit permite que um usuário esgote a cota/orçamento da API de IA para todos.
- Exemplo: endpoint público sem paginação permite query que trava o banco (ex: `SELECT *` sem LIMIT em tabela grande).

## Elevation of Privilege (escalação de privilégio)
Usuário ganha acesso além do que deveria ter.
- Exemplo: endpoint de admin não checa role, só checa se está autenticado.
- Exemplo: usuário comum consegue chamar uma tool/function-call de IA que deveria ser exclusiva de contas premium/admin.

---

## Exemplo completo (formato de referência para Mode 2)

```
Ameaça: Roubo de refresh token
Impacto: Controle da conta do usuário (Spotify vinculada)
Risco: Alto
Probabilidade: Média (requer XSS ou vazamento de banco)
Mitigação:
- criptografia do refresh token em repouso (AES-256-GCM)
- expiração e rotação do token a cada uso (refresh token rotation)
- armazenamento exclusivamente server-side, nunca exposto em resposta de API
```
