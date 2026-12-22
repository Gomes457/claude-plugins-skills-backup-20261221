# Mapeamento rápido — OWASP Top 10:2025 / ASVS / API Security Top 10

Use como referência ao preencher o campo "Referência OWASP" do relatório. (OWASP Top 10:2025 foi anunciado em nov/2025 e finalizado em jan/2026 — substituiu a lista de 2021; SSRF passou a ser tratado dentro de Broken Access Control.)

## OWASP Top 10:2025

- **A01 — Broken Access Control** (agora inclui SSRF): IDOR, falta de checagem de permissão, SSRF.
- **A02 — Security Misconfiguration**: headers ausentes, CORS mal configurado, debug mode em produção, permissões de cloud/bucket abertas.
- **A03 — Software Supply Chain Failures**: dependências vulneráveis/maliciosas, pipeline de build comprometido, pacote npm desatualizado com CVE conhecido.
- **A04 — Cryptographic Failures**: dado sensível sem criptografia, hash fraco (MD5/SHA1) para senha, chave hardcoded.
- **A05 — Injection**: SQL/NoSQL/Command Injection, XSS.
- **A06 — Insecure Design**: falta de threat modeling, fluxo de negócio abusável por design (ex: sem limite de tentativas por design).
- **A07 — Authentication Failures**: MFA ausente, sessão não expira, JWT mal validado.
- **A08 — Software and Data Integrity Failures**: deserialização insegura, atualização sem verificação de assinatura/integridade.
- **A09 — Security Logging and Alerting Failures**: sem log de eventos sensíveis, sem alerta em tentativa de ataque.
- **A10 — Mishandling of Exceptional Conditions**: erro tratado de forma insegura (fail-open), stack trace exposto, lógica quebra em condição de borda.

## OWASP API Security Top 10 (conceitos-chave a aplicar em toda API REST)

- **BOLA/IDOR** (Broken Object Level Authorization) — o mais comum em APIs REST com IDs na URL.
- **Broken Authentication** — específico de APIs (tokens fracos, sem expiração).
- **BOPLA** (Broken Object Property Level Authorization) — endpoint retorna/aceita campos que o usuário não deveria ver/alterar (ex: `is_admin` editável via PATCH).
- **Unrestricted Resource Consumption** — falta de rate limit/paginação, permite abuso de custo (especialmente relevante para endpoints de IA).
- **Broken Function Level Authorization** (BFLA) — endpoint admin acessível por usuário comum por falta de checagem por rota/função.
- **Unrestricted Access to Sensitive Business Flows** — ex: endpoint de criação de conta sem CAPTCHA permite bot abuse.
- **SSRF** — ver acima, hoje sob Broken Access Control no Top 10 geral.
- **Security Misconfiguration** — mesma ideia do Top 10 geral, aplicada à API.
- **Improper Inventory Management** — endpoints antigos/de debug esquecidos em produção sem a mesma proteção dos atuais.
- **Unsafe Consumption of APIs** — confiar cegamente em dado vindo de API de terceiro (ex: Spotify) sem validar.

## ASVS (Application Security Verification Standard)

Usar como nível de rigor, não como categoria a citar diretamente — ASVS é organizado por área (V1 Architecture, V2 Authentication, V3 Session Management, V4 Access Control, V5 Validation/Sanitization, V6 Cryptography, V8 Data Protection, V13 API). Ao citar, referenciar a área (ex: "ASVS V3 — Session Management") em vez de número de requisito específico, já que os números mudam entre versões.
