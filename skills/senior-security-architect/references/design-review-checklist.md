# Security Design Review — Checklist por Área (Mode 5)

Perguntas que um Security Architect faz antes de aprovar uma arquitetura. Use como roteiro de perguntas ao usuário/à proposta, não como afirmações a validar mecanicamente.

## Authentication
- Como usuários entram? (senha, OAuth social, magic link, passkey?)
- Como sessões funcionam? (JWT stateless vs sessão server-side — qual foi escolhido e por quê?)
- Como tokens são gerenciados — geração, expiração, renovação, revogação?
- Existe MFA, e para quais ações ele é exigido (login vs ações sensíveis como mudança de email/senha)?

## Authorization
- Existe isolamento entre usuários garantido *estruturalmente* (ex: toda tabela relevante tem `user_id` obrigatório e toda query passa por uma camada que injeta esse filtro), ou depende de cada desenvolvedor lembrar de filtrar?
- Existe risco de IDOR pela própria forma como os recursos são endereçados (IDs sequenciais expostos vs UUIDs, mas lembrando: UUID não é controle de acesso, só reduz enumerabilidade)?
- Quem pode acessar cada recurso — existe modelo de permissão explícito (RBAC/ABAC) ou é implícito no código?

## Secrets
- Onde ficam as API keys — hardcoded, `.env`, ou secret manager gerenciado (Vault, AWS Secrets Manager, equivalente)?
- Existe rotação de secrets prevista, ou são estáticos para sempre?
- Algum segredo chega no frontend, mesmo que "só em dev"? (dev tem o hábito de vazar pra prod)

## Database
- Como os dados são protegidos em trânsito (TLS) e em repouso (criptografia de disco + campo, quando aplicável)?
- Existe separação por usuário (multi-tenancy) garantida no nível de schema/query, ou confiada à aplicação?
- Backups seguem a mesma política de proteção que o banco principal?

## APIs
- Rate limit existe, e é por usuário/IP ou só global?
- Validação de input acontece em toda rota, com schema explícito (ex: zod/joi), ou é ad-hoc?
- Logs de API cobrem eventos de segurança (falhas de auth, tentativas de acesso negado) sem logar dado sensível?
- Existe alguma proteção contra abuso de fluxo de negócio (ex: criação de conta em massa, spam de convites)?

## Cloud
- As permissões (IAM roles) seguem least privilege, ou o serviço roda com permissão ampla "porque é mais simples"?
- Como a rede está desenhada — o banco está acessível só de dentro da VPC, ou exposto publicamente "por conveniência"?
- Algum recurso está exposto publicamente sem necessidade (bucket, admin panel, porta de banco)?
- Backups existem, são testados (restore funciona de verdade), e estão em local separado do ambiente principal?

## Como usar isso na prática

Não é pra rodar as 20+ perguntas em todo review — escolha as que são relevantes pro que está sendo discutido e aprofunde nelas. Se o usuário está decidindo o fluxo de OAuth, foque em Authentication + Secrets; se está desenhando o schema social, foque em Authorization + Database.
