# Fontes da Metodologia (referência, não copiar texto original)

Esta skill não reproduz texto de nenhum documento — usa os conceitos públicos abaixo como base pra uma metodologia própria, reorganizada pros 8 modos desta skill.

- **OWASP ASVS** — nível de rigor de verificação por área (Arquitetura, Autenticação, Sessão, Controle de Acesso, Validação, Criptografia, Proteção de Dados, API). Usado principalmente no Mode 5 (Design Review) como estrutura das perguntas.
- **OWASP Top 10 / API Security Top 10** — categorias de vulnerabilidade usadas como referência ao apontar riscos (ver a skill irmã `senior-appsec-security-reviewer` pro mapeamento detalhado — essa skill foca mais em prevenir a categoria via arquitetura do que em detectá-la no código).
- **OWASP SAMM** (Software Assurance Maturity Model) — inspira a ideia de avaliar maturidade de prática de segurança ao longo do ciclo de vida (Governança, Design, Implementação, Verificação, Operações), refletido em como esta skill separa "antes de codar" (Modes 1-4, 6-8) de "durante/depois" (coberto pela skill irmã).
- **NIST Cybersecurity Framework 2.0** — as 6 funções (Govern, Identify, Protect, Detect, Respond, Recover) informam a lente usada em "Arquitetura Recomendada": não é só sobre prevenir (Protect), mas também sobre conseguir identificar problemas (Identify/Detect — ex: logs e observabilidade) e responder (Respond/Recover — ex: caminho de revogação de token). Govern se reflete em sempre pedir uma decisão clara e justificada (Mode 8), não uma lista de opções sem dono.
- **NIST Secure Software Development Framework (SSDF)** — reforça a ideia de segurança sendo parte do processo de dev desde o design, não um gate no final — é basicamente a justificativa de existir desta skill como revisor de design-time.
- **STRIDE** (Microsoft Threat Modeling) — usado diretamente no Mode 4, adaptado pra rodar por componente de arquitetura em vez de só por feature.
- **Zero Trust Architecture** — princípio central do Mode 3 (Trust Boundaries): nenhuma zona confia em outra por default, toda comunicação é autenticada e autorizada explicitamente, mesmo internamente.
- **OAuth 2.0 Security Best Current Practices** — base do fluxo canônico descrito no Mode 7 (Spotify OAuth): tokens nunca no frontend, PKCE, validação de `state`/`redirect_uri`.
- **Cloud Security Alliance** — princípios de least privilege, segmentação de rede e postura de exposição pública usados no Mode 5 (seção Cloud).

## Nota sobre atualidade

OWASP Top 10 foi atualizado pra edição **2025** (finalizada em janeiro de 2026) — mudanças relevantes incluem SSRF absorvido em Broken Access Control e duas categorias novas (Software Supply Chain Failures, Mishandling of Exceptional Conditions). NIST CSF está na versão **2.0** (fev/2024), que adicionou a função Govern às 5 funções originais. Esta skill reflete essas versões atuais — se o usuário perguntar sobre a versão específica de algum framework, é válido confirmar via busca na web, já que esses documentos são revisados periodicamente.
