# STRIDE por Componente (Mode 4)

Diferente da skill de code review (que aplica STRIDE por *feature*), aqui aplicamos STRIDE por **componente da arquitetura** — cada serviço/camada recebe sua própria passada.

Para cada componente (Frontend, Backend/API, Database, AI Gateway, integração externa):

```
Spoofing:
Tampering:
Repudiation:
Information Disclosure:
Denial of Service:
Elevation of Privilege:
```

Escreva "N/A: [motivo]" quando genuinamente não aplicar — mas questione antes de descartar, principalmente Elevation of Privilege e Information Disclosure, que costumam aparecer em lugares inesperados.

## Formato de ameaça individual (usar depois do STRIDE por componente)

```
Ameaça: [nome curto]
Atacante: [quem — usuário malicioso autenticado? bot externo? insider?]
Motivação: [o que ganha com isso — dado, dinheiro, acesso, reputação]
Impacto: [consequência concreta pro sistema/usuários]
Probabilidade: Alta / Média / Baixa
Mitigação: [ação concreta de arquitetura, não "ter cuidado"]
```

## Exemplo — componente "AI Gateway" (Spotify Pro)

```
Spoofing: um serviço interno comprometido finge ser o backend legítimo ao chamar o AI Gateway → mitigar com autenticação de serviço (mTLS ou tokens de serviço de curta duração).
Tampering: prompt montado é alterado em trânsito ou por um serviço intermediário comprometido → assinar/validar integridade da requisição interna.
Repudiation: sem log de qual usuário gerou qual prompt/resposta, impossível investigar abuso → log estruturado com user_id, timestamp, hash do prompt (não o conteúdo sensível em claro).
Information Disclosure: resposta do LLM vaza dado de outro usuário por contexto mal isolado → isolamento estrito de contexto por request, sem cache compartilhado entre usuários sem escopo.
Denial of Service: usuário único consome todo o orçamento de tokens de IA da aplicação → rate limit e budget por usuário no AI Gateway, não só no provedor do LLM.
Elevation of Privilege: prompt injection faz o modelo chamar uma tool que deveria exigir plano premium/admin → toda tool call é reautorizada no backend, independente do que o modelo "decidiu".
```

## Exemplo — componente "Database" (Spotify Pro)

```
Spoofing: N/A — banco não é acessado diretamente por entidades externas, só pelo backend autenticado via credencial de serviço.
Tampering: acesso direto ao banco (ex: credencial vazada) permite alterar dado de qualquer usuário → least privilege na credencial de conexão (roles separadas por serviço, sem superuser no app), auditoria de queries de escrita.
Repudiation: sem audit log de alterações sensíveis (ex: mudança de plano, exclusão de conta) → tabela de audit log append-only para ações administrativas/sensíveis.
Information Disclosure: backup do banco acessível publicamente ou sem criptografia → backups criptografados, acesso restrito, sem bucket público.
Denial of Service: query sem índice/paginação trava o banco sob carga → revisão de queries críticas, connection pooling, limites de timeout.
Elevation of Privilege: role de aplicação com permissão de DROP/ALTER desnecessária → role de app só com SELECT/INSERT/UPDATE/DELETE nas tabelas que usa, migrations rodam com credencial separada.
```
