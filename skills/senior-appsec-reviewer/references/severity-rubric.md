# Rubrica de Severidade

Use isso para manter consistência entre reviews. Pergunte: qual o pior caso realista, e quão fácil é de explorar?

## Critical
Compromisso total de conta(s) de usuário, dados de todos os usuários, ou execução remota de código, com exploração trivial/remota e sem necessidade de autenticação prévia.
- Ex: SQL Injection não autenticado, token do Spotify de qualquer usuário acessível via IDOR, secret de produção commitado no git, RCE via command injection.

## High
Compromisso de dados/conta de um usuário específico, ou de um subconjunto de usuários, geralmente exigindo alguma condição (autenticação como outro usuário comum, ou interação da vítima).
- Ex: IDOR que expõe dados de outro usuário autenticado, XSS armazenado que rouba sessão, refresh token armazenado em texto puro no banco, SSRF que atinge metadata endpoint da cloud.

## Medium
Exige múltiplas condições, engenharia social, ou expõe informação que ajuda um ataque futuro mas não compromete dados diretamente.
- Ex: enumeração de usuários via mensagens de erro diferentes em login, falta de rate limiting em endpoint não-crítico, CSRF em ação de baixo impacto, logs com dado sensível mas acesso restrito à infra.

## Low
Boa prática não seguida, mas exploração exige condições muito específicas ou o impacto é mínimo.
- Ex: falta de header de segurança não-crítico, mensagem de erro um pouco verbosa mas sem dado sensível, cookie sem `SameSite` numa rota que não muda estado.

## Regra prática
Se em dúvida entre dois níveis, pergunte: "isso permitiria a um atacante remoto, sem credenciais, comprometer a conta de outro usuário?" — se sim, é Critical/High; se não, provavelmente Medium/Low.
