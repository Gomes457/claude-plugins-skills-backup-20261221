# Senior AppSec Security Reviewer — Guia de Uso

## O que é

Uma Claude Code Skill que transforma o Claude num segundo revisor de segurança (AppSec) durante todo o ciclo de desenvolvimento do "Spotify Pro" — ou qualquer SaaS parecido.

## Instalação (Claude Code)

1. Copie a pasta `senior-appsec-security-reviewer/` para `~/.claude/skills/` (ou a pasta de skills do seu projeto, `.claude/skills/` na raiz do repo).
2. Reinicie o Claude Code (ou rode `/skills reload` se existir esse comando na sua versão).
3. A skill aparece automaticamente disponível — não precisa ativar nada manualmente, ela dispara pelas descrições de trigger.

## Como usar — exemplos de comando

**Modo 1 — Review pós-feature:**
```
Faça uma revisão de segurança dessa implementação de login com Spotify.
```
```
Acabei de implementar o endpoint de playlists, audita a segurança.
```

**Modo 2 — Threat model pré-implementação:**
```
Antes de eu implementar o login com Spotify, faz o threat model dessa feature.
```
```
Faz uma análise de ameaça do fluxo de recomendação por IA.
```

**Modo 3 — Secure code review de PR:**
```
Revisa esse PR do ponto de vista de segurança: [cola o diff]
```

## Dica de fluxo de trabalho

Uso recomendado dentro do ciclo de dev:

1. **Antes de codar** uma feature sensível (auth, OAuth, dados de pagamento, IA) → Modo 2 (Threat Model), pra já nascer com as mitigações certas em mente.
2. **Depois de codar** → Modo 1 (Security Review) no arquivo/feature.
3. **Ao abrir um PR** (mesmo que seja você revisando seu próprio código antes de mergear) → Modo 3.

A skill não substitui ferramentas automatizadas (SAST/DAST/dependency scanning) — ela é o "segundo par de olhos" que pensa como engenheiro, não uma lista de regras estáticas. Ideal para pegar problemas de lógica de negócio e arquitetura que scanners automáticos não pegam (como o desenho errado do fluxo OAuth).

## Estrutura de arquivos

```
senior-appsec-security-reviewer/
├── SKILL.md                          # arquivo principal, carregado quando a skill dispara
├── README.md                         # este guia
├── references/
│   ├── review-domains.md             # checklist detalhado Mode 1
│   ├── oauth-security.md             # OAuth deep-dive (Spotify/Google/GitHub)
│   ├── ai-security.md                # segurança de features com IA
│   ├── stride-guide.md               # guia STRIDE para Mode 2
│   ├── severity-rubric.md            # como classificar Critical/High/Medium/Low
│   └── owasp-mapping.md              # mapeamento pra OWASP Top 10:2025 / ASVS / API Top 10
└── assets/
    ├── security-review-template.md   # template em branco do relatório (Mode 1)
    ├── threat-model-template.md      # template em branco (Mode 2)
    ├── common-threats-examples.md    # exemplos resolvidos, calibram profundidade
    └── security-checklist.md         # checklist rápido pré-deploy
```

## Nota sobre fontes

A metodologia é inspirada nos conceitos públicos do OWASP Top 10 (edição 2025, que substituiu a de 2021), OWASP ASVS, OWASP API Security Top 10, STRIDE (Microsoft) e boas práticas de OAuth 2.0 Security BCP — reescritos e organizados como metodologia própria, sem copiar texto protegido das fontes originais.
