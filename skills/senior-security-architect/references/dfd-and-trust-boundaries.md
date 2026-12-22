# Data Flow Analysis & Trust Boundaries (Modes 2 & 3)

## Data Flow Diagram — formato textual

Para cada fluxo relevante do sistema, usar este formato:

```
Usuário
   ↓
Frontend
   ↓
Backend
   ↓
Database
   ↓
External APIs
```

E para cada salto do diagrama:

```
Dados enviados: [o que trafega nessa etapa]
Dados recebidos: [o que volta]
Riscos: [o que pode dar errado especificamente aqui]
Proteções necessárias: [TLS, validação, assinatura, criptografia, etc — específico, não genérico]
```

Repita para cada fluxo de dado sensível do sistema (login, dado de pagamento, dado de terceiro/OAuth, dado enviado pra IA). Não é necessário mapear fluxos triviais/não-sensíveis (ex: buscar lista de gêneros musicais estáticos).

## Trust Boundaries — zonas de confiança

Classificar cada componente numa zona:

- **Zona pública** — fora do seu controle, hostil por padrão: usuário, navegador, app mobile instalado no device do usuário.
- **Zona privada** — sob seu controle direto, mas ainda não é onde ficam os segredos: backend/API.
- **Zona sensível** — onde vive o que mais importa proteger: banco de dados, secret manager, filas com dado sensível.
- **Zona externa** — de terceiros, fora do seu controle de código mas dentro de um contrato de confiança limitado: Spotify API, OpenAI/Claude API, provedores de pagamento.

## Para cada fronteira entre zonas, perguntar:

1. **"Esse componente pode confiar nesse outro?"** — por padrão, a resposta é não. Confiança precisa ser justificada (autenticação mútua, assinatura, allowlist), nunca assumida por estar "dentro da mesma rede" ou "no mesmo VPC".
2. **"Como validar essa comunicação?"** — TLS é necessário mas não suficiente; a identidade de quem está do outro lado (mTLS, tokens de serviço, API keys rotacionadas) deve ser verificada, não só a criptografia do canal.

Isso é o núcleo do princípio **Zero Trust**: nenhuma zona confia automaticamente em outra só por estar "dentro do perímetro" — cada cruzamento de fronteira é autenticado e autorizado explicitamente, mesmo entre serviços internos.

## Exemplo aplicado (Spotify Pro — fluxo de login)

```
Zona pública:
- usuário (navegador/app)

Zona privada:
- backend Node.js/TypeScript

Zona sensível:
- PostgreSQL (tokens criptografados)
- secret manager (chave de criptografia)

Zona externa:
- Spotify OAuth (accounts.spotify.com)
```

Fronteira crítica: **usuário → backend**. Pergunta: "o backend pode confiar no que o frontend envia?" Não — todo input é revalidado no backend (ID de usuário vem da sessão autenticada, nunca de um campo enviado pelo client).

Fronteira crítica: **backend → Spotify**. Pergunta: "o backend pode confiar na resposta da Spotify API?" Praticamente sim (é um provedor confiável), mas ainda assim validar schema da resposta e nunca repassar dado da Spotify direto pro frontend sem sanitização.
