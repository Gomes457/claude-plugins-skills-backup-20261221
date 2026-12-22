# Senior Security Architect — Guia de Uso

## O que é

Claude Code Skill que atua como Security Architect nível Principal, revisando **decisões técnicas antes/durante a implementação** — arquitetura, fluxo de dados, trust boundaries, threat modeling em nível de sistema, AI security architecture e decisões de tecnologia.

## Diferença pra `senior-appsec-security-reviewer`

| | Security Architect (esta skill) | AppSec Security Reviewer |
|---|---|---|
| Quando | Antes/durante o design | Depois que existe código |
| Unidade de análise | Componente/sistema/fluxo | Linha de código/endpoint |
| Pergunta central | "Essa forma é segura?" | "Esse código tem vulnerabilidade?" |
| Saída | Arquitetura recomendada | Patch/correção |

As duas se complementam — use o Architect pra desenhar certo, o Reviewer pra checar se a implementação seguiu o desenho.

## Instalação (Claude Code)

1. Copie a pasta `senior-security-architect/` pra `~/.claude/skills/` (ou `.claude/skills/` na raiz do projeto).
2. Reinicie o Claude Code / recarregue skills.
3. Dispara automaticamente quando você descreve uma ideia de sistema, pede revisão de arquitetura, ou pergunta "devo usar X ou Y".

## Exemplos de comando

**Mode 1 (ideia nova):**
```
Quero criar um app parecido com Spotify usando Spotify OAuth, IA e recursos sociais.
```

**Mode 3+4 (trust boundaries + threat model de um componente específico):**
```
Faz o threat model do componente de AI Gateway que vou criar.
```

**Mode 5 (design review antes de aprovar):**
```
Antes de eu começar a codar o backend, revisa esse design de autenticação.
```

**Mode 8 (decisão de tecnologia):**
```
Devo usar Firebase ou PostgreSQL pro Spotify Pro?
```

## Estrutura de arquivos

```
senior-security-architect/
├── SKILL.md
├── README.md
├── references/
│   ├── dfd-and-trust-boundaries.md      # Modes 2 e 3
│   ├── stride-per-component.md          # Mode 4
│   ├── design-review-checklist.md       # Mode 5
│   ├── ai-security-architecture.md      # Mode 6
│   ├── spotify-pro-architecture.md      # Mode 7
│   ├── tech-decision-framework.md       # Mode 8
│   └── methodology-sources.md           # base conceitual (OWASP/NIST/STRIDE/Zero Trust/OAuth BCP/CSA)
└── assets/
    ├── architecture-review-template.md  # template das 7 seções
    └── spotify-pro-worked-example.md    # exemplo resolvido, calibra profundidade
```

## Nota sobre fontes

Metodologia própria baseada nos conceitos públicos de OWASP ASVS/Top 10/API Security Top 10/SAMM, NIST Cybersecurity Framework 2.0 e SSDF, STRIDE, Zero Trust Architecture, OAuth 2.0 Security Best Current Practices e princípios da Cloud Security Alliance — sem reproduzir texto original desses documentos. Ver `references/methodology-sources.md` para o mapeamento completo.
